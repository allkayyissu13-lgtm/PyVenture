
-- Seed Kompetisi 1: Python Starter Challenge: Code Your Logic
-- URL: pyventure.com/competition/python-starter-challenge
-- Sumber: KOMPETISI PROMNET PYVENTURE. Aman dijalankan ulang. Butuh migrasi 011.


-- Kompetisi. Waktu: 24 jam sejak seed pertama kali dijalankan
-- (menjalankan ulang TIDAK menggeser waktu; ubah starts_at/ends_at manual bila perlu).
INSERT INTO competitions (slug, title, subtitle, description, starts_at, ends_at, penalty_minutes,
                          created_as, access, python_version, rules, scoring_rules, prize_pool, reward_note)
VALUES ('python-starter-challenge', $q$Python Starter Challenge: Code Your Logic$q$, $q$Solve coding challenges and improve your Python programming skills!$q$, $q$Python Starter Challenge merupakan kompetisi pemrograman yang ditujukan bagi pemula untuk mengasah kemampuan dasar dalam menggunakan bahasa Python. Peserta ditantang untuk menyelesaikan berbagai permasalahan pemrograman melalui penerapan logika, variabel, operasi aritmatika, percabangan, dan perulangan.$q$,
        now(), now() + interval '24 hours', 0,
        $q$pyVenture$q$, 'public', '3.12',
        ARRAY[$q$Peserta wajib menggunakan Python 3.12.$q$, $q$Peserta harus mengerjakan soal sesuai instruksi yang diberikan.$q$, $q$Format input dan output harus sesuai dengan ketentuan setiap soal.$q$, $q$Peserta dapat menggunakan fitur Run Code untuk menguji program sebelum melakukan pengumpulan jawaban.$q$, $q$Setiap soal memiliki dua contoh input dan output sebagai panduan pengerjaan.$q$, $q$Pengumpulan jawaban harus dilakukan sebelum waktu kompetisi berakhir.$q$]::text[], ARRAY[$q$Total skor maksimal: 5.000 pts (Soal 1 – 800, Soal 2 – 900, Soal 3 – 1.000, Soal 4 – 1.100, Soal 5 – 1.200).$q$, $q$Jawaban benar mendapat seluruh nilai sesuai bobot soal.$q$, $q$Jawaban salah mendapat 0 pts.$q$, $q$Peserta bebas menggunakan pendekatan apa pun selama hasilnya benar.$q$, $q$Setiap soal hanya dapat memperoleh nilai maksimal satu kali.$q$, $q$Skor akhir merupakan akumulasi nilai dari seluruh soal yang berhasil dijawab dengan benar.$q$, $q$Peserta dengan skor tertinggi menempati peringkat teratas pada leaderboard.$q$, $q$Apabila terdapat skor yang sama, peserta dengan waktu penyelesaian lebih cepat mendapat peringkat lebih tinggi.$q$]::text[], 5000000, $q$+5.000 XP & Lencana GM$q$)
ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, description = EXCLUDED.description,
    penalty_minutes = EXCLUDED.penalty_minutes, created_as = EXCLUDED.created_as, access = EXCLUDED.access,
    python_version = EXCLUDED.python_version, rules = EXCLUDED.rules, scoring_rules = EXCLUDED.scoring_rules,
    prize_pool = EXCLUDED.prize_pool, reward_note = EXCLUDED.reward_note;

-- Soal kompetisi = exercises dengan is_public = false (tidak muncul di Learning).
INSERT INTO exercises (slug, title, description, difficulty, order_index,
                       input_format, output_format, solution_code, starter_code, xp, stage_id, is_public)
