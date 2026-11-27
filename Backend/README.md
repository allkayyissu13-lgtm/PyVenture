# PyVenture Backend (Go)

Semua data dan penilaian ada di sini: modul + materi, kuis pilihan ganda, tantangan coding
(dinilai strict), poin/EXP + penalti, badge, leaderboard, dan kompetisi.

## Menjalankan
1. Jalankan SQL berurutan lewat Supabase SQL Editor (yang sudah pernah dijalankan boleh dilewati):
   - migrasi: `000` (lewati jika `profiles` sudah ada), `001`, `002`, `003`, `006`, `007`, `008`, `009`, `010`, `011`, `012`;
   - konten: file di `migrations/seed/` (urutan ada di `migrations/seed/README.md`).
2. Salin `.env.example` menjadi `.env` lalu isi `DATABASE_URL` dan `JWT_SECRET`.
3. `go mod tidy` lalu `go run .`
   Di Windows, ganti `PYTHON_BIN` dengan `python` atau `py`. Pengukuran memori di panel
   Terminal hanya tersedia di Linux; di Windows nilainya 0 (tampilkan "-" di UI).
4. Tes: `go test ./...` (butuh `python3` terpasang).

## Endpoint
Semua kecuali `/api/auth/*` butuh header `Authorization: Bearer <token>`.

| Method | Path | Fungsi |
|---|---|---|
| POST | /api/auth/register, /login, /verify, /resend | akun + JWT (verifikasi email kode 6 digit) |
| GET | /api/map | peta: level -> modul + status locked/unlocked/completed |
| GET | /api/stages/{slug} | modul: info, status kuis, daftar tantangan (E1..H1) + statusnya |
| GET | /api/stages/{slug}/module | materi modul (Markdown), status baca, catatan milikmu |
| PUT | /api/sections/{id}/note | simpan catatan `{"note": "..."}` |
| POST | /api/sections/{id}/complete | tandai sub-materi sudah dibaca |
| GET | /api/stages/{slug}/quiz | status kuis modul (lulus?, skor, percobaan berjalan) |
| POST | /api/stages/{slug}/quiz/attempts | mulai/lanjutkan kuis: soal acak dari bank soal, tanpa kunci |
| POST | /api/quiz/attempts/{id}/submit | `{"answers": {"<question_id>": <option_id>}}` -> nilai + pembahasan |
| GET | /api/exercises/{slug} | soal tantangan, format I/O, contoh, aturan kode, hint, progres |
| GET | /api/exercises/{slug}/context | header halaman editor: modul + chip E1/E2/M1/H1 |
| POST | /api/exercises/{slug}/run | Jalankan Kode `{"code", "stdin"?}`: tidak dinilai/disimpan |
| POST | /api/exercises/{slug}/submit | Submit Solusi: cek aturan, nilai semua test, simpan, poin, badge |
| GET | /api/exercises/{slug}/solution | pembahasan + kunci jawaban (403 sebelum pernah gagal/selesai) |
| POST | /api/exercises/{slug}/hints/next | buka satu hint lagi |
| GET | /api/me/progress | dashboard: XP, level, modul selesai/berikutnya, semua badge |
| GET | /api/leaderboard | top 10 + posisimu (skor = XP x 10) |
| GET, POST | /api/competitions | daftar kompetisi (private hanya untuk pembuat/peserta) / buat kompetisi |
| GET | /api/competitions/{slug} | detail; soal muncul setelah kompetisi dimulai |
| POST | /api/competitions/{slug}/join | ikut kompetisi |
| POST | /api/competitions/{slug}/problems/{label}/run, /submit | jalankan contoh / submit (hanya saat berjalan) |
| GET | /api/competitions/{slug}/leaderboard | peringkat kompetisi + posisimu |

## Aturan penilaian (SISTEM BADGE DAN NILAI)
- **Kunci**: modul pertama terbuka; modul berikutnya terbuka setelah modul sebelumnya selesai
  (kuis lulus + 6/6 tantangan Success). Tantangan terkunci sampai kuis modul lulus, lalu
  dikerjakan berurutan E -> M -> H.
- **Kuis**: 5 soal acak dari bank soal modul, lulus jika benar >= 3, percobaan tidak dibatasi,
  2 poin per soal benar dari percobaan yang lulus. Kuis yang sudah lulus tidak bisa diulang.
- **Tantangan (strict)**:
  - Aturan kode ("Wajib menggunakan ..." / "Tidak boleh ...") dicek sebelum dijalankan.
    Komentar dan isi string tidak dihitung, dan spasi diabaikan (`print( "5" )` = `print("5")`).
    Pelanggaran = `rule_violation`.
  - Output dibandingkan persis (spasi di ujung baris diabaikan), atau dengan regex bila
    `test_cases.match_mode = 'regex'` (mis. tahun berjalan).
  - Benar di submit pertama = poin penuh (10/30/50). Pernah gagal (termasuk `rule_violation`,
    syntax error) = -30% flat (7/21/35). Poin diberikan sekali; setelah selesai, submit
    berikutnya tidak mengubah progres.
  - Pembahasan + kunci jawaban baru terbuka setelah gagal minimal sekali atau sudah selesai.
