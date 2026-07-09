-- ============================================
-- MapanID - Database Schema & Seed Data
-- ============================================

DROP TABLE IF EXISTS anggaran CASCADE;
DROP TABLE IF EXISTS transaksi CASCADE;
DROP TABLE IF EXISTS kategori CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS roles CASCADE;

-- ====================
-- ROLES
-- ====================
CREATE TABLE roles (
    id_role SERIAL PRIMARY KEY,
    nama_role VARCHAR(50) NOT NULL UNIQUE
);

-- ====================
-- USERS
-- ====================
CREATE TABLE users (
    id_user SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    nama_lengkap VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    id_role INTEGER NOT NULL REFERENCES roles(id_role),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ====================
-- KATEGORI
-- ====================
CREATE TABLE kategori (
    id_kategori SERIAL PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL,
    tipe VARCHAR(20) NOT NULL CHECK (tipe IN ('PEMASUKAN', 'PENGELUARAN')),
    id_user INTEGER NOT NULL REFERENCES users(id_user)
);

-- ====================
-- TRANSAKSI
-- ====================
CREATE TABLE transaksi (
    id_transaksi SERIAL PRIMARY KEY,
    tanggal DATE NOT NULL,
    jumlah NUMERIC(15, 2) NOT NULL,
    keterangan VARCHAR(255),
    id_kategori INTEGER NOT NULL REFERENCES kategori(id_kategori),
    id_user INTEGER NOT NULL REFERENCES users(id_user)
);

-- ====================
-- ANGGARAN
-- ====================
CREATE TABLE anggaran (
    id_anggaran SERIAL PRIMARY KEY,
    jumlah_anggaran NUMERIC(15, 2) NOT NULL,
    sisa_anggaran NUMERIC(15, 2) NOT NULL,
    id_kategori INTEGER NOT NULL REFERENCES kategori(id_kategori),
    id_user INTEGER NOT NULL REFERENCES users(id_user)
);

-- ============================================
-- SEED DATA
-- ============================================

-- ------------------------
-- ROLES
-- ------------------------
INSERT INTO roles (nama_role) VALUES
    ('ADMIN'),
    ('USER');

-- ------------------------
-- USERS (password di-hash dengan BCrypt)
-- admin / admin123
-- user1 / user123
-- ------------------------
INSERT INTO users (username, password_hash, nama_lengkap, email, id_role, created_at) VALUES
    ('admin',  '$2a$10$kQGHiu7nuZSlGwDQV8QchOXuJo.6OAVZDk02Hz/R1L7xiiWjsiVa2', 'Admin MapanID',  'admin@mapanid.com',  1, '2024-01-01 00:00:00'),
    ('user1',  '$2a$10$0sTxUfkPrhLO3awVn.8Fi.i2hfS2T/OqtK9S6OnjXZw1jzofKXDUW', 'Alex Morgan',    'alex@email.com',     2, '2024-01-15 00:00:00');

-- ------------------------
-- KATEGORI (untuk admin & user1)
-- ------------------------
INSERT INTO kategori (nama_kategori, tipe, id_user) VALUES
    ('Gaji',          'PEMASUKAN',   1),
    ('Investasi',     'PEMASUKAN',   1),
    ('Freelance',     'PEMASUKAN',   1),
    ('Makanan',       'PENGELUARAN', 1),
    ('Transportasi',  'PENGELUARAN', 1),
    ('Belanja',       'PENGELUARAN', 1),
    ('Hiburan',       'PENGELUARAN', 1),
    ('Tagihan',       'PENGELUARAN', 1),
    ('Kesehatan',     'PENGELUARAN', 1),
    ('Gaji',          'PEMASUKAN',   2),
    ('Investasi',     'PEMASUKAN',   2),
    ('Freelance',     'PEMASUKAN',   2),
    ('Makanan',       'PENGELUARAN', 2),
    ('Transportasi',  'PENGELUARAN', 2),
    ('Belanja',       'PENGELUARAN', 2),
    ('Hiburan',       'PENGELUARAN', 2),
    ('Tagihan',       'PENGELUARAN', 2),
    ('Kesehatan',     'PENGELUARAN', 2);

-- ------------------------
-- TRANSAKSI (untuk user1 / Alex Morgan)
-- ------------------------
INSERT INTO transaksi (tanggal, jumlah, keterangan, id_kategori, id_user) VALUES
    ('2024-10-22',  8500000, 'Gaji bulan Oktober',       10, 2),
    ('2024-10-20',  150000, 'Project freelance website', 12, 2),
    ('2024-10-24',  450000, 'Belanja di Supermarket',    15, 2),
    ('2024-10-23',  25000,  'Makan siang',               13, 2),
    ('2024-10-21',  120000, 'Bensin',                    14, 2),
    ('2024-10-19',  55000,  'Netflix subscription',      16, 2),
    ('2024-10-18',  250000, 'Listrik & Air',             17, 2),
    ('2024-10-17',  150000, 'Cek kesehatan',             18, 2),
    ('2024-10-15',  500000, 'Beli baju',                 15, 2),
    ('2024-10-10',  200000, 'Makan malam keluarga',      13, 2);

-- ------------------------
-- ANGGARAN (untuk user1 / Alex Morgan)
-- ------------------------
INSERT INTO anggaran (jumlah_anggaran, sisa_anggaran, id_kategori, id_user) VALUES
    (1500000,  900000,  13, 2),   -- Makanan: 1.5jt, sisa 900rb
    (800000,   500000,  14, 2),   -- Transportasi
    (1000000,  300000,  15, 2),   -- Belanja
    (300000,   200000,  16, 2),   -- Hiburan
    (1500000,  800000,  17, 2),   -- Tagihan
    (500000,   250000,  18, 2);   -- Kesehatan
