
-- Seed Latihan Soal Modul 3: 6 tantangan (3 Easy 10 poin, 2 Medium 30 poin, 1 Hard 50 poin)
-- Sumber: LATIHAN TEST CASE MODUL 3. Aman dijalankan ulang. Jalankan setelah stage3.sql.
-- difficulty: beginner = Easy, intermediate = Medium, advanced = Hard. xp = poin maksimal.


INSERT INTO exercises (slug, title, description, story, difficulty, order_index, xp, estimated_minutes,
                       input_format, output_format, starter_code, solution_code,
                       feedback_correct, feedback_wrong, required_patterns, forbidden_patterns,
                       stage_id, is_public, penalty_percent)
SELECT v.*, s.id, true, 30
FROM (VALUES
('modul-3-tantangan-1', $q$Peti Harta Karun List$q$, $q$Di dalam peti ada buah = ["apel", "jeruk", "mangga", "nanas"]. Cetak elemen pertama (indeks 0) dan elemen terakhir (indeks negatif) masing-masing di baris baru.$q$, $q$Di PyVenture, kamu memasuki ruangan pertama Kuil Struktur Data. Di tengah ruangan, ada peti harta karun berisi daftar barang. Penjaga ruangan berkata, "Untuk membuka peti, ambil barang pertama dan terakhir dari daftar ini!" Kamu harus memahami cara mengakses elemen List berdasarkan indeks.$q$,
 'beginner', 1, 10, 5,
 $q$(Tidak ada input)$q$, $q$apel
nanas$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$buah = ["apel", "jeruk", "mangga", "nanas"]
print(buah[0])
print(buah[-1])
$q$,
 $q$Tepat! Peti terbuka! Indeks 0 mengambil elemen pertama, indeks -1 mengambil elemen terakhir dari kanan. Pintu ke ruangan berikutnya terbuka!$q$, $q$Indeks negatif dihitung dari kanan; -1 = elemen terakhir.$q$,
 ARRAY[$q$[0]$q$, $q$[-1]$q$]::text[], ARRAY[$q$print("apel")$q$, $q$print("nanas")$q$]::text[]),
('modul-3-tantangan-2', $q$Mengiris Gulungan Kuno (Slicing)$q$, $q$Gulungan kuno berisi angka = [1, 2, 3, 4, 5, 6, 7]. Cetak elemen dari indeks 1 sampai 4 (yaitu [2, 3, 4, 5]) menggunakan slicing.$q$, $q$Setelah membuka peti, kamu berjalan ke ruangan kedua di PyVenture. Di sana ada gulungan kuno berisi urutan angka. Penjaga ruangan berkata, "Untuk membaca bagian tengah gulungan, gunakan slicing! Ingat, batas akhir tidak termasuk!"$q$,
 'beginner', 2, 10, 5,
 $q$(Tidak ada input)$q$, $q$[2, 3, 4, 5]$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$angka = [1, 2, 3, 4, 5, 6, 7]
print(angka[1:5])
$q$,
 $q$Tepat! Gulungan terbaca! angka[1:5] mengambil indeks 1, 2, 3, 4; indeks 5 tidak termasuk. Kamu berhasil melewati Ruangan Kedua di PyVenture.$q$, $q$Batas akhir slicing tidak termasuk; [1:5] = indeks 1 sampai 4.$q$,
 ARRAY[$q$[1:5]$q$]::text[], ARRAY[$q$print([2, 3, 4, 5])$q$]::text[]),
('modul-3-tantangan-3', $q$Kuil Kristal (Set)$q$, $q$Kamu menemukan sekumpulan kristal angka = {1, 2, 2, 3, 3, 3}. Cetak isi set tersebut. Perhatikan bahwa duplikat otomatis hilang.$q$, $q$Kamu tiba di Kuil Kristal, ruangan ketiga di PyVenture. Di sini ada banyak kristal ajaib, tapi setiap jenis kristal hanya boleh ada satu. Penjaga kuil berkata, "Kristal kembar akan otomatis menghilang. Itulah kekuatan Set!"$q$,
 'beginner', 3, 10, 5,
 $q$(Tidak ada input)$q$, $q${1, 2, 3}$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$angka = {1, 2, 2, 3, 3, 3}
print(angka)
$q$,
 $q$Tepat! Kristal kembar menghilang! Set otomatis menghapus duplikat; {1, 2, 2, 3, 3, 3} menjadi {1, 2, 3}. Kamu berhasil melewati Kuil Kristal di PyVenture.$q$, $q$Set hanya menyimpan elemen unik; duplikat otomatis dihapus.$q$,
 ARRAY[$q${$q$]::text[], ARRAY[$q$print({1, 2, 3})$q$]::text[]),
('modul-3-tantangan-4', $q$Gudang Tua (List Method)$q$, $q$Di gudang ada angka = [3, 1, 2]. Lakukan langkah berikut secara berurutan:
1. Tambahkan angka 4 dengan append().
2. Urutkan list dengan sort().
3. Hapus angka 1 dengan remove().
4. Cetak list hasil akhir.$q$, $q$Kamu memasuki Gudang Tua, ruangan keempat di PyVenture. Di sini barang-barang berserakan dan harus dirapikan. Penjaga gudang berkata, "Tambahkan barang baru, urutkan, lalu buang yang tidak perlu! Gunakan append(), sort(), dan remove()."$q$,
 'intermediate', 4, 30, 15,
 $q$(Tidak ada input)$q$, $q$[2, 3, 4]$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$angka = [3, 1, 2]
angka.append(4)
angka.sort()
angka.remove(1)
print(angka)
$q$,
 $q$Tepat! Gudang rapi! append(4) → [3, 1, 2, 4], sort() → [1, 2, 3, 4], remove(1) → [2, 3, 4]. Kamu berhasil melewati Gudang Tua di PyVenture.$q$, $q$Urutan operasi memengaruhi hasil; remove() menghapus berdasarkan nilai, bukan indeks.$q$,
 ARRAY[$q$append($q$, $q$sort($q$, $q$remove($q$]::text[], ARRAY[$q$print([2, 3, 4])$q$]::text[]),
('modul-3-tantangan-5', $q$Perpustakaan Ajaib (Dictionary get())$q$, $q$Buku catatan berisi biodata = {"nama": "Budi", "umur": 20}. Cetak nilai "nama" menggunakan [], lalu cetak nilai "kota" menggunakan get() (key tidak ada). Output harus Budi lalu None.$q$, $q$Kamu memasuki Perpustakaan Ajaib, ruangan kelima di PyVenture. Di sini ada buku catatan yang menyimpan data dalam pasangan key-value. Penjaga perpustakaan berkata, "Jika kamu mencari data yang tidak ada, buku tidak akan error, ia hanya mengembalikan None. Gunakan get()!"$q$,
 'intermediate', 5, 30, 15,
 $q$(Tidak ada input)$q$, $q$Budi
None$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$biodata = {"nama": "Budi", "umur": 20}
print(biodata["nama"])
print(biodata.get("kota"))
$q$,
 $q$Tepat! Buku catatan tidak error! get("kota") mengembalikan None karena key tidak ada, tanpa error. Kamu berhasil melewati Perpustakaan Ajaib di PyVenture.$q$, $q$Akses [] pada key yang tidak ada akan error; get() aman dan mengembalikan None.$q$,
 ARRAY[$q$.get($q$]::text[], '{}'::text[]),
('modul-3-tantangan-6', $q$Operasi Himpunan Set (Union & Intersection)$q$, $q$Pintu kiri mempunyai a = {1, 2, 3} dan pintu kanan mempunyai b = {3, 4, 5}. Cetak hasil union (a | b) di baris pertama, lalu hasil intersection (a & b) di baris kedua.$q$, $q$Inilah tantangan terakhir di PyVenture Struktur Data! Kamu tiba di Gerbang Terakhir. Di depanmu ada dua pintu ajaib: Pintu Kiri dan Pintu Kanan, masing-masing punya daftar kunci. Untuk membuka gerbang, kamu harus menggabungkan semua kunci (union) dan menemukan kunci yang sama di kedua pintu (intersection).$q$,
 'advanced', 6, 50, 45,
 $q$(Tidak ada input)$q$, $q${1, 2, 3, 4, 5}
{3}$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$a = {1, 2, 3}
b = {3, 4, 5}
print(a | b)
print(a & b)
$q$,
 $q$Tepat! Kedua gerbang terbuka! | menggabungkan semua elemen unik, & mengambil irisan (elemen yang sama di kedua set). Selamat, kamu resmi menjadi Data Architect! 🎉$q$, $q$| = union (gabungan), & = intersection (irisan). Urutan output Set tidak dijamin, tapi isinya harus benar.$q$,
 ARRAY[$q$|$q$, $q$&$q$]::text[], '{}'::text[])
) AS v(slug, title, description, story, difficulty, order_index, xp, estimated_minutes,
       input_format, output_format, starter_code, solution_code,
       feedback_correct, feedback_wrong, required_patterns, forbidden_patterns)
CROSS JOIN stages s
WHERE s.slug = 'modul-3'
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
WHERE exercise_id IN (SELECT id FROM exercises WHERE slug LIKE 'modul-3-tantangan-%');

INSERT INTO test_cases (exercise_id, position, input, expected_output, is_hidden, description, match_mode)
SELECT e.id, v.pos, v.input, v.expected, v.hidden, v.descr, v.mode
FROM (VALUES
('modul-3-tantangan-1', 1, $q$$q$, $q$apel
nanas$q$, false, $q$Output baris 1 = apel$q$, 'exact'),
('modul-3-tantangan-1', 2, $q$$q$, $q$apel
nanas$q$, true, $q$Output baris 2 = nanas$q$, 'exact'),
('modul-3-tantangan-1', 3, $q$$q$, $q$apel
nanas$q$, true, $q$Wajib menggunakan indeks [0] dan [-1] (bukan hardcode string).$q$, 'exact'),
('modul-3-tantangan-2', 1, $q$$q$, $q$[2, 3, 4, 5]$q$, false, $q$Output harus [2, 3, 4, 5]$q$, 'exact'),
('modul-3-tantangan-2', 2, $q$$q$, $q$[2, 3, 4, 5]$q$, true, $q$Wajib menggunakan slicing [1:5] (bukan menulis list manual).$q$, 'exact'),
('modul-3-tantangan-2', 3, $q$$q$, $q$[2, 3, 4, 5]$q$, true, $q$Batas akhir tidak termasuk (indeks 5 tidak diambil).$q$, 'exact'),
('modul-3-tantangan-3', 1, $q$$q$, $q${1, 2, 3}$q$, false, $q$Output harus {1, 2, 3} (duplikat hilang).$q$, 'exact'),
('modul-3-tantangan-3', 2, $q$$q$, $q${1, 2, 3}$q$, true, $q$Wajib menggunakan tipe data Set (kurung kurawal {}).$q$, 'exact'),
('modul-3-tantangan-3', 3, $q$$q$, $q${1, 2, 3}$q$, true, $q$Jumlah elemen set = 3 (bukan 6).$q$, 'exact'),
('modul-3-tantangan-4', 1, $q$$q$, $q$[2, 3, 4]$q$, false, $q$Output harus [2, 3, 4]$q$, 'exact'),
('modul-3-tantangan-4', 2, $q$$q$, $q$[2, 3, 4]$q$, true, $q$Wajib menggunakan append(), sort(), dan remove().$q$, 'exact'),
('modul-3-tantangan-4', 3, $q$$q$, $q$[2, 3, 4]$q$, true, $q$Urutan operasi harus benar (append → sort → remove).$q$, 'exact'),
('modul-3-tantangan-5', 1, $q$$q$, $q$Budi
None$q$, false, $q$Output baris 1 = Budi$q$, 'exact'),
('modul-3-tantangan-5', 2, $q$$q$, $q$Budi
None$q$, true, $q$Output baris 2 = None (tidak error).$q$, 'exact'),
('modul-3-tantangan-5', 3, $q$$q$, $q$Budi
None$q$, true, $q$Wajib menggunakan get() untuk key "kota" (bukan []).$q$, 'exact'),
('modul-3-tantangan-6', 1, $q$$q$, $q${1, 2, 3, 4, 5}
{3}$q$, false, $q$Output baris 1 berisi semua elemen unik dari kedua set: 1, 2, 3, 4, 5$q$, 'exact'),
('modul-3-tantangan-6', 2, $q$$q$, $q${1, 2, 3, 4, 5}
{3}$q$, true, $q$Output baris 2 = {3} (elemen yang ada di kedua set).$q$, 'exact'),
('modul-3-tantangan-6', 3, $q$$q$, $q${1, 2, 3, 4, 5}
{3}$q$, true, $q$Wajib menggunakan operator | (union) dan & (intersection).$q$, 'exact')
) AS v(slug, pos, input, expected, hidden, descr, mode)
JOIN exercises e ON e.slug = v.slug;
