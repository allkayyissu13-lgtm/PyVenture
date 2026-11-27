package learning

import (
	"context"
	"fmt"
	"regexp"
	"strings"
)

var severity = map[string]int{StatusAccepted: 0, StatusWrong: 1, StatusRuntime: 2, StatusTimeout: 3}

// Grade menjalankan kode terhadap semua test case dan mengembalikan
// verdict keseluruhan + hasil per test. Test "hidden" tidak membocorkan
// input / output yang diharapkan.
func Grade(ctx context.Context, runner CodeRunner, code string, tests []TestCase) (*SubmitResult, error) {
	matchers, err := compileMatchers(tests)
	if err != nil {
		return nil, err // data soal rusak, bukan kesalahan user
	}

	res := &SubmitResult{Total: len(tests), Results: make([]TestResult, 0, len(tests))}
	overall := StatusAccepted

	for i, tc := range tests {
		fn := tc.Mode == ModeFunction
		tr := TestResult{Index: i + 1, Hidden: tc.Hidden}
		stdin, call := tc.Input, ""
		if fn {
			stdin, call, tr.Mode = "", tc.Input, ModeFunction
		}

		rr, err := runner.Run(ctx, code, stdin, call)
		if err != nil {
			return nil, err // masalah infrastruktur, bukan kesalahan user
		}
		actual := rr.Stdout
		if fn {
			actual = rr.Return
		}

		res.TimeMs = max(res.TimeMs, rr.DurationMs)
		res.MemoryKB = max(res.MemoryKB, rr.MemoryKB)

		switch {
		case rr.TimedOut:
			tr.Status = StatusTimeout
			tr.Error = "waktu habis (kemungkinan infinite loop atau terlalu lambat)"
		case rr.ExitCode != 0:
			tr.Status = StatusRuntime
			if !tc.Hidden {
				tr.Error = clip(strings.TrimSpace(rr.Stderr), 2000)
			}
		case fn && !rr.HasReturn:
			tr.Status = StatusRuntime
			tr.Error = "program berhenti sebelum fungsi selesai dipanggil (jangan pakai os._exit / menutup output)"
		case matchers[i](actual):
			tr.Status = StatusPassed
			res.Passed++
		default:
			tr.Status = StatusWrong
			if fn && rr.Return == "None" && strings.TrimSpace(rr.Stdout) != "" {
				tr.Error = "Fungsimu mencetak (print) hasil, tapi tidak me-return nilainya. Gunakan return."
			} else if fn && rr.Return == "None" {
				tr.Error = "Fungsimu tidak me-return apa pun (hasilnya None). Gunakan return."
			}
		}

		if !tc.Hidden {
			tr.Input = tc.Input
			if tc.Mode == ModeRegex {
				tr.Description = tc.Description
			} else {
				tr.Expected = tc.Expected
			}
			if tr.Status != StatusTimeout {
				tr.Actual = clip(actual, 2000)
			}
		}
		res.Results = append(res.Results, tr)

		if v := verdictOf(tr.Status); severity[v] > severity[overall] {
			overall = v
		}

		if tr.Status == StatusTimeout { // jangan buang waktu server untuk test sisanya
			for j := i + 1; j < len(tests); j++ {
				res.Results = append(res.Results, TestResult{Index: j + 1, Hidden: tests[j].Hidden, Status: StatusSkipped})
			}
			break
		}
	}
	res.Status = overall
	return res, nil
}

// RuleViolation = hasil submit yang ditolak sebelum dijalankan karena melanggar aturan kode.
func RuleViolation(violations []string, total int) *SubmitResult {
	return &SubmitResult{Status: StatusRuleViolation, Total: total, Results: []TestResult{}, RuleErrors: violations}
}

// compileMatchers menyiapkan pembanding output per test:
// exact = sama setelah normalize, regex = seluruh output (setelah normalize) cocok dengan pola.
func compileMatchers(tests []TestCase) ([]func(string) bool, error) {
	out := make([]func(string) bool, len(tests))
	for i, tc := range tests {
		switch tc.Mode {
		case ModeRegex:
			re, err := regexp.Compile(`\A(?:` + tc.Expected + `)\z`)
			if err != nil {
				return nil, fmt.Errorf("regex test %d tidak valid: %w", i+1, err)
			}
			out[i] = func(actual string) bool { return re.MatchString(normalize(actual)) }
		case ModeExact, "":
			want := normalize(tc.Expected)
			out[i] = func(actual string) bool { return normalize(actual) == want }
		case ModeFunction:
			want := strings.TrimSpace(tc.Expected)
			out[i] = func(actual string) bool { return strings.TrimSpace(actual) == want }
		default:
			return nil, fmt.Errorf("match_mode %q tidak dikenal (test %d)", tc.Mode, i+1)
		}
	}
	return out, nil
}

func verdictOf(testStatus string) string {
	if testStatus == StatusPassed {
		return StatusAccepted
	}
	return testStatus
}

// normalize: samakan akhir baris (\r\n), buang spasi di ujung tiap baris
// dan baris kosong di akhir. Spasi/tab di tengah baris tetap dibandingkan.
func normalize(s string) string {
	s = strings.ReplaceAll(s, "\r\n", "\n")
	lines := strings.Split(s, "\n")
	for i := range lines {
		lines[i] = strings.TrimRight(lines[i], " \t")
	}
	return strings.TrimRight(strings.Join(lines, "\n"), "\n")
}

func clip(s string, n int) string {
	if len(s) <= n {
		return s
	}
	return s[:n] + "..."
}
