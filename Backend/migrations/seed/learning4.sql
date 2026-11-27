
-- Seed Latihan Soal Modul 4: 6 tantangan (3 Easy 10 poin, 2 Medium 30 poin, 1 Hard 50 poin)
-- Sumber: LATIHAN TEST CASE MODUL 4. Aman dijalankan ulang. Jalankan setelah stage4.sql.
-- difficulty: beginner = Easy, intermediate = Medium, advanced = Hard. xp = poin maksimal.


INSERT INTO exercises (slug, title, description, story, difficulty, order_index, xp, estimated_minutes,
                       input_format, output_format, starter_code, solution_code,
                       feedback_correct, feedback_wrong, required_patterns, forbidden_patterns,
                       stage_id, is_public, penalty_percent)
SELECT v.*, s.id, true, 30
FROM (VALUES
('modul-4-tantangan-1', $q$Gerbang Sapaan (Fungsi Sederhana)$q$, $q$Penjaga Gerbang Sapaan berkata, "Untuk membuka gerbang ini, buatlah fungsi sapa(nama) yang mencetak Halo, <nama>!. Lalu minta aku memasukkan namaku dengan input(), dan panggil fungsi itu untuk menyapaku."$q$, $q$Setelah keluar dari Kuil Struktur Data, kamu tiba di Gerbang Sapaan di PyVenture. Penjaga gerbang hanya mau membuka pintu jika kamu bisa menyapa dengan benar. Kamu harus membuat fungsi yang bisa dipanggil berulang kali, itulah kekuatan def.$q$,
 'beginner', 1, 10, 5,
 $q$Satu baris berisi nama.$q$, $q$Halo, <nama>!$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$def sapa(nama):
    print("Halo,", nama + "!")

nama = input()
sapa(nama)
$q$,
 $q$Tepat! Gerbang Sapaan terbuka! Fungsi sapa menerima parameter nama dari input(), lalu mencetak sapaan.$q$, $q$Fungsi dibuat dengan def, parameter ditulis dalam kurung, dan dipanggil dengan argumen dari input.$q$,
 ARRAY[$q$def $q$, $q$input()$q$]::text[], '{}'::text[]),
('modul-4-tantangan-2', $q$Menara Penjumlahan (Return)$q$, $q$Penjaga menara menunjuk ke dua batu ajaib. "Buatlah fungsi tambah(a, b) yang mengembalikan hasil a + b (bukan mencetak). Lalu minta aku memasukkan dua angka, panggil fungsi itu, simpan hasilnya, dan tunjukkan hasilnya padaku."$q$, $q$Kamu memasuki Menara Penjumlahan di PyVenture. Di sini, setiap batu harus dijumlahkan untuk membuka pintu berikutnya. Penjaga menara berkata, "Gunakan return agar hasilnya bisa dipakai lagi!" Kamu harus membedakan print() dan return.$q$,
 'beginner', 2, 10, 5,
 $q$Baris 1: a (bilangan bulat)
Baris 2: b (bilangan bulat)$q$, $q$Satu bilangan bulat: a + b$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$def tambah(a, b):
    return a + b

a = int(input())
b = int(input())
hasil = tambah(a, b)
print(hasil)
$q$,
 $q$Tepat! Menara Penjumlahan terbuka! return a + b mengembalikan nilai yang bisa disimpan ke variabel hasil, lalu dicetak.$q$, $q$return mengembalikan nilai; print di dalam fungsi hanya menampilkan tanpa bisa diolah lagi. Jangan lupa int() untuk konversi input.$q$,
 ARRAY[$q$def $q$, $q$return$q$]::text[], '{}'::text[]),
('modul-4-tantangan-3', $q$Ruang Hampa (Fungsi Tanpa Return)$q$, $q$Penjaga Ruang Hampa berkata, "Buatlah fungsi sapa(nama) yang hanya mencetak Halo, <nama>! tanpa return. Lalu panggil fungsi itu dengan "Budi", simpan hasilnya ke variabel x, dan tunjukkan isi x padaku."$q$, $q$Kamu memasuki Ruang Hampa di PyVenture. Di sini, segala sesuatu yang tidak dikembalikan akan menjadi None. Penjaga ruang berkata, "Fungsi tanpa return akan mengembalikan None, buktikan pemahamanmu!"$q$,
 'beginner', 3, 10, 5,
 $q$(Tidak ada input)$q$, $q$Halo, Budi!
None$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$def sapa(nama):
    print("Halo,", nama + "!")

x = sapa("Budi")
print(x)
$q$,
 $q$Tepat! Ruang Hampa terlewati! Fungsi tanpa return mengembalikan None secara otomatis, sehingga x bernilai None.$q$, $q$Fungsi tanpa return otomatis mengembalikan None; print hanya menampilkan, tidak mengembalikan nilai.$q$,
 ARRAY[$q$def $q$]::text[], ARRAY[$q$return$q$]::text[]),
('modul-4-tantangan-4', $q$Aula Parameter Default$q$, $q$Penjaga aula menyodorkan formulir biodata. "Jika kota tidak diisi, default-nya Jakarta. Buatlah fungsi biodata(nama, umur, kota="Jakarta") yang mengembalikan kalimat <nama> berumur <umur> tahun dari <kota>. Minta aku memasukkan nama, umur, dan kota (kota boleh kosong!). Jika kota kosong, panggil fungsi dengan keyword argument tanpa kota; jika tidak, sertakan kotanya. Tunjukkan hasilnya padaku."$q$, $q$Kamu memasuki Aula Parameter Default di PyVenture. Di sini, setiap pintu punya nama default, tapi kamu bisa menggantinya jika mau. Penjaga aula berkata, "Gunakan parameter default dan keyword argument untuk membuka pintu!"$q$,
 'intermediate', 4, 30, 15,
 $q$Baris 1: nama
Baris 2: umur (bilangan bulat)
Baris 3: kota (boleh kosong)$q$, $q$<nama> berumur <umur> tahun dari <kota>$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$def biodata(nama, umur, kota="Jakarta"):
    return nama + " berumur " + str(umur) + " tahun dari " + kota

nama = input()
umur = int(input())
kota = input()
if kota:
    print(biodata(nama=nama, umur=umur, kota=kota))
else:
    print(biodata(nama=nama, umur=umur))
$q$,
 $q$Tepat! Aula Parameter Default terbuka! Jika kota kosong (string "" dianggap False), fungsi dipanggil tanpa argumen kota sehingga default "Jakarta" dipakai. Keyword argument (nama=nama, umur=umur) membuat pemanggilan lebih jelas.$q$, $q$Parameter default kota="Jakarta" dipakai jika tidak diisi; string kosong dianggap False sehingga masuk ke else. Jangan lupa str(umur) karena integer tidak bisa digabung langsung dengan string.$q$,
 ARRAY[$q$Jakarta$q$, $q$return$q$, $q$umur=$q$]::text[], '{}'::text[]),
('modul-4-tantangan-5', $q$Menara Scope (Variabel Lokal vs Global)$q$, $q$Penjaga menara berkata, "Di dunia luar, ada variabel x = 10. Buatlah fungsi coba() yang mendeklarasikan x = 5 di dalamnya dan mencetak Dalam fungsi: <x>. Panggil fungsi itu, lalu cetak Di luar: <x> menggunakan variabel global."$q$, $q$Kamu memasuki Menara Scope di PyVenture. Di sini ada dua dunia: dunia luar (global) dan dunia dalam fungsi (lokal). Penjaga menara berkata, "Variabel lokal hanya berlaku di dalam fungsi; variabel global tetap utuh di luar!"$q$,
 'intermediate', 5, 30, 15,
 $q$(Tidak ada input)$q$, $q$Dalam fungsi: 5
Di luar: 10$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$x = 10

def coba():
    x = 5
    print("Dalam fungsi:", x)

coba()
print("Di luar:", x)
$q$,
 $q$Tepat! Variabel lokal x = 5 hanya berlaku di dalam fungsi; variabel global x = 10 tetap utuh di luar fungsi.$q$, $q$Variabel lokal menutupi global di dalam fungsi, tapi tidak mengubah nilai global.$q$,
 ARRAY[$q$def coba$q$, $q$x = 5$q$]::text[], '{}'::text[]),
('modul-4-tantangan-6', $q$Gerbang Modul Bawaan (math, random, datetime)$q$, $q$Pertama, minta user memasukkan angka bulat, lalu cetak akar kuadratnya dengan math.sqrt. Kedua, minta batas bawah dan batas atas, lalu cetak angka acak di antara keduanya dengan random.randint; gunakan random.seed(42) sebelum randint agar hasilnya konsisten. Ketiga, cetak tahun sekarang dengan datetime.now().year. Gunakan tiga cara import: import math, import random, dan from datetime import datetime.$q$, $q$Inilah tantangan terakhir di PyVenture Fungsi & Modul! Kamu tiba di Gerbang Modul Bawaan. Di sini ada tiga pilar ajaib: Pilar Matematika (math), Pilar Keacakan (random), dan Pilar Waktu (datetime). Untuk membuka gerbang, gunakan ketiganya dengan tiga cara import yang berbeda.$q$,
 'advanced', 6, 50, 45,
 $q$Baris 1: angka
Baris 2: batas bawah
Baris 3: batas atas$q$, $q$Akar kuadrat (float)
Angka acak (seed 42)
Tahun berjalan$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$import math
import random
from datetime import datetime

angka = int(input())
print(math.sqrt(angka))
bawah = int(input())
atas = int(input())
random.seed(42)
print(random.randint(bawah, atas))
print(datetime.now().year)
$q$,
 $q$Tepat! Gerbang Modul Bawaan terbuka! Kamu berhasil menggunakan tiga modul bawaan dengan tiga cara import berbeda. seed(42) membuat hasil acak konsisten. Selamat, kamu resmi menjadi Function Wizard! 🎉$q$, $q$math.sqrt untuk akar; random.seed(42) + randint untuk angka acak konsisten; datetime.now().year untuk tahun berjalan. Jangan lupa int() untuk konversi input.$q$,
 ARRAY[$q$import math$q$, $q$import random$q$, $q$from datetime import datetime$q$, $q$random.seed(42)$q$]::text[], '{}'::text[])
) AS v(slug, title, description, story, difficulty, order_index, xp, estimated_minutes,
       input_format, output_format, starter_code, solution_code,
       feedback_correct, feedback_wrong, required_patterns, forbidden_patterns)
