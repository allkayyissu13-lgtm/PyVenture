# Seed konten PyVenture

Isi dari dokumen di folder `Modul Dasar/` (materi, latihan test case, kuis, kompetisi).
Jalankan lewat Supabase SQL Editor **setelah** migrasi `000`–`011`, dengan urutan:

| Urutan | File | Isi |
|---|---|---|
| 1 | `00_hapus_kurikulum_contoh.sql` | Hapus kurikulum contoh lama (stage `halo-python` dkk + 11 latihan contoh). **Sekali saja.** |
| 2 | `stage1.sql` … `stage6.sql` | Modul 1–6: level, stage (`modul-1` … `modul-6`), tujuan pembelajaran, sub-materi (Markdown), tautan badge modul |
| 3 | `learning1.sql` … `learning6.sql` | 6 tantangan per modul + test case (`modul-N-tantangan-1` … `-6`) |
| 4 | `quiz1.sql` … `quiz6.sql` | 5 soal kuis per modul + pilihan A–D |
| 5 | `competition1.sql` | Kompetisi *Python Starter Challenge: Code Your Logic* + 5 soal (`psc-soal-1` … `-5`) |

`learningN.sql` dan `quizN.sql` butuh `stageN.sql` sudah dijalankan. Selain file `00`, semua file aman
dijalankan ulang: konten diperbarui, sedangkan progres, catatan, dan riwayat user tetap tersimpan.

## Ringkasan nilai
- Per modul: 3 Easy × 10 + 2 Medium × 30 + 1 Hard × 50 = **140 poin**, kuis 5 × 2 = **10 poin**.
- Total 6 modul: **900 poin / EXP**.
- Kompetisi: 800 + 900 + 1.000 + 1.100 + 1.200 = **5.000 pts**, durasi 24 jam sejak seed pertama dijalankan.

## Cara dinilai
- `test_cases.match_mode = 'regex'` dipakai di `modul-4-tantangan-6` (baris tahun berjalan berubah tiap tahun).
- `exercises.required_patterns` / `forbidden_patterns` (aturan "Wajib menggunakan ..." / "Tidak boleh ...")
  dicek backend sebelum kode dijalankan. Lihat `internal/learning/rules.go`.

## Penyesuaian dari dokumen asli
- **Modul 2 Tantangan 1:** output memakai huruf kecil `genap` / `ganjil`, sesuai instruksi dan kunci jawaban (contoh output di dokumen tertulis `Ganjil`).
- **Modul 4 Tantangan 1:** kunci jawaban memanggil `sapa(nama)`, bukan `sapa("Budi")`, agar test case input `Andi` lolos.
- **Modul 4 Tantangan 4:** test "kota kosong" memakai input dengan baris ketiga kosong (`Andi\n25\n\n`). Tanpa baris kosong itu, `input()` ketiga gagal dengan `EOFError`.
- **Modul 6 Tantangan 1:** kunci jawaban memakai `input()` tanpa teks prompt, karena teks prompt ikut tercetak ke output dan membuat test case gagal.
- **Kompetisi Soal 1:** batasan memakai `1 ≤ N`, karena soal menyebut bilangan bulat positif (dokumen menulis `-1 ≤ N`).
- **Kompetisi Soal 3:** contoh memakai `katak`, karena kata terdiri dari huruf kecil (dokumen menulis `Katak`, yang bukan palindrome jika huruf besar/kecil dibedakan).
- **Kompetisi Soal 5:** K boleh lebih besar dari N (sampai 1.000), jadi geseran dihitung `K % N`.
