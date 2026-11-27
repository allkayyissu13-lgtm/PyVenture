package learning

import (
	"context"
	"fmt"
	"strings"
)

// selfCheckCode mencoba hal-hal yang harus diblokir sandbox.
const selfCheckCode = `import os, sys
bocor = []
def coba(nama, f):
    try:
        f()
        bocor.append(nama)
    except OSError:
        pass  # PermissionError dari sandbox (atau file memang tidak ada)
coba("baca file sistem", lambda: open("/etc/passwd" if os.name != "nt" else "C:/Windows/win.ini").read())
import socket
coba("jaringan", lambda: socket.socket())
import subprocess
coba("subprocess", lambda: subprocess.run([sys.executable, "-c", "0"]))
coba("os.system", lambda: os.system("echo x") and None)
print("OK" if not bocor else "BOCOR: " + ", ".join(bocor))
`

// SelfCheck menjalankan kode uji lewat runner dan memastikan sandbox benar-benar
// memblokir akses berbahaya. Dipanggil sekali saat server start.
func (p *PythonRunner) SelfCheck(ctx context.Context) error {
	res, err := p.Run(ctx, selfCheckCode, "", "")
	if err != nil {
		return fmt.Errorf("self-check sandbox tidak bisa jalan: %w", err)
	}
	if out := strings.TrimSpace(res.Stdout); res.ExitCode != 0 || out != "OK" {
		return fmt.Errorf("self-check sandbox gagal (exit %d, timeout %v): %s %s",
			res.ExitCode, res.TimedOut, out, strings.TrimSpace(res.Stderr))
	}
	return nil
}