SELECT v.*, $q$# Tulis kode kamu di bawah ini
$q$, 0, NULL, false
FROM (VALUES
('psc-soal-1', $q$Jumlah Digit$q$, $q$Diberikan sebuah bilangan bulat positif N. Buatlah program untuk menghitung jumlah seluruh digit dari bilangan tersebut.$q$, 'beginner', 1,
 $q$Satu bilangan bulat N.$q$, $q$Tampilkan jumlah seluruh digit N.$q$, $q$n = input().strip()
print(sum(int(c) for c in n))
$q$),
('psc-soal-2', $q$Bilangan Terbesar Kedua$q$, $q$Diberikan N bilangan bulat yang berbeda. Buatlah program untuk menemukan bilangan terbesar kedua dari daftar tersebut.$q$, 'beginner', 2,
 $q$Baris pertama berisi bilangan bulat N.
Baris kedua berisi N bilangan bulat yang dipisahkan oleh spasi.$q$, $q$Tampilkan bilangan terbesar kedua.$q$, $q$n = int(input())
a = sorted(map(int, input().split()))
print(a[-2])
$q$),
('psc-soal-3', $q$Palindrome$q$, $q$Diberikan sebuah kata. Tentukan apakah kata tersebut merupakan palindrome, yaitu kata yang tetap sama jika dibaca dari depan maupun belakang.$q$, 'intermediate', 3,
 $q$Satu baris berisi sebuah kata.$q$, $q$Tampilkan YES jika kata merupakan palindrome, atau NO jika bukan.$q$, $q$kata = input().strip()
print("YES" if kata == kata[::-1] else "NO")
$q$),
('psc-soal-4', $q$Hitung Kemunculan$q$, $q$Diberikan N bilangan bulat dan sebuah bilangan X. Buatlah program untuk menghitung berapa kali bilangan X muncul dalam daftar tersebut.$q$, 'intermediate', 4,
 $q$Baris pertama berisi bilangan bulat N.
Baris kedua berisi N bilangan bulat yang dipisahkan oleh spasi.
Baris ketiga berisi bilangan bulat X yang akan dicari.$q$, $q$Tampilkan jumlah kemunculan bilangan X.$q$, $q$n = int(input())
a = list(map(int, input().split()))
x = int(input())
print(a.count(x))
$q$),
('psc-soal-5', $q$Geser ke Kanan$q$, $q$Diberikan sebuah daftar yang berisi N bilangan bulat dan sebuah bilangan K. Buatlah program untuk menggeser seluruh elemen daftar sebanyak K posisi ke kanan. Elemen yang melewati posisi terakhir akan kembali ke posisi awal.$q$, 'advanced', 5,
 $q$Baris pertama berisi bilangan bulat N dan K.
Baris kedua berisi N bilangan bulat yang dipisahkan oleh spasi.$q$, $q$Tampilkan daftar setelah dilakukan pergeseran ke kanan sebanyak K posisi (dipisahkan spasi).$q$, $q$n, k = map(int, input().split())
a = input().split()
k %= n
print(" ".join(a[n - k:] + a[:n - k]))
$q$)
) AS v(slug, title, description, difficulty, order_index, input_format, output_format, solution_code)
ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description, difficulty = EXCLUDED.difficulty,
    order_index = EXCLUDED.order_index, input_format = EXCLUDED.input_format,
    output_format = EXCLUDED.output_format, solution_code = EXCLUDED.solution_code,
    xp = EXCLUDED.xp, stage_id = EXCLUDED.stage_id, is_public = EXCLUDED.is_public;

-- Sample 1 & 2 ditampilkan (is_hidden = false), sisanya test case tersembunyi.
DELETE FROM test_cases WHERE exercise_id IN (SELECT id FROM exercises WHERE slug LIKE 'psc-soal-%');

