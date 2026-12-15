-- =================================================================
-- Skrip Kueri SELECT & Fungsi Skalar Modul 7 - Klinik Sehat Medika 126
-- Nama : Mohammed Abdulalem Abdulsalam
-- NIM  : 25430126
-- =================================================================

USE klinik_126;

-- KI-01: Obat apa saja yang stoknya tinggal sedikit (kurang dari 100 unit)?
-- Harapan sebelum jalan: Muncul daftar obat dengan stok di bawah 100 diurutkan dari stok terkecil.
SELECT kode_obat, nama_obat, stok, harga_jual
FROM obat
WHERE stok < 100
ORDER BY stok ASC;

-- KI-02: Obat mana saja yang termasuk dalam kelompok kode tertentu (IN)?
-- Harapan sebelum jalan: Muncul obat dengan kode OBT-001, OBT-002, atau OBT-005.
SELECT kode_obat, UPPER(nama_obat) AS nama_kapital, stok
FROM obat
WHERE kode_obat IN ('OBT-001', 'OBT-002', 'OBT-005')
ORDER BY kode_obat ASC;

-- KI-03: Pembayaran nota mana saja yang terjadi pada rentang tanggal 1 November 2026 (BETWEEN)?
-- Harapan sebelum jalan: Muncul transaksi pembayaran pada tanggal tersebut dengan batas waktu yang jelas.
SELECT no_nota, no_rekam_medis, tgl_bayar, total_bayar
FROM pembayaran
WHERE tgl_bayar >= '2026-11-01 00:00:00' AND tgl_bayar < '2026-11-02 00:00:00'
ORDER BY tgl_bayar ASC;

-- KI-04: Pasien mana saja yang nomor HP-nya masih kosong / belum tercatat (IS NULL)?
-- Harapan sebelum jalan: Muncul data pasien dengan no_hp_pasien NULL dan tampilkan '-' sebagai pengganti.
SELECT id_pasien, nik_pasien, nama_pasien, IFNULL(no_hp_pasien, '-') AS no_hp
FROM pasien
WHERE no_hp_pasien IS NULL
ORDER BY id_pasien ASC;

-- KI-05: Siapa saja pasien yang namanya mengandung huruf 'a' dan format labelnya rapi (LIKE, CONCAT, CASE)?
-- Harapan sebelum jalan: Muncul pasien dengan nama mengandung 'a' beserta label NIK dan status kelengkapan HP.
SELECT CONCAT(nama_pasien, ' (NIK: ', nik_pasien, ')') AS label_pasien,
       CASE WHEN no_hp_pasien IS NULL THEN 'Perlu update HP'
            ELSE 'Kontak lengkap' END AS status_kontak
FROM pasien
WHERE nama_pasien LIKE '%a%'
ORDER BY nama_pasien ASC;

-- KI-06: Bagaimana tampilan tanggal dan selisih hari pemeriksaan sejak 1 November 2026 (DATE_FORMAT, DATEDIFF)?
-- Harapan sebelum jalan: Muncul nomor rekam medis, tanggal format dd-mm-YYYY, dan selisih hari.
SELECT no_rekam_medis,
       DATE_FORMAT(tgl_pemeriksaan, '%d-%m-%Y') AS tgl_indo,
       DATEDIFF('2026-11-01', DATE(tgl_pemeriksaan)) AS selisih_hari_dari_1_nov
FROM pemeriksaan
ORDER BY tgl_pemeriksaan DESC
LIMIT 5;

-- KI-07: Berapa subtotal per baris pada setiap rincian resep obat?
-- Harapan sebelum jalan: Muncul no_rekam_medis, kode_obat, jumlah_obat, harga_saat_transaksi, dan subtotal.
SELECT no_rekam_medis,
       kode_obat,
       jumlah_obat,
       harga_saat_transaksi,
       (jumlah_obat * harga_saat_transaksi) AS subtotal
FROM detail_resep
ORDER BY no_rekam_medis ASC, kode_obat ASC;

-- KI-08: Bagaimana tampilan harga jual obat yang dibulatkan dan diformat rupiah (ROUND, FORMAT)?
-- Harapan sebelum jalan: Muncul nama obat dan harga yang mudah dibaca.
SELECT kode_obat,
       nama_obat,
       ROUND(harga_jual, 0) AS harga_bulat,
       CONCAT('Rp', FORMAT(harga_jual, 0, 'id_ID')) AS harga_rupiah
FROM obat
ORDER BY harga_jual DESC;

-- KI-09: Dokter mana saja yang nomor STR-nya berawalan 'STR-12345-' (LIKE)?
-- Harapan sebelum jalan: Muncul daftar dokter dengan awalan STR tersebut.
SELECT id_dokter, nama_dokter, spesialisasi, no_str
FROM dokter
WHERE no_str LIKE 'STR-12345-%'
ORDER BY id_dokter ASC;

-- KI-10: Pembayaran mana saja yang nilai total bayarnya di atas atau sama dengan 10000 dan diberi label kategori nominal (CASE)?
-- Harapan sebelum jalan: Muncul nota pembayaran dengan kategori nominal transaksi.
SELECT no_nota,
       no_rekam_medis,
       total_bayar,
       CASE WHEN total_bayar >= 12000 THEN 'Nominal Menengah'
            ELSE 'Nominal Dasar' END AS kategori_bayar
FROM pembayaran
WHERE total_bayar >= 10000
ORDER BY total_bayar DESC;

-- Catatan KI Lanjutan (Memerlukan JOIN / Agregasi lintas tabel - Pertemuan berikutnya):
-- - Menampilkan nama pasien dan nama dokter pada setiap pemeriksaan (butuh JOIN pasien & dokter).
-- - Menghitung total pendapatan seluruh pembayaran klinik (butuh fungsi agregat SUM).