# PyVenture Frontend (React + Vite)

Semua data (modul, materi, kuis, tantangan, kompetisi) dan semua penilaian kode ada di
backend Go. Frontend tidak menyimpan soal, kunci jawaban, maupun poin.

## Menjalankan
1. Jalankan backend dulu (lihat `../Backend/README.md`).
2. Salin `.env.example` menjadi `.env.local` bila backend tidak berjalan di `http://localhost:8080`.
3. `npm install`, lalu `npm run dev`.

`CORS_ORIGIN` di backend harus sama dengan alamat dev server (default `http://localhost:5173`).

## Perintah
| Perintah | Fungsi |
|---|---|
| `npm run dev` | dev server |
| `npm run lint` | oxlint |
| `npm run build` | build produksi ke `dist/` |

## Struktur
- `src/lib/api.js`: semua pemanggilan API + sesi login (token JWT).
- `src/lib/useApi.js`: hook memuat data dari API (loading / error / reload).
- `src/pages/`: halaman. Semua kecuali landing, login, register, dan verifikasi butuh login.
- `src/components/`: Navbar, PageState (tampilan memuat/error), LiveStandings, dialog kompetisi baru.
