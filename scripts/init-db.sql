CREATE TABLE IF NOT EXISTS catatan (
    id SERIAL PRIMARY KEY,
    judul VARCHAR(255) NOT NULL,
    isi TEXT,
    dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Hapus data contoh lama jika ada, supaya tidak duplikat saat di-run ulang
DELETE FROM catatan WHERE judul LIKE '%Maria Rindiani Gonas%';

INSERT INTO catatan (judul, isi) VALUES
    ('Selamat Datang di Platform Maria Rindiani Gonas - Kelas A - NIM 26110004', 'Ini adalah catatan pertama dari database PostgreSQL!'),
    ('Platform Security Basics', 'CPMK-4 Platform - RBAC, Resource Limits, Healthcheck, dan Backup.'),
    ('Data dari Maria Rindiani Gonas', 'Data ini diambil langsung dari database, bukan hardcode di HTML.');