
-- ==================================================
-- DATABASE SISTEM INFORMASI EKSTRAKURIKULER
-- ==================================================

DROP DATABASE IF EXISTS db_ekstrakurikuler;

CREATE DATABASE db_ekstrakurikuler
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE db_ekstrakurikuler;


-- ==================================================
-- 1. TABEL USERS
-- ==================================================

CREATE TABLE users (
    id_user INT UNSIGNED NOT NULL AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin','siswa') NOT NULL DEFAULT 'siswa',
    PRIMARY KEY (id_user),
    UNIQUE KEY uq_users_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ==================================================
-- 2. TABEL SISWA
-- ==================================================

CREATE TABLE siswa (
    id_siswa INT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_user INT UNSIGNED NOT NULL,
    nis VARCHAR(20) NOT NULL,
    nama_siswa VARCHAR(100) NOT NULL,
    kelas VARCHAR(20) NOT NULL,
    jenis_kelamin ENUM('Laki-laki','Perempuan') NOT NULL,
    no_hp VARCHAR(15) NULL,
    PRIMARY KEY (id_siswa),
    UNIQUE KEY uq_siswa_id_user (id_user),
    UNIQUE KEY uq_siswa_nis (nis),
    CONSTRAINT fk_siswa_users
        FOREIGN KEY (id_user) REFERENCES users (id_user)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ==================================================
-- 3. TABEL EKSTRAKURIKULER
-- ==================================================

CREATE TABLE ekstrakurikuler (
    id_ekskul INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nama_ekskul VARCHAR(100) NOT NULL,
    deskripsi TEXT NULL,
    kuota INT UNSIGNED NOT NULL,
    lokasi_default VARCHAR(100) NULL,
    PRIMARY KEY (id_ekskul),
    UNIQUE KEY uq_ekskul_nama (nama_ekskul),
    CONSTRAINT chk_ekskul_kuota CHECK (kuota > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ==================================================
-- 4. TABEL PEMBINA
-- ==================================================

CREATE TABLE pembina (
    id_pembina INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nama_pembina VARCHAR(100) NOT NULL,
    no_hp VARCHAR(15) NULL,
    PRIMARY KEY (id_pembina)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ==================================================
-- 5. TABEL PENDAFTARAN
-- ==================================================

CREATE TABLE pendaftaran (
    id_pendaftaran INT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_siswa INT UNSIGNED NOT NULL,
    id_ekskul INT UNSIGNED NOT NULL,
    tanggal_daftar DATE NOT NULL,
    status ENUM('menunggu','diterima','ditolak') NOT NULL DEFAULT 'menunggu',
    PRIMARY KEY (id_pendaftaran),
    UNIQUE KEY uq_pendaftaran_siswa_ekskul (id_siswa, id_ekskul),
    CONSTRAINT fk_pendaftaran_siswa
        FOREIGN KEY (id_siswa) REFERENCES siswa (id_siswa)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_pendaftaran_ekskul
        FOREIGN KEY (id_ekskul) REFERENCES ekstrakurikuler (id_ekskul)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ==================================================
-- 6. TABEL JADWAL
-- ==================================================

CREATE TABLE jadwal (
    id_jadwal INT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_ekskul INT UNSIGNED NOT NULL,
    id_pembina INT UNSIGNED NOT NULL,
    hari ENUM('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu') NOT NULL,
    jam_mulai TIME NOT NULL,
    jam_selesai TIME NOT NULL,
    lokasi VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_jadwal),
    UNIQUE KEY uq_jadwal_sesi (id_ekskul, hari, jam_mulai),
    CONSTRAINT chk_jadwal_jam CHECK (jam_selesai > jam_mulai),
    CONSTRAINT fk_jadwal_ekskul
        FOREIGN KEY (id_ekskul) REFERENCES ekstrakurikuler (id_ekskul)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_jadwal_pembina
        FOREIGN KEY (id_pembina) REFERENCES pembina (id_pembina)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ==================================================
-- 7. TABEL KEHADIRAN
-- ==================================================

CREATE TABLE kehadiran (
    id_kehadiran INT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_pendaftaran INT UNSIGNED NOT NULL,
    id_jadwal INT UNSIGNED NOT NULL,
    tanggal DATE NOT NULL,
    status_kehadiran ENUM('hadir','izin','sakit','alpa') NOT NULL,
    PRIMARY KEY (id_kehadiran),
    UNIQUE KEY uq_kehadiran_pertemuan (id_pendaftaran, id_jadwal, tanggal),
    CONSTRAINT fk_kehadiran_pendaftaran
        FOREIGN KEY (id_pendaftaran) REFERENCES pendaftaran (id_pendaftaran)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_kehadiran_jadwal
        FOREIGN KEY (id_jadwal) REFERENCES jadwal (id_jadwal)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ==================================================
-- DATA CONTOH
-- ==================================================

-- Data users
INSERT INTO users (id_user, username, password, role) VALUES
(1, 'admin', '$2y$10$hUg50sCnz.rYz3PrI/fc9uu3C2cZm7eCXuA2HNyUb8uJ4KKhRuEbO', 'admin'),
(2, 'rani01', '$2y$10$XxnM0C9OpDzq.QEb0riO4e7fHeYqTiQsOxwJR.OpKRgaBfdmu9w5u', 'siswa'),
(3, 'budi02', '$2y$10$zxrXLEkbQT1tZqyYWh/juujF15R14bkWRZnhsxgqk.lwJRzAyLfQS', 'siswa'),
(4, 'citra03', '$2y$10$3UbHp52xE1vEtt8zrJ463.49.rrywI3nOsTV5ihI8WlKPMuiqqxre', 'siswa');


-- Data siswa
INSERT INTO siswa (id_siswa, id_user, nis, nama_siswa, kelas, jenis_kelamin, no_hp) VALUES
(1, 2, '2024001', 'Rani', 'X IPA 1', 'Perempuan', '081300000001'),
(2, 3, '2024002', 'Budi', 'X IPS 2', 'Laki-laki', '081300000002'),
(3, 4, '2024003', 'Citra', 'X IPA 2', 'Perempuan', NULL);


-- Data ekstrakurikuler
INSERT INTO ekstrakurikuler (id_ekskul, nama_ekskul, deskripsi, kuota, lokasi_default) VALUES
(1, 'Futsal', 'Latihan futsal untuk melatih kerja sama tim dan kebugaran.', 30, 'Lapangan Futsal'),
(2, 'PMR', 'Palang Merah Remaja: latihan pertolongan pertama dan kepedulian sosial.', 20, 'Ruang UKS'),
(3, 'Pramuka', 'Kegiatan kepramukaan: kedisiplinan, keterampilan, dan kemandirian.', 25, 'Lapangan Upacara');


-- Data pembina
INSERT INTO pembina (id_pembina, nama_pembina, no_hp) VALUES
(1, 'Andi Saputra', '081200000011'),
(2, 'Sari Wulandari', '081200000012'),
(3, 'Bambang Hartono', '081200000013');


-- Data pendaftaran
INSERT INTO pendaftaran (id_pendaftaran, id_siswa, id_ekskul, tanggal_daftar, status) VALUES
(1, 1, 1, '2026-07-20', 'diterima'),
(2, 1, 2, '2026-07-21', 'diterima'),
(3, 2, 1, '2026-07-22', 'menunggu'),
(4, 2, 3, '2026-07-22', 'ditolak');


-- Data jadwal
INSERT INTO jadwal (id_jadwal, id_ekskul, id_pembina, hari, jam_mulai, jam_selesai, lokasi) VALUES
(1, 1, 1, 'Senin', '15:00:00', '17:00:00', 'Lapangan Futsal'),
(2, 1, 1, 'Kamis', '15:00:00', '17:00:00', 'Lapangan Futsal'),
(3, 2, 2, 'Rabu', '14:00:00', '16:00:00', 'Ruang UKS'),
(4, 3, 3, 'Jumat', '15:30:00', '17:30:00', 'Lapangan Upacara');


-- Data kehadiran
INSERT INTO kehadiran (id_kehadiran, id_pendaftaran, id_jadwal, tanggal, status_kehadiran) VALUES
(1, 1, 1, '2026-08-03', 'hadir'),
(2, 1, 1, '2026-08-10', 'izin'),
(3, 2, 3, '2026-08-05', 'hadir');


-- ==================================================
-- SELESAI
-- ==================================================
