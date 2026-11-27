
-- Seed Latihan Soal Modul 6: 6 tantangan (3 Easy 10 poin, 2 Medium 30 poin, 1 Hard 50 poin)
-- Sumber: LATIHAN TEST CASE MODUL 6. Aman dijalankan ulang. Jalankan setelah stage6.sql.
-- difficulty: beginner = Easy, intermediate = Medium, advanced = Hard. xp = poin maksimal.


INSERT INTO exercises (slug, title, description, story, difficulty, order_index, xp, estimated_minutes,
                       input_format, output_format, starter_code, solution_code,
                       feedback_correct, feedback_wrong, required_patterns, forbidden_patterns,
                       stage_id, is_public, penalty_percent)
SELECT v.*, s.id, true, 30
FROM (VALUES
('modul-6-tantangan-1', $q$Meja Kalkulator (Menu & Input)$q$, $q$Buat program yang menampilkan menu kalkulator sederhana (Tambah, Kurang, Kali, Bagi, Keluar), lalu minta user memilih menu. Cetak "Anda memilih menu: <pilihan>". Gunakan input() tanpa teks prompt agar output sesuai.$q$, $q$Setelah keluar dari Kastel OOP, kamu tiba di Ruang Terakhir PyVenture: Meja Kalkulator. Penjaga ruang berkata, "Tampilkan menu, lalu minta user memilih. Itulah fondasi kalkulatormu!"$q$,
 'beginner', 1, 10, 5,
 $q$Satu baris berisi pilihan menu (1-5).$q$, $q$=== KALKULATOR SEDERHANA ===
1. Tambah (+)
2. Kurang (-)
3. Kali (*)
4. Bagi (/)
5. Keluar
============================
Anda memilih menu: <pilihan>$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$print("=== KALKULATOR SEDERHANA ===")
print("1. Tambah (+)")
print("2. Kurang (-)")
print("3. Kali (*)")
print("4. Bagi (/)")
print("5. Keluar")
print("============================")
pilihan = input()
print("Anda memilih menu:", pilihan)
$q$,
 $q$Tepat! Meja Kalkulator terbuka! Menu ditampilkan dengan print(), pilihan diterima dengan input(). Ini adalah fondasi antarmuka kalkulator di PyVenture.$q$, $q$input() menghasilkan string; tampilkan menu dengan print() sebelum meminta input.$q$,
 ARRAY[$q$print($q$, $q$input()$q$]::text[], '{}'::text[]),
('modul-6-tantangan-2', $q$Lorong Percabangan (Logika If/Elif)$q$, $q$Minta user memasukkan pilihan operasi (1 = tambah, 2 = kurang) lalu dua angka. Cetak "Hasil: <hasil>". Jika pilihan selain 1 atau 2, cetak "Pilihan tidak valid!". Gunakan float() untuk konversi input dan if/elif untuk memilih operasi.$q$, $q$Kamu memasuki Lorong Percabangan di PyVenture. Di sini, setiap pilihan menu bercabang ke operasi yang berbeda. Penjaga lorong berkata, "Gunakan if/elif untuk memilih operasi yang tepat!"$q$,
 'beginner', 2, 10, 5,
 $q$Baris 1: pilihan (1/2)
Baris 2: angka pertama
Baris 3: angka kedua$q$, $q$Hasil: <hasil>$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$pilihan = input()
angka1 = float(input())
angka2 = float(input())
if pilihan == "1":
    hasil = angka1 + angka2
    print("Hasil:", hasil)
elif pilihan == "2":
    hasil = angka1 - angka2
    print("Hasil:", hasil)
else:
    print("Pilihan tidak valid!")
$q$,
 $q$Tepat! Lorong Percabangan terlewati! float() mengubah input string menjadi angka desimal agar bisa dihitung. Percabangan memilih operasi sesuai pilihan.$q$, $q$input() menghasilkan string; gunakan float() agar bisa dihitung. Percabangan memilih operasi yang tepat.$q$,
 ARRAY[$q$float($q$, $q$elif$q$]::text[], '{}'::text[]),
('modul-6-tantangan-3', $q$Ruang Fungsi (Fungsi dengan Return)$q$, $q$Buat fungsi tambah(a, b) dan kurang(a, b) yang masing-masing mengembalikan hasil operasinya. Minta user memasukkan dua angka, panggil kedua fungsi, lalu cetak hasilnya di baris baru.$q$, $q$Kamu memasuki Ruang Fungsi di PyVenture. Di sini, logika perhitungan dipindahkan ke dalam fungsi agar kode tidak berulang. Penjaga ruang berkata, "Buat fungsi yang mengembalikan nilai, bukan mencetak!"$q$,
 'beginner', 3, 10, 5,
 $q$Baris 1: angka pertama
Baris 2: angka kedua$q$, $q$hasil tambah
hasil kurang$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$def tambah(a, b):
    return a + b

def kurang(a, b):
    return a - b

angka1 = float(input())
angka2 = float(input())
print(tambah(angka1, angka2))
print(kurang(angka1, angka2))
$q$,
 $q$Tepat! Ruang Fungsi terbuka! Fungsi tambah dan kurang mengembalikan nilai yang bisa langsung dicetak. Ini menghindari duplikasi kode.$q$, $q$return mengembalikan nilai; fungsi dipanggil dengan argumen dari input yang sudah dikonversi ke float.$q$,
 ARRAY[$q$def $q$, $q$return$q$]::text[], '{}'::text[]),
('modul-6-tantangan-4', $q$Menara Perulangan (While & Validasi)$q$, $q$Buat program yang terus meminta user memasukkan angka sampai user mengetik "stop". Jika input bukan angka (validasi replace('.', '', 1).isdigit() gagal), cetak "Input harus berupa angka!" dan lanjut. Jika angka, cetak "Angka: <angka>" (dalam float). Jika "stop", cetak "Selesai" dan keluar.$q$, $q$Kamu memasuki Menara Perulangan di PyVenture. Di sini, kalkulator harus bisa digunakan berkali-kali tanpa restart. Penjaga menara berkata, "Gunakan while True dan break, serta validasi input dengan replace().isdigit()!"$q$,
 'intermediate', 4, 30, 15,
 $q$Beberapa baris input, diakhiri dengan stop.$q$, $q$Satu baris output untuk setiap input.$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$while True:
    data = input()
    if data == "stop":
        print("Selesai")
        break
    if not data.replace('.', '', 1).isdigit():
        print("Input harus berupa angka!")
        continue
    angka = float(data)
    print("Angka:", angka)
$q$,
 $q$Tepat! Menara Perulangan terlewati! while True membuat loop berjalan terus; break keluar saat "stop"; continue melewati input tidak valid; replace('.', '', 1).isdigit() mengecek apakah string hanya berisi angka (termasuk satu titik desimal).$q$, $q$break menghentikan loop; continue melewati sisa blok; replace('.', '', 1) menghapus satu titik desimal sebelum isdigit() mengecek apakah sisanya angka.$q$,
 ARRAY[$q$while True$q$, $q$break$q$, $q$continue$q$, $q$isdigit()$q$]::text[], '{}'::text[]),
('modul-6-tantangan-5', $q$Ruang Aman (Pembagian Aman)$q$, $q$Buat fungsi bagi(a, b) yang mengembalikan "Error: Pembagian dengan nol!" jika b == 0, dan mengembalikan hasil a / b jika tidak. Minta user memasukkan dua angka, panggil fungsi, lalu cetak hasilnya.$q$, $q$Kamu memasuki Ruang Aman di PyVenture. Di sini, pembagian dengan nol tidak diperbolehkan. Penjaga ruang berkata, "Cek dulu apakah pembagi nol sebelum membagi!"$q$,
 'intermediate', 5, 30, 15,
 $q$Baris 1: angka pertama
Baris 2: angka kedua$q$, $q$Hasil pembagian, atau Error: Pembagian dengan nol!$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$def bagi(a, b):
    if b == 0:
        return "Error: Pembagian dengan nol!"
    return a / b

angka1 = float(input())
angka2 = float(input())
print(bagi(angka1, angka2))
$q$,
 $q$Tepat! Ruang Aman terlewati! Pengecekan if b == 0 mencegah ZeroDivisionError. Fungsi mengembalikan pesan error alih-alih crash.$q$, $q$Tanpa pengecekan b == 0, program akan crash dengan ZeroDivisionError. return mengembalikan pesan error agar program tetap berjalan.$q$,
 ARRAY[$q$def bagi$q$, $q$== 0$q$]::text[], '{}'::text[]),
('modul-6-tantangan-6', $q$Puncak Kalkulator (Class Kalkulator + Riwayat)$q$, $q$Buat class Kalkulator dengan:
1. __init__(self) yang menginisialisasi self.riwayat = [] (List).
2. Method hitung(self, a, b, operator) yang menghitung sesuai operator (+, -, *, /). Jika b == 0 pada pembagian, kembalikan "Error: Pembagian dengan nol!". Jika operator tidak valid, kembalikan "Operator tidak valid". Simpan setiap perhitungan berhasil ke self.riwayat sebagai Dictionary {"angka1": a, "operator": operator, "angka2": b, "hasil": hasil}.
3. Method tampilkan_riwayat(self) yang mencetak "--- Riwayat Perhitungan ---" lalu semua riwayat dengan format <angka1> <operator> <angka2> = <hasil>, atau "Belum ada riwayat perhitungan." jika kosong.
Program utama: minta user memasukkan dua angka dan operator, panggil hitung(), cetak "Hasil: <hasil>", lalu panggil tampilkan_riwayat().$q$, $q$Inilah tantangan terakhir di PyVenture! Kamu tiba di Puncak Kalkulator. Di sini, kamu harus menggabungkan seluruh materi Modul 1–5: input/output, percabangan, perulangan, fungsi, struktur data (List & Dictionary), dan OOP. Kamu akan membangun class Kalkulator yang menyimpan riwayat perhitungan.$q$,
 'advanced', 6, 50, 45,
 $q$Baris 1: angka pertama
Baris 2: angka kedua
Baris 3: operator (+, -, *, /)$q$, $q$Hasil: <hasil>
--- Riwayat Perhitungan ---
<angka1> <operator> <angka2> = <hasil>$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$class Kalkulator:
    def __init__(self):
        self.riwayat = []

    def hitung(self, a, b, operator):
        if operator == "+":
            hasil = a + b
        elif operator == "-":
            hasil = a - b
        elif operator == "*":
            hasil = a * b
        elif operator == "/":
            if b == 0:
                return "Error: Pembagian dengan nol!"
            hasil = a / b
        else:
            return "Operator tidak valid"
        self.riwayat.append({"angka1": a, "operator": operator, "angka2": b, "hasil": hasil})
        return hasil

    def tampilkan_riwayat(self):
        if not self.riwayat:
            print("Belum ada riwayat perhitungan.")
        else:
            print("--- Riwayat Perhitungan ---")
            for r in self.riwayat:
                print(f"{r['angka1']} {r['operator']} {r['angka2']} = {r['hasil']}")

calc = Kalkulator()
a = float(input())
b = float(input())
op = input()
hasil = calc.hitung(a, b, op)
print("Hasil:", hasil)
calc.tampilkan_riwayat()
$q$,
 $q$Tepat! Puncak Kalkulator terbuka! Class Kalkulator menyimpan riwayat dalam List of Dictionary. Setiap perhitungan valid disimpan; error pembagian nol tidak disimpan. Selamat, kamu resmi menjadi Grandmaster Coder! 🎉$q$, $q$self.riwayat adalah List; setiap entri adalah Dictionary dengan key angka1, operator, angka2, hasil. Error pembagian nol dikembalikan lebih awal sehingga tidak masuk riwayat. f-string memformat output riwayat.$q$,
 ARRAY[$q$class Kalkulator$q$, $q$self.riwayat$q$, $q$append($q$, $q$def hitung$q$, $q$def tampilkan_riwayat$q$]::text[], '{}'::text[])
) AS v(slug, title, description, story, difficulty, order_index, xp, estimated_minutes,
       input_format, output_format, starter_code, solution_code,
       feedback_correct, feedback_wrong, required_patterns, forbidden_patterns)
CROSS JOIN stages s
WHERE s.slug = 'modul-6'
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
WHERE exercise_id IN (SELECT id FROM exercises WHERE slug LIKE 'modul-6-tantangan-%');

INSERT INTO test_cases (exercise_id, position, input, expected_output, is_hidden, description, match_mode)
SELECT e.id, v.pos, v.input, v.expected, v.hidden, v.descr, v.mode
FROM (VALUES
('modul-6-tantangan-1', 1, $q$1$q$, $q$=== KALKULATOR SEDERHANA ===
1. Tambah (+)
2. Kurang (-)
3. Kali (*)
4. Bagi (/)
5. Keluar
============================
Anda memilih menu: 1$q$, false, $q$Input 1 → Output menu lengkap + Anda memilih menu: 1$q$, 'exact'),
('modul-6-tantangan-1', 2, $q$5$q$, $q$=== KALKULATOR SEDERHANA ===
1. Tambah (+)
2. Kurang (-)
3. Kali (*)
4. Bagi (/)
5. Keluar
============================
Anda memilih menu: 5$q$, false, $q$Input 5 → Output menu lengkap + Anda memilih menu: 5$q$, 'exact'),
('modul-6-tantangan-1', 3, $q$3$q$, $q$=== KALKULATOR SEDERHANA ===
1. Tambah (+)
2. Kurang (-)
3. Kali (*)
4. Bagi (/)
5. Keluar
============================
Anda memilih menu: 3$q$, true, $q$Wajib menggunakan print() untuk menu dan input() untuk pilihan.$q$, 'exact'),
('modul-6-tantangan-2', 1, $q$1
10
5$q$, $q$Hasil: 15.0$q$, false, $q$Input 1, 10, 5 → Output Hasil: 15.0$q$, 'exact'),
('modul-6-tantangan-2', 2, $q$2
10
5$q$, $q$Hasil: 5.0$q$, false, $q$Input 2, 10, 5 → Output Hasil: 5.0$q$, 'exact'),
('modul-6-tantangan-2', 3, $q$9
1
1$q$, $q$Pilihan tidak valid!$q$, true, $q$Wajib menggunakan float() dan if/elif.$q$, 'exact'),
('modul-6-tantangan-3', 1, $q$10
5$q$, $q$15.0
5.0$q$, false, $q$Input 10, 5 → Output 15.0, 5.0$q$, 'exact'),
('modul-6-tantangan-3', 2, $q$20
8$q$, $q$28.0
12.0$q$, false, $q$Input 20, 8 → Output 28.0, 12.0$q$, 'exact'),
('modul-6-tantangan-3', 3, $q$1.5
0.5$q$, $q$2.0
1.0$q$, true, $q$Wajib menggunakan def dan return (bukan print di dalam fungsi).$q$, 'exact'),
('modul-6-tantangan-4', 1, $q$10
abc
3.5
stop$q$, $q$Angka: 10.0
Input harus berupa angka!
Angka: 3.5
Selesai$q$, false, $q$Input 10, abc, 3.5, stop → Output Angka: 10.0, Input harus berupa angka!, Angka: 3.5, Selesai$q$, 'exact'),
('modul-6-tantangan-4', 2, $q$abc
stop$q$, $q$Input harus berupa angka!
Selesai$q$, false, $q$Input abc, stop → Output Input harus berupa angka!, Selesai$q$, 'exact'),
('modul-6-tantangan-4', 3, $q$1.2.3
7
stop$q$, $q$Input harus berupa angka!
Angka: 7.0
Selesai$q$, true, $q$Wajib menggunakan while True, break, continue, dan validasi replace().isdigit().$q$, 'exact'),
('modul-6-tantangan-5', 1, $q$10
0$q$, $q$Error: Pembagian dengan nol!$q$, false, $q$Input 10, 0 → Output Error: Pembagian dengan nol!$q$, 'exact'),
('modul-6-tantangan-5', 2, $q$10
2$q$, $q$5.0$q$, false, $q$Input 10, 2 → Output 5.0$q$, 'exact'),
('modul-6-tantangan-5', 3, $q$7
2$q$, $q$3.5$q$, true, $q$Wajib menggunakan pengecekan if b == 0 di dalam fungsi.$q$, 'exact'),
('modul-6-tantangan-6', 1, $q$10
5
+$q$, $q$Hasil: 15.0
--- Riwayat Perhitungan ---
10.0 + 5.0 = 15.0$q$, false, $q$Input 10, 5, + → Output Hasil: 15.0, lalu riwayat 10.0 + 5.0 = 15.0$q$, 'exact'),
('modul-6-tantangan-6', 2, $q$10
0
/$q$, $q$Hasil: Error: Pembagian dengan nol!
Belum ada riwayat perhitungan.$q$, false, $q$Input 10, 0, / → Output Hasil: Error: Pembagian dengan nol!, lalu Belum ada riwayat perhitungan. (error tidak disimpan)$q$, 'exact'),
('modul-6-tantangan-6', 3, $q$6
3
*$q$, $q$Hasil: 18.0
--- Riwayat Perhitungan ---
6.0 * 3.0 = 18.0$q$, true, $q$Wajib menggunakan Class, __init__, List untuk riwayat, Dictionary untuk setiap entri, dan method hitung() + tampilkan_riwayat().$q$, 'exact'),
('modul-6-tantangan-6', 4, $q$4
2
%$q$, $q$Hasil: Operator tidak valid
Belum ada riwayat perhitungan.$q$, true, $q$Operator tidak valid dikembalikan sebagai pesan dan tidak masuk riwayat.$q$, 'exact')
) AS v(slug, pos, input, expected, hidden, descr, mode)
JOIN exercises e ON e.slug = v.slug;
