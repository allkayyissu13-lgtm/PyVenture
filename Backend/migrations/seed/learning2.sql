
-- Seed Latihan Soal Modul 2: 6 tantangan (3 Easy 10 poin, 2 Medium 30 poin, 1 Hard 50 poin)
-- Sumber: LATIHAN TEST CASE MODUL 2. Aman dijalankan ulang. Jalankan setelah stage2.sql.
-- difficulty: beginner = Easy, intermediate = Medium, advanced = Hard. xp = poin maksimal.


INSERT INTO exercises (slug, title, description, story, difficulty, order_index, xp, estimated_minutes,
                       input_format, output_format, starter_code, solution_code,
                       feedback_correct, feedback_wrong, required_patterns, forbidden_patterns,
                       stage_id, is_public, penalty_percent)
SELECT v.*, s.id, true, 30
FROM (VALUES
('modul-2-tantangan-1', $q$Gerbang Genap Ganjil$q$, $q$Kamu tiba di gerbang ajaib dengan membawa sebuah angka bulat. Jika angka tersebut habis dibagi 2, cetak "genap" (Gerbang Genap terbuka). Jika tidak, cetak "ganjil" (Gerbang Ganjil terbuka).$q$, $q$Di PyVenture, ada dua gerbang ajaib: Gerbang Genap dan Gerbang Ganjil. Setiap gerbang hanya terbuka untuk nomor tertentu. Kamu harus menentukan gerbang mana yang terbuka berdasarkan nomor yang kamu bawa. Percabangan if-else adalah kuncinya.$q$,
 'beginner', 1, 10, 5,
 $q$Satu bilangan bulat.$q$, $q$genap atau ganjil (huruf kecil)$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$angka = int(input())
if angka % 2 == 0:
    print("genap")
else:
    print("ganjil")
$q$,
 $q$Tepat! Gerbang Ganjil terbuka! Operator % menghasilkan sisa bagi. Jika sisa 0, bilangan genap.$q$, $q$Gunakan angka % 2 == 0 untuk mengecek genap.$q$,
 ARRAY[$q$if$q$, $q$else$q$, $q$%$q$]::text[], '{}'::text[]),
('modul-2-tantangan-2', $q$Menara Grade$q$, $q$Kamu menerima nilai ujian (integer). Tentukan lantai menara yang bisa kamu masuki:
>= 90 → cetak Grade A (Lantai 4)
>= 80 → cetak Grade B (Lantai 3)
>= 70 → cetak Grade C (Lantai 2)
selain itu → cetak Grade D (Lantai 1)$q$, $q$Di tengah PyVenture, kamu menemukan Menara Grade yang menjulang tinggi. Untuk naik ke puncak, kamu harus melewati empat lantai. Setiap lantai hanya bisa diakses jika nilai ujianmu memenuhi syarat tertentu. elif membantumu memilih lantai yang tepat.$q$,
 'beginner', 2, 10, 5,
 $q$Satu bilangan bulat (nilai ujian).$q$, $q$Grade A, Grade B, Grade C, atau Grade D$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$nilai = int(input())
if nilai >= 90:
    print("Grade A")
elif nilai >= 80:
    print("Grade B")
elif nilai >= 70:
    print("Grade C")
else:
    print("Grade D")
$q$,
 $q$Tepat! Kamu sampai di Lantai 3 (Grade B). Urutan pengecekan dari atas ke bawah sangat penting. 85 tidak ≥ 90, tapi ≥ 80, jadi Grade B.$q$, $q$elif mengecek kondisi alternatif; urutan dari atas ke bawah menentukan hasil.$q$,
 ARRAY[$q$elif$q$]::text[], '{}'::text[]),
('modul-2-tantangan-3', $q$Lorong Angka Ajaib$q$, $q$Kamu berdiri di lorong ajaib. Cetak angka 1 sampai 5 (setiap angka di baris baru) menggunakan for loop dan range() untuk melangkah dari pijakan ke pijakan.$q$, $q$Di dalam kastel PyVenture, ada lorong ajaib dengan lima pijakan batu. Setiap pijakan diberi nomor. Untuk melewati lorong, kamu harus melangkah dari pijakan 1 sampai 5. for loop dan range() adalah kuncinya.$q$,
 'beginner', 3, 10, 5,
 $q$(Tidak ada input)$q$, $q$1
2
3
4
5$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$for i in range(1, 6):
    print(i)
$q$,
 $q$Tepat! Kamu berhasil melewati lorong! range(1, 6) menghasilkan 1, 2, 3, 4, 5. Angka 6 tidak termasuk.$q$, $q$range(1, 6) menghasilkan 1 sampai 5; angka akhir tidak termasuk.$q$,
 ARRAY[$q$for$q$, $q$range($q$]::text[], ARRAY[$q$print(1)$q$, $q$print(5)$q$]::text[]),
('modul-2-tantangan-4', $q$Ujian Kelulusan Kuil$q$, $q$Kamu menerima dua input: nilai (integer) dan kehadiran (integer, persen). Cetak "Lulus" jika nilai ≥ 75 dan kehadiran ≥ 80. Selain itu cetak "Tidak lulus".$q$, $q$Di puncak PyVenture, ada Kuil Kelulusan yang hanya menerima murid dengan nilai dan kehadiran memadai. Kamu harus lulus dua syarat sekaligus: nilai tinggi dan rajin hadir. Operator logika and adalah kuncinya.$q$,
 'intermediate', 4, 30, 15,
 $q$Baris 1: nilai
Baris 2: kehadiran (persen)$q$, $q$Lulus atau Tidak lulus$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$nilai = int(input())
kehadiran = int(input())
if nilai >= 75 and kehadiran >= 80:
    print("Lulus")
else:
    print("Tidak lulus")
$q$,
 $q$Tepat! Kamu lulus ujian Kuil! and memastikan kedua kondisi harus True agar blok dijalankan.$q$, $q$Gunakan and agar kedua syarat wajib terpenuhi.$q$,
 ARRAY[$q$and$q$]::text[], '{}'::text[]),
('modul-2-tantangan-5', $q$Hitung Mundur Jam Pasir$q$, $q$Kamu menemukan jam pasir ajaib. Masukkan angka n (integer), lalu cetak hitung mundur dari n sampai 1, masing-masing di baris baru, menggunakan while loop.$q$, $q$Di menara jam PyVenture, ada jam pasir ajaib yang menghitung mundur. Untuk mengaktifkannya, kamu harus menulis hitung mundur dari angka yang kamu masukkan sampai 1. while loop adalah kuncinya.$q$,
 'intermediate', 5, 30, 15,
 $q$Satu bilangan bulat n.$q$, $q$n baris: n, n-1, ..., 1$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$n = int(input())
while n > 0:
    print(n)
    n -= 1
$q$,
 $q$Tepat! Jam pasir aktif! n -= 1 wajib ada agar kondisi n > 0 akhirnya False dan loop berhenti.$q$, $q$Tanpa n -= 1, loop tidak pernah berhenti (infinite loop).$q$,
 ARRAY[$q$while$q$]::text[], '{}'::text[]),
('modul-2-tantangan-6', $q$Tabel Perkalian Kuil Kuno$q$, $q$Dinding batu menampilkan tabel perkalian 1–3. Buat tabel perkalian 1–3 menggunakan nested loop. Setiap baris menampilkan hasil i * j untuk j dari 1 sampai 3, dipisahkan spasi. Setelah satu baris selesai, pindah ke baris baru.$q$, $q$Di ruang terdalam PyVenture, ada dinding batu bertuliskan tabel perkalian kuno. Untuk membuka pintu rahasia, kamu harus mereproduksi tabel perkalian 1–3 menggunakan nested loop (loop di dalam loop).$q$,
 'advanced', 6, 50, 45,
 $q$(Tidak ada input)$q$, $q$1 2 3
2 4 6
3 6 9$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$for i in range(1, 4):
    for j in range(1, 4):
        print(i * j, end=" ")
    print()
$q$,
 $q$Tepat! Pintu rahasia terbuka! end=" " mencegah baris baru di setiap print, dan print() kosong setelah loop dalam membuat baris baru. Selamat, kamu resmi menjadi Logic Master! 🎉$q$, $q$end=" " agar hasil satu baris; print() kosong untuk pindah baris. Total iterasi = 3 × 3 = 9.$q$,
 ARRAY[$q$for$q$, $q$end=$q$]::text[], '{}'::text[])
) AS v(slug, title, description, story, difficulty, order_index, xp, estimated_minutes,
       input_format, output_format, starter_code, solution_code,
       feedback_correct, feedback_wrong, required_patterns, forbidden_patterns)
CROSS JOIN stages s
WHERE s.slug = 'modul-2'
ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description, story = EXCLUDED.story,
    difficulty = EXCLUDED.difficulty, order_index = EXCLUDED.order_index, xp = EXCLUDED.xp,
    estimated_minutes = EXCLUDED.estimated_minutes,
    input_format = EXCLUDED.input_format, output_format = EXCLUDED.output_format,
    starter_code = EXCLUDED.starter_code, solution_code = EXCLUDED.solution_code,
    feedback_correct = EXCLUDED.feedback_correct, feedback_wrong = EXCLUDED.feedback_wrong,
    required_patterns = EXCLUDED.required_patterns, forbidden_patterns = EXCLUDED.forbidden_patterns,
    stage_id = EXCLUDED.stage_id, is_public = EXCLUDED.is_public, penalty_percent = EXCLUDED.penalty_percent;

-- Test case: hapus lalu isi ulang (tidak ada tabel lain yang merujuk ke test_cases).
DELETE FROM test_cases
WHERE exercise_id IN (SELECT id FROM exercises WHERE slug LIKE 'modul-2-tantangan-%');

INSERT INTO test_cases (exercise_id, position, input, expected_output, is_hidden, description, match_mode)
SELECT e.id, v.pos, v.input, v.expected, v.hidden, v.descr, v.mode
FROM (VALUES
('modul-2-tantangan-1', 1, $q$4$q$, $q$genap$q$, false, $q$Input 4 → Output genap.$q$, 'exact'),
('modul-2-tantangan-1', 2, $q$7$q$, $q$ganjil$q$, false, $q$Input 7 → Output ganjil.$q$, 'exact'),
('modul-2-tantangan-1', 3, $q$0$q$, $q$genap$q$, true, $q$Wajib menggunakan if-else dan operator %.$q$, 'exact'),
('modul-2-tantangan-2', 1, $q$95$q$, $q$Grade A$q$, false, $q$Input 95 → Output Grade A.$q$, 'exact'),
('modul-2-tantangan-2', 2, $q$85$q$, $q$Grade B$q$, false, $q$Input 85 → Output Grade B (bukan A, karena 85 tidak ≥ 90).$q$, 'exact'),
('modul-2-tantangan-2', 3, $q$65$q$, $q$Grade D$q$, true, $q$Input 65 → Output Grade D.$q$, 'exact'),
('modul-2-tantangan-2', 4, $q$70$q$, $q$Grade C$q$, true, $q$Input 70 → Output Grade C (batas bawah).$q$, 'exact'),
('modul-2-tantangan-3', 1, $q$$q$, $q$1
2
3
4
5$q$, false, $q$Output harus 5 baris: 1, 2, 3, 4, 5.$q$, 'exact'),
('modul-2-tantangan-3', 2, $q$$q$, $q$1
2
3
4
5$q$, true, $q$Wajib menggunakan for dan range().$q$, 'exact'),
('modul-2-tantangan-3', 3, $q$$q$, $q$1
2
3
4
5$q$, true, $q$Tidak boleh menulis print(1) ... print(5) manual.$q$, 'exact'),
('modul-2-tantangan-4', 1, $q$80
85$q$, $q$Lulus$q$, false, $q$Input 80, 85 → Output Lulus.$q$, 'exact'),
('modul-2-tantangan-4', 2, $q$80
70$q$, $q$Tidak lulus$q$, false, $q$Input 80, 70 → Output Tidak lulus (kehadiran kurang).$q$, 'exact'),
('modul-2-tantangan-4', 3, $q$60
90$q$, $q$Tidak lulus$q$, true, $q$Input 60, 90 → Output Tidak lulus (nilai kurang).$q$, 'exact'),
('modul-2-tantangan-5', 1, $q$3$q$, $q$3
2
1$q$, false, $q$Input 3 → Output 3, 2, 1.$q$, 'exact'),
('modul-2-tantangan-5', 2, $q$5$q$, $q$5
4
3
2
1$q$, false, $q$Input 5 → Output 5, 4, 3, 2, 1.$q$, 'exact'),
('modul-2-tantangan-5', 3, $q$1$q$, $q$1$q$, true, $q$Wajib menggunakan while dan ada pengurangan (n -= 1) agar tidak infinite loop.$q$, 'exact'),
('modul-2-tantangan-6', 1, $q$$q$, $q$1 2 3
2 4 6
3 6 9$q$, false, $q$Output baris 1 = 1 2 3$q$, 'exact'),
('modul-2-tantangan-6', 2, $q$$q$, $q$1 2 3
2 4 6
3 6 9$q$, true, $q$Output baris 2 = 2 4 6$q$, 'exact'),
('modul-2-tantangan-6', 3, $q$$q$, $q$1 2 3
2 4 6
3 6 9$q$, true, $q$Output baris 3 = 3 6 9$q$, 'exact')
) AS v(slug, pos, input, expected, hidden, descr, mode)
JOIN exercises e ON e.slug = v.slug;
