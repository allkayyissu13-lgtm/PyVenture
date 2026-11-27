
-- Seed Latihan Soal Modul 5: 6 tantangan (3 Easy 10 poin, 2 Medium 30 poin, 1 Hard 50 poin)
-- Sumber: LATIHAN TEST CASE MODUL 5. Aman dijalankan ulang. Jalankan setelah stage5.sql.
-- difficulty: beginner = Easy, intermediate = Medium, advanced = Hard. xp = poin maksimal.


INSERT INTO exercises (slug, title, description, story, difficulty, order_index, xp, estimated_minutes,
                       input_format, output_format, starter_code, solution_code,
                       feedback_correct, feedback_wrong, required_patterns, forbidden_patterns,
                       stage_id, is_public, penalty_percent)
SELECT v.*, s.id, true, 30
FROM (VALUES
('modul-5-tantangan-1', $q$Ruang Cetakan (Class & Object)$q$, $q$Buat class Buku dengan __init__(self, judul, penulis) yang menyimpan judul dan penulis sebagai attribute. Buat dua object:
- buku1 = Buku("Python Dasar", "Budi")
- buku2 = Buku("Struktur Data", "Ani")
Cetak judul buku1 dan penulis buku2 masing-masing di baris baru.$q$, $q$Setelah keluar dari Menara Fungsi & Modul, kamu tiba di Kastel OOP di PyVenture. Di ruang pertama, ada mesin cetakan ajaib. Penjaga ruang berkata, "Class adalah cetakan, object adalah barang jadi. Buatlah cetakan dan hasilkan barangnya!"$q$,
 'beginner', 1, 10, 5,
 $q$(Tidak ada input)$q$, $q$Python Dasar
Ani$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$class Buku:
    def __init__(self, judul, penulis):
        self.judul = judul
        self.penulis = penulis

buku1 = Buku("Python Dasar", "Budi")
buku2 = Buku("Struktur Data", "Ani")
print(buku1.judul)
print(buku2.penulis)
$q$,
 $q$Tepat! Cetakan bekerja! Setiap object punya attribute sendiri. buku1.judul mengambil judul milik buku1, buku2.penulis mengambil penulis milik buku2.$q$, $q$__init__ menginisialisasi attribute; self merujuk ke object itu sendiri. Setiap object punya attribute sendiri-sendiri meski dari class yang sama.$q$,
 ARRAY[$q$class $q$, $q$__init__$q$, $q$self.$q$]::text[], '{}'::text[]),
('modul-5-tantangan-2', $q$Aula Init (init & Attribute dengan Input)$q$, $q$Buat class Mobil dengan __init__(self, merk, warna) yang menyimpan merk dan warna sebagai attribute. Minta user memasukkan merk dan warna, buat object mobil1, lalu cetak merk dan warnanya masing-masing di baris baru.$q$, $q$Kamu memasuki Aula Init di PyVenture. Di sini, setiap object baru harus diisi datanya lewat __init__. Penjaga aula berkata, "Isi data object dengan benar, atau object itu akan kosong!"$q$,
 'beginner', 2, 10, 5,
 $q$Baris 1: merk
Baris 2: warna$q$, $q$merk
warna$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$class Mobil:
    def __init__(self, merk, warna):
        self.merk = merk
        self.warna = warna

merk = input()
warna = input()
mobil1 = Mobil(merk, warna)
print(mobil1.merk)
print(mobil1.warna)
$q$,
 $q$Tepat! Aula Init terbuka! __init__ otomatis dipanggil saat Mobil(merk, warna) dibuat, mengisi attribute self.merk dan self.warna.$q$, $q$__init__ menginisialisasi attribute; self merujuk ke object itu sendiri.$q$,
 ARRAY[$q$__init__$q$, $q$self.merk$q$, $q$self.warna$q$]::text[], '{}'::text[]),
('modul-5-tantangan-3', $q$Ruang Method (Method di dalam Class)$q$, $q$Buat class Mobil dengan __init__(self, merk, warna) dan method info() yang mengembalikan string "Mobil <merk> berwarna <warna>". Buat object dengan merk "Toyota" dan warna "Merah", lalu cetak hasil info().$q$, $q$Kamu memasuki Ruang Method di PyVenture. Di sini, setiap object punya perilaku (method) yang bisa dipanggil. Penjaga ruang berkata, "Method adalah fungsi milik object. Panggil lewat object-nya!"$q$,
 'beginner', 3, 10, 5,
 $q$(Tidak ada input)$q$, $q$Mobil Toyota berwarna Merah$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$class Mobil:
    def __init__(self, merk, warna):
        self.merk = merk
        self.warna = warna

    def info(self):
        return f"Mobil {self.merk} berwarna {self.warna}"

mobil = Mobil("Toyota", "Merah")
print(mobil.info())
$q$,
 $q$Tepat! Ruang Method terbuka! Method info() mengakses attribute lewat self.merk dan self.warna, lalu mengembalikan string yang diformat.$q$, $q$Method punya parameter self dan dipanggil lewat object (mobil.info()); gunakan return agar nilai bisa dicetak.$q$,
 ARRAY[$q$def info(self$q$, $q$return$q$]::text[], '{}'::text[]),
('modul-5-tantangan-4', $q$Lorong Warisan (Inheritance & Override)$q$, $q$Buat parent class Hewan dengan method bersuara() yang mengembalikan "Suara hewan". Buat child class Kucing(Hewan) yang meng-override bersuara() menjadi "Meong". Minta user memasukkan nama hewan, buat object Kucing, lalu cetak bersuara().$q$, $q$Kamu memasuki Lorong Warisan di PyVenture. Di sini, child class mewarisi sifat parent, tapi bisa meng-override method. Penjaga lorong berkata, "Buat child class yang mewarisi parent, lalu override method-nya!"$q$,
 'intermediate', 4, 30, 15,
 $q$Satu baris berisi nama hewan.$q$, $q$Meong$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$class Hewan:
    def bersuara(self):
        return "Suara hewan"

class Kucing(Hewan):
    def bersuara(self):
        return "Meong"

nama = input()
k = Kucing()
print(k.bersuara())
$q$,
 $q$Tepat! Lorong Warisan terlewati! Kucing mewarisi Hewan, tapi meng-override bersuara() sehingga outputnya "Meong", bukan "Suara hewan".$q$, $q$class Kucing(Hewan) mewarisi parent; method bersuara() di child menimpa (override) method parent.$q$,
 ARRAY[$q$class Kucing(Hewan)$q$, $q$def bersuara$q$]::text[], '{}'::text[]),
('modul-5-tantangan-5', $q$Ruang Rahasia (Enkapsulasi / Private Attribute)$q$, $q$Buat class Rekening dengan __init__(self, saldo) yang menyimpan __saldo (private). Buat method cek_saldo() yang mengembalikan __saldo dan setor(jumlah) yang menambah __saldo jika jumlah > 0. Minta user memasukkan saldo awal dan jumlah setor, lalu cetak saldo sebelum dan sesudah setor.$q$, $q$Kamu memasuki Ruang Rahasia di PyVenture. Di sini, data rahasia disembunyikan dengan awalan __ (private). Penjaga ruang berkata, "Data private tidak bisa diakses langsung dari luar, gunakan method getter!"$q$,
 'intermediate', 5, 30, 15,
 $q$Baris 1: saldo awal
Baris 2: jumlah setor$q$, $q$saldo sebelum setor
saldo sesudah setor$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$class Rekening:
    def __init__(self, saldo):
        self.__saldo = saldo

    def cek_saldo(self):
        return self.__saldo

    def setor(self, jumlah):
        if jumlah > 0:
            self.__saldo += jumlah

saldo_awal = int(input())
jumlah_setor = int(input())
r = Rekening(saldo_awal)
print(r.cek_saldo())
r.setor(jumlah_setor)
print(r.cek_saldo())
$q$,
 $q$Tepat! Ruang Rahasia terbuka! __saldo tidak bisa diakses langsung dari luar (r.__saldo akan error), tapi bisa lewat method cek_saldo(). setor() menambah saldo hanya jika jumlah > 0.$q$, $q$__saldo di-mangle jadi _Rekening__saldo; akses langsung dari luar error. Gunakan method getter cek_saldo() untuk membaca nilai private.$q$,
 ARRAY[$q$__saldo$q$, $q$def cek_saldo$q$]::text[], '{}'::text[]),
('modul-5-tantangan-6', $q$Puncak Kastel (Inheritance + super() + Override)$q$, $q$Buat parent class Karyawan dengan __init__(self, nama, gaji) dan method info() yang mengembalikan "<nama>: <gaji>". Buat child class Manajer(Karyawan) dengan __init__(self, nama, gaji, tunjangan) yang memanggil super().__init__(nama, gaji) lalu menyimpan tunjangan. Override info() di Manajer agar mengembalikan "<nama> (Manajer): <gaji + tunjangan>". Minta user memasukkan nama, gaji, dan tunjangan, buat object Manajer, lalu cetak info().$q$, $q$Inilah tantangan terakhir di Kastel OOP! Kamu tiba di Puncak Kastel. Di sini, kamu harus menggabungkan tiga konsep lanjutan: inheritance (child mewarisi parent), super() (memanggil method parent dari child), dan override (child mendefinisikan ulang method parent).$q$,
 'advanced', 6, 50, 45,
 $q$Baris 1: nama
Baris 2: gaji
Baris 3: tunjangan$q$, $q$<nama> (Manajer): <gaji + tunjangan>$q$,
 $q$# Tulis kode kamu di bawah ini
$q$, $q$class Karyawan:
    def __init__(self, nama, gaji):
        self.nama = nama
        self.gaji = gaji

    def info(self):
        return f"{self.nama}: {self.gaji}"

class Manajer(Karyawan):
    def __init__(self, nama, gaji, tunjangan):
        super().__init__(nama, gaji)
        self.tunjangan = tunjangan

    def info(self):
        return f"{self.nama} (Manajer): {self.gaji + self.tunjangan}"

nama = input()
gaji = int(input())
tunjangan = int(input())
m = Manajer(nama, gaji, tunjangan)
print(m.info())
$q$,
 $q$Tepat! Puncak Kastel terbuka! super().__init__(nama, gaji) menginisialisasi attribute parent, lalu child menambah tunjangan. Override info() membuat output berbeda dari parent. Selamat, kamu resmi menjadi OOP Sorcerer! 🎉$q$, $q$Tanpa super().__init__(nama, gaji), attribute nama dan gaji tidak akan diinisialisasi. Override info() di child menimpa method parent.$q$,
 ARRAY[$q$super().__init__$q$, $q$class Manajer(Karyawan)$q$, $q$def info$q$]::text[], '{}'::text[])
) AS v(slug, title, description, story, difficulty, order_index, xp, estimated_minutes,
       input_format, output_format, starter_code, solution_code,
       feedback_correct, feedback_wrong, required_patterns, forbidden_patterns)
CROSS JOIN stages s
WHERE s.slug = 'modul-5'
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
WHERE exercise_id IN (SELECT id FROM exercises WHERE slug LIKE 'modul-5-tantangan-%');

INSERT INTO test_cases (exercise_id, position, input, expected_output, is_hidden, description, match_mode)
SELECT e.id, v.pos, v.input, v.expected, v.hidden, v.descr, v.mode
FROM (VALUES
('modul-5-tantangan-1', 1, $q$$q$, $q$Python Dasar
Ani$q$, false, $q$Output baris 1 = Python Dasar$q$, 'exact'),
('modul-5-tantangan-1', 2, $q$$q$, $q$Python Dasar
Ani$q$, true, $q$Output baris 2 = Ani$q$, 'exact'),
('modul-5-tantangan-1', 3, $q$$q$, $q$Python Dasar
Ani$q$, true, $q$Wajib menggunakan class, __init__, dan self untuk menyimpan attribute.$q$, 'exact'),
('modul-5-tantangan-2', 1, $q$Toyota
Merah$q$, $q$Toyota
Merah$q$, false, $q$Input Toyota, Merah → Output Toyota, Merah$q$, 'exact'),
('modul-5-tantangan-2', 2, $q$Honda
Biru$q$, $q$Honda
Biru$q$, false, $q$Input Honda, Biru → Output Honda, Biru$q$, 'exact'),
('modul-5-tantangan-2', 3, $q$Suzuki
Hitam$q$, $q$Suzuki
Hitam$q$, true, $q$Wajib menggunakan __init__ dengan parameter self, merk, warna.$q$, 'exact'),
('modul-5-tantangan-3', 1, $q$$q$, $q$Mobil Toyota berwarna Merah$q$, false, $q$Output harus Mobil Toyota berwarna Merah$q$, 'exact'),
('modul-5-tantangan-3', 2, $q$$q$, $q$Mobil Toyota berwarna Merah$q$, true, $q$Wajib menggunakan method info() dengan parameter self.$q$, 'exact'),
('modul-5-tantangan-3', 3, $q$$q$, $q$Mobil Toyota berwarna Merah$q$, true, $q$Method harus menggunakan return (bukan print di dalam method).$q$, 'exact'),
('modul-5-tantangan-4', 1, $q$Kitty$q$, $q$Meong$q$, false, $q$Input Kitty → Output Meong$q$, 'exact'),
('modul-5-tantangan-4', 2, $q$Tom$q$, $q$Meong$q$, true, $q$Wajib menggunakan inheritance (class Kucing(Hewan)).$q$, 'exact'),
('modul-5-tantangan-4', 3, $q$Oyen$q$, $q$Meong$q$, true, $q$Wajib meng-override method bersuara() di child class.$q$, 'exact'),
('modul-5-tantangan-5', 1, $q$100000
50000$q$, $q$100000
150000$q$, false, $q$Input 100000, 50000 → Output 100000, 150000$q$, 'exact'),
('modul-5-tantangan-5', 2, $q$200000
30000$q$, $q$200000
230000$q$, false, $q$Input 200000, 30000 → Output 200000, 230000$q$, 'exact'),
('modul-5-tantangan-5', 3, $q$50000
0$q$, $q$50000
50000$q$, true, $q$Wajib menggunakan attribute private __saldo dan method cek_saldo(); setor 0 tidak menambah saldo.$q$, 'exact'),
('modul-5-tantangan-6', 1, $q$Budi
5000
2000$q$, $q$Budi (Manajer): 7000$q$, false, $q$Input Budi, 5000, 2000 → Output Budi (Manajer): 7000$q$, 'exact'),
('modul-5-tantangan-6', 2, $q$Ani
6000
1500$q$, $q$Ani (Manajer): 7500$q$, false, $q$Input Ani, 6000, 1500 → Output Ani (Manajer): 7500$q$, 'exact'),
('modul-5-tantangan-6', 3, $q$Citra
8000
0$q$, $q$Citra (Manajer): 8000$q$, true, $q$Wajib menggunakan super().__init__(), inheritance, dan override info().$q$, 'exact')
) AS v(slug, pos, input, expected, hidden, descr, mode)
JOIN exercises e ON e.slug = v.slug;