INSERT INTO test_cases (exercise_id, position, input, expected_output, is_hidden, description)
SELECT e.id, v.pos, v.input, v.expected, v.hidden, v.descr
FROM (VALUES
('psc-soal-1', 1, $q$123$q$, $q$6$q$, false, $q$Sample 1$q$),
('psc-soal-1', 2, $q$4567$q$, $q$22$q$, false, $q$Sample 2$q$),
('psc-soal-1', 3, $q$1$q$, $q$1$q$, true, $q$Hidden 1$q$),
('psc-soal-1', 4, $q$1000000$q$, $q$1$q$, true, $q$Hidden 2$q$),
('psc-soal-1', 5, $q$999999$q$, $q$54$q$, true, $q$Hidden 3$q$),
('psc-soal-1', 6, $q$908070$q$, $q$24$q$, true, $q$Hidden 4$q$),
('psc-soal-2', 1, $q$5
10 5 8 20 15$q$, $q$15$q$, false, $q$Sample 1$q$),
('psc-soal-2', 2, $q$4
3 12 7 9$q$, $q$9$q$, false, $q$Sample 2$q$),
('psc-soal-2', 3, $q$2
-5 -1$q$, $q$-5$q$, true, $q$Hidden 1$q$),
('psc-soal-2', 4, $q$6
-1000 1000 0 999 -999 5$q$, $q$999$q$, true, $q$Hidden 2$q$),
('psc-soal-2', 5, $q$3
7 -3 2$q$, $q$2$q$, true, $q$Hidden 3$q$),
('psc-soal-3', 1, $q$katak$q$, $q$YES$q$, false, $q$Sample 1$q$),
('psc-soal-3', 2, $q$python$q$, $q$NO$q$, false, $q$Sample 2$q$),
('psc-soal-3', 3, $q$a$q$, $q$YES$q$, true, $q$Hidden 1$q$),
('psc-soal-3', 4, $q$abba$q$, $q$YES$q$, true, $q$Hidden 2$q$),
('psc-soal-3', 5, $q$ab$q$, $q$NO$q$, true, $q$Hidden 3$q$),
('psc-soal-3', 6, $q$kasurrusak$q$, $q$YES$q$, true, $q$Hidden 4$q$),
('psc-soal-3', 7, $q$level$q$, $q$YES$q$, true, $q$Hidden 5$q$),
('psc-soal-3', 8, $q$pyventure$q$, $q$NO$q$, true, $q$Hidden 6$q$),
('psc-soal-4', 1, $q$6
2 4 2 5 2 7
2$q$, $q$3$q$, false, $q$Sample 1$q$),
('psc-soal-4', 2, $q$5
1 3 5 7 9
4$q$, $q$0$q$, false, $q$Sample 2$q$),
('psc-soal-4', 3, $q$1
-1000
-1000$q$, $q$1$q$, true, $q$Hidden 1$q$),
('psc-soal-4', 4, $q$5
0 0 0 0 0
0$q$, $q$5$q$, true, $q$Hidden 2$q$),
('psc-soal-4', 5, $q$4
10 -10 10 -10
-10$q$, $q$2$q$, true, $q$Hidden 3$q$),
('psc-soal-5', 1, $q$5 2
1 2 3 4 5$q$, $q$4 5 1 2 3$q$, false, $q$Sample 1$q$),
('psc-soal-5', 2, $q$4 1
10 20 30 40$q$, $q$40 10 20 30$q$, false, $q$Sample 2$q$),
('psc-soal-5', 3, $q$3 0
7 8 9$q$, $q$7 8 9$q$, true, $q$Hidden 1$q$),
('psc-soal-5', 4, $q$3 3
7 8 9$q$, $q$7 8 9$q$, true, $q$Hidden 2$q$),
('psc-soal-5', 5, $q$1 1000
-5$q$, $q$-5$q$, true, $q$Hidden 3$q$),
('psc-soal-5', 6, $q$5 1000
1 2 3 4 5$q$, $q$1 2 3 4 5$q$, true, $q$Hidden 4$q$),
('psc-soal-5', 7, $q$4 7
-1 -2 -3 -4$q$, $q$-2 -3 -4 -1$q$, true, $q$Hidden 5$q$)
) AS v(slug, pos, input, expected, hidden, descr)
JOIN exercises e ON e.slug = v.slug;

-- Bobot soal: 800 / 900 / 1.000 / 1.100 / 1.200 = 5.000 pts
INSERT INTO competition_problems (competition_id, exercise_id, label, points, position, constraints)
SELECT c.id, e.id, v.label, v.points, v.pos, v.constraints
FROM (VALUES
('psc-soal-1', '1', 800, 1, ARRAY[$q$1 ≤ N ≤ 1.000.000$q$]::text[]),
('psc-soal-2', '2', 900, 2, ARRAY[$q$2 ≤ N ≤ 100$q$, $q$-1.000 ≤ A[i] ≤ 1.000$q$, $q$Seluruh bilangan berbeda$q$]::text[]),
('psc-soal-3', '3', 1000, 3, ARRAY[$q$1 ≤ Panjang kata ≤ 100$q$, $q$Kata terdiri dari huruf kecil.$q$]::text[]),
('psc-soal-4', '4', 1100, 4, ARRAY[$q$1 ≤ N ≤ 100$q$, $q$-1.000 ≤ A[i], X ≤ 1.000$q$]::text[]),
('psc-soal-5', '5', 1200, 5, ARRAY[$q$1 ≤ N ≤ 100$q$, $q$0 ≤ K ≤ 1.000$q$, $q$-1.000 ≤ A[i] ≤ 1.000$q$]::text[])
) AS v(slug, label, points, pos, constraints)
JOIN exercises e ON e.slug = v.slug
JOIN competitions c ON c.slug = 'python-starter-challenge'
ON CONFLICT (competition_id, label) DO UPDATE SET
    exercise_id = EXCLUDED.exercise_id, points = EXCLUDED.points,
    position = EXCLUDED.position, constraints = EXCLUDED.constraints;
