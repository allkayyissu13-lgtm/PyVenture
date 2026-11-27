package learning

import (
	"bytes"
	"context"
	_ "embed"
	"errors"
	"log"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"strconv"
	"strings"
	"sync/atomic"
	"time"
)

// sandboxBoot dijalankan python sebelum kode user: batas resource + audit hook
// yang memblokir jaringan, subprocess, dan file di luar folder kerja.
//
//go:embed sandbox_boot.py
var sandboxBoot string

type RunResult struct {
	Stdout     string
	Stderr     string
	ExitCode   int
	TimedOut   bool
	DurationMs int64 // lama proses berjalan (termasuk start interpreter)
	MemoryKB   int64 // puncak memori (RSS); 0 jika OS tidak mendukung (hanya Linux)
}

// cleanEnv: environment minimal untuk kode user (JWT_SECRET / DATABASE_URL tidak ikut).
func cleanEnv() []string {
	env := []string{"PATH=" + os.Getenv("PATH")}
	if runtime.GOOS == "windows" {
		// Python di Windows gagal start tanpa SYSTEMROOT.
		env = append(env, "SYSTEMROOT="+os.Getenv("SYSTEMROOT"))
	}
	return env
}

// CodeRunner dibuat interface supaya grader bisa diuji dengan runner palsu,
// dan nanti bisa diganti (mis. ke layanan sandbox) tanpa mengubah handler.
type CodeRunner interface {
	Run(ctx context.Context, code, stdin string) (RunResult, error)
}

// PythonRunner menjalankan kode user dengan python lokal di dalam sandbox berlapis
// (lihat sandbox_boot.py dan sandbox_linux.go). Menahan kode iseng, tetapi bukan
// pengganti isolasi container/VM (lihat catatan keamanan di README).
type PythonRunner struct {
	PythonBin string
	Timeout   time.Duration
	MaxOutput int // byte
	MemoryMB  int // batas memori proses user; 0 = 256

	// Indeks tingkat isolasi proses yang dipakai (lihat isolationLevels). Naik
	// sekali-jalan jika platform menolak tingkat yang lebih kuat.
	level atomic.Int32
}

// Isolation menjelaskan tingkat isolasi proses yang sedang dipakai.
func (p *PythonRunner) Isolation() string {
	levels := isolationLevels()
	return levels[min(int(p.level.Load()), len(levels)-1)].name
}

func (p *PythonRunner) memoryMB() int {
	if p.MemoryMB <= 0 {
		return 256
	}
	return p.MemoryMB
}

func (p *PythonRunner) Run(ctx context.Context, code, stdin string) (RunResult, error) {
	dir, err := os.MkdirTemp("", "pyv-")
	if err != nil {
		return RunResult{}, err
	}
	defer os.RemoveAll(dir)

	mainPy := filepath.Join(dir, "main.py")
	if err := os.WriteFile(mainPy, []byte(code), 0o600); err != nil {
		return RunResult{}, err
	}

	runCtx, cancel := context.WithTimeout(ctx, p.Timeout)
	defer cancel()

	// Batas CPU kernel sedikit di atas batas waktu, jadi yang biasanya memotong
	// tetap timeout di sini (dan TimedOut terisi dengan benar).
	cpuSec := int((p.Timeout+time.Second-1)/time.Second) + 1

	var cmd *exec.Cmd
	var stdout, stderr *limitedBuffer
	start := time.Now()
	for {
		levels := isolationLevels()
		idx := min(int(p.level.Load()), len(levels)-1)
		iso := levels[idx]
		if err := prepareRunDir(dir, mainPy, iso); err != nil {
			return RunResult{}, err
		}

		// -I : isolated mode (abaikan env PYTHON* & user site)
		// -X utf8 : output selalu UTF-8
		cmd = exec.CommandContext(runCtx, p.PythonBin, "-I", "-X", "utf8",
			"-c", sandboxBoot, strconv.Itoa(p.memoryMB()), strconv.Itoa(cpuSec))
		cmd.Dir = dir
		cmd.Env = cleanEnv()
		cmd.Stdin = strings.NewReader(stdin)
		cmd.WaitDelay = 500 * time.Millisecond
		cmd.SysProcAttr = iso.attr
		stdout = &limitedBuffer{max: p.MaxOutput}
		stderr = &limitedBuffer{max: p.MaxOutput}
		cmd.Stdout, cmd.Stderr = stdout, stderr

		start = time.Now()
		err := cmd.Start()
		if err == nil {
			break
		}
		if errors.Is(err, exec.ErrNotFound) || idx == len(levels)-1 {
			return RunResult{}, err // mis. python3 tidak ditemukan
		}
		// Platform menolak isolasi ini (umum di PaaS): turun satu tingkat, permanen.
		if p.level.CompareAndSwap(int32(idx), int32(idx+1)) {
			log.Printf("sandbox: isolasi %q tidak tersedia (%v), pakai %q", iso.name, err, levels[idx+1].name)
		}
	}
	runErr := cmd.Wait()
	elapsed := time.Since(start)

	if ctx.Err() != nil { // klien membatalkan request
		return RunResult{}, ctx.Err()
	}
	res := RunResult{
		DurationMs: elapsed.Milliseconds(),
		MemoryKB:   maxRSSKB(cmd.ProcessState),
		Stdout:     stdout.String(),
		// Path temp di traceback tidak berguna bagi user.
		Stderr: strings.ReplaceAll(stderr.String(), dir+string(filepath.Separator), ""),
	}
	if errors.Is(runCtx.Err(), context.DeadlineExceeded) {
		res.TimedOut = true
		return res, nil
	}
	if runErr != nil {
		var exitErr *exec.ExitError
		if errors.As(runErr, &exitErr) {
			res.ExitCode = exitErr.ExitCode()
			return res, nil
		}
		return RunResult{}, runErr // mis. python3 tidak ditemukan
	}
	return res, nil
}

// limitedBuffer menyimpan output sampai batas tertentu; sisanya dibuang
// (tetap "diterima" supaya proses user tidak macet menulis ke pipe).
type limitedBuffer struct {
	buf       bytes.Buffer
	max       int
	truncated bool
}

func (l *limitedBuffer) Write(p []byte) (int, error) {
	remain := l.max - l.buf.Len()
	switch {
	case remain <= 0:
		l.truncated = len(p) > 0 || l.truncated
	case len(p) > remain:
		l.buf.Write(p[:remain])
		l.truncated = true
	default:
		l.buf.Write(p)
	}
	return len(p), nil
}

func (l *limitedBuffer) String() string {
	if l.truncated {
		return l.buf.String() + "\n...[output dipotong]"
	}
	return l.buf.String()
}