- **Level**: 150 EXP per level (Novice, Apprentice, Coder, Expert, Master, Grandmaster), tidak pernah turun.
- **Badge** diberikan otomatis setelah submit tantangan / kuis (logika di `internal/achievement`).
- **Leaderboard**: skor = EXP x 10; seri -> badge lebih banyak -> aktivitas terakhir lebih awal.
- **Kompetisi**: benar = seluruh bobot soal, salah = 0, tiap soal dinilai sekali; seri -> selesai lebih cepat.

## Menambah konten sendiri
Modul, materi (Markdown), kuis, tantangan + test case, dan kompetisi diisi lewat SQL.
Lihat contoh lengkap di `migrations/seed/`.

## Mode penilaian kode
- Program biasa (Modul 1): dinilai dari stdout (`match_mode` `exact` / `regex`).
- **Mode fungsi** (Modul 2–6, kompetisi; `match_mode = 'function'`): `test_cases.input` berisi pemanggilan,
  mis. `ganjil_genap(4)`. Sandbox menjalankan kode user, memanggil ekspresi itu, lalu mengirim nilai
  return dalam bentuk kanonik. Go membandingkannya dengan `expected_output`. Jawaban yang hanya mencetak
  (`print`) mendapat pesan "tidak me-return nilainya". Detail: [migrations/seed/README.md](migrations/seed/README.md).

## Catatan keamanan (penting)
Kode user dijalankan `PythonRunner` dengan sandbox berlapis, tanpa Docker:
1. **Batas kernel** ([sandbox_boot.py](internal/learning/sandbox_boot.py)): memori (`RUN_MEMORY_MB`),
   waktu CPU, ukuran file 1 MB, maks 64 file terbuka, dan tidak bisa membuat proses baru.
2. **Audit hook Python**: memblokir jaringan, `subprocess`/`os.system`/`fork`/`exec`, `ctypes`,
   dan akses file di luar folder kerja sementara (membaca hanya boleh di folder library Python).
   Jadi `.env`, `/etc/*`, dan `/proc/*/environ` tidak bisa dibaca.
3. **Isolasi proses Linux** ([sandbox_linux.go](internal/learning/sandbox_linux.go)): jika server
   berjalan sebagai root (seperti di [Dockerfile](Dockerfile)), proses user diturunkan ke user
   `nobody`. Jika platform mengizinkan, proses user juga dijalankan tanpa jaringan (network namespace).
   Kalau platform menolak, runner otomatis turun ke tingkat berikutnya dan mencatatnya di log.

Saat start, server menjalankan **self-check** (mencoba membaca file sistem, membuka socket, dan
menjalankan subprocess). Di production, server menolak start jika ada yang lolos. Tingkat
isolasi yang aktif dicetak di log: `sandbox: ...`.

Batasan: sandbox ini cukup untuk menahan kode iseng di platform belajar (~100 user), tetapi
tidak sekuat container/VM terpisah. Untuk skala besar/publik luas, jalankan eksekusi kode
di layanan terpisah. Di macOS, batas memori tidak ditegakkan (keterbatasan OS).

## Deploy production (gratis: Render + Brevo + Supabase)
Render free: 512 MB RAM, 0.1 CPU, tidur setelah 15 menit tanpa traffic (request pertama
setelahnya ±1 menit), dan **memblokir port SMTP**, jadi email dikirim lewat HTTP API Brevo
(gratis 300 email/hari).

1. **Brevo**: daftar di brevo.com, lalu *Senders, Domains & Dedicated IPs > Senders > Add a sender*
   dan verifikasi alamat pengirim. Buat API key di *SMTP & API > API Keys*.
2. **Render**: *New > Web Service*, hubungkan repo, set *Root Directory* = `Backend`,
   *Language* = Docker, *Instance Type* = Free. Isi *Environment*:

   | Env | Nilai |
   |---|---|
   | `DATABASE_URL` | connection string Supabase (`sslmode=require`) |
   | `JWT_SECRET` | secret **baru**: `openssl rand -hex 32` |
   | `CORS_ORIGIN` | URL frontend, mis. `https://pyventure.vercel.app` (koma untuk lebih dari satu) |
   | `MAIL_PROVIDER` | `brevo` |
   | `BREVO_API_KEY` | API key Brevo |
   | `MAIL_FROM` | alamat pengirim yang sudah diverifikasi di Brevo |

   `APP_ENV=production`, `PORT`, dan `PYTHON_BIN` sudah diatur di Dockerfile.
3. Frontend: set `VITE_API_URL` ke URL Render (mis. `https://pyventure-api.onrender.com`).
4. Cek log Render: harus ada `sandbox: ...` dan `email: brevo`. Lalu daftar akun baru dan
   pastikan email kode masuk (cek juga folder spam).

Dengan `APP_ENV=production`, server **menolak start** jika `JWT_SECRET` < 32 karakter/placeholder,
`CORS_ORIGIN` bukan https atau masih localhost, `DATABASE_URL` memakai `sslmode=disable`,
`MAIL_PROVIDER` masih `console`, atau self-check sandbox gagal.

Karena hanya 0.1 CPU, start Python bisa lambat. Kalau jawaban benar sering kena "timeout",
naikkan `RUN_TIMEOUT_SECONDS` (mis. ke 5).