CROSS JOIN stages s
WHERE s.slug = 'modul-4'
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
WHERE exercise_id IN (SELECT id FROM exercises WHERE slug LIKE 'modul-4-tantangan-%');

INSERT INTO test_cases (exercise_id, position, input, expected_output, is_hidden, description, match_mode)
SELECT e.id, v.pos, v.input, v.expected, v.hidden, v.descr, v.mode
FROM (VALUES
('modul-4-tantangan-1', 1, $q$Budi$q$, $q$Halo, Budi!$q$, false, $q$Input Budi → Output Halo, Budi!$q$, 'exact'),
('modul-4-tantangan-1', 2, $q$Andi$q$, $q$Halo, Andi!$q$, false, $q$Input Andi → Output Halo, Andi!$q$, 'exact'),
('modul-4-tantangan-1', 3, $q$Citra$q$, $q$Halo, Citra!$q$, true, $q$Wajib menggunakan def dan input().$q$, 'exact'),
('modul-4-tantangan-2', 1, $q$3
5$q$, $q$8$q$, false, $q$Input 3, 5 → Output 8$q$, 'exact'),
('modul-4-tantangan-2', 2, $q$10
20$q$, $q$30$q$, false, $q$Input 10, 20 → Output 30$q$, 'exact'),
('modul-4-tantangan-2', 3, $q$-4
4$q$, $q$0$q$, true, $q$Wajib menggunakan return di dalam fungsi (bukan print).$q$, 'exact'),
('modul-4-tantangan-3', 1, $q$$q$, $q$Halo, Budi!
None$q$, false, $q$Output baris 1 = Halo, Budi!$q$, 'exact'),
('modul-4-tantangan-3', 2, $q$$q$, $q$Halo, Budi!
None$q$, true, $q$Output baris 2 = None$q$, 'exact'),
('modul-4-tantangan-3', 3, $q$$q$, $q$Halo, Budi!
None$q$, true, $q$Fungsi tidak boleh memiliki return.$q$, 'exact'),
('modul-4-tantangan-4', 1, $q$Budi
20
Bandung$q$, $q$Budi berumur 20 tahun dari Bandung$q$, false, $q$Input Budi, 20, Bandung → Output Budi berumur 20 tahun dari Bandung$q$, 'exact'),
('modul-4-tantangan-4', 2, $q$Andi
25

$q$, $q$Andi berumur 25 tahun dari Jakarta$q$, false, $q$Input Andi, 25, (kosong) → Output Andi berumur 25 tahun dari Jakarta (pakai default)$q$, 'exact'),
('modul-4-tantangan-4', 3, $q$Citra
19
Surabaya$q$, $q$Citra berumur 19 tahun dari Surabaya$q$, true, $q$Wajib menggunakan parameter default kota="Jakarta", return, dan keyword argument.$q$, 'exact'),
('modul-4-tantangan-5', 1, $q$$q$, $q$Dalam fungsi: 5
Di luar: 10$q$, false, $q$Output baris 1 = Dalam fungsi: 5 (variabel lokal)$q$, 'exact'),
('modul-4-tantangan-5', 2, $q$$q$, $q$Dalam fungsi: 5
Di luar: 10$q$, true, $q$Output baris 2 = Di luar: 10 (variabel global tidak berubah)$q$, 'exact'),
('modul-4-tantangan-5', 3, $q$$q$, $q$Dalam fungsi: 5
Di luar: 10$q$, true, $q$Wajib mendeklarasikan x = 5 di dalam fungsi.$q$, 'exact'),
('modul-4-tantangan-6', 1, $q$16
1
100$q$, $q$4\.0\n82\n20\d\d$q$, false, $q$Input 16, 1, 100 → Output 4.0, 82, tahun berjalan.$q$, 'regex'),
('modul-4-tantangan-6', 2, $q$25
1
10$q$, $q$5\.0\n2\n20\d\d$q$, false, $q$Input 25, 1, 10 → Output 5.0, 2 (dengan seed 42), tahun berjalan.$q$, 'regex'),
('modul-4-tantangan-6', 3, $q$9
50
60$q$, $q$3\.0\n60\n20\d\d$q$, true, $q$Wajib menggunakan tiga cara import: import math, import random, from datetime import datetime.$q$, 'regex')
) AS v(slug, pos, input, expected, hidden, descr, mode)
JOIN exercises e ON e.slug = v.slug;
