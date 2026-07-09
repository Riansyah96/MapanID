# MapanID — Personal Finance Manager

Aplikasi pencatatan keuangan pribadi berbasis web dengan konsep **skeuomorphic design**. Dibangun menggunakan **Jakarta EE 10 (Servlet + JSP)** dengan database **PostgreSQL**.

---

## Fitur

### Autentikasi
- Registrasi pengguna baru (BCrypt password hashing)
- Login / Logout (session-based, 30 menit timeout)
- Proteksi halaman via AuthFilter (seluruh route kecuali `/login`, `/register`, `/logout`)

### Dashboard
- Ringkasan keuangan: total pemasukan, total pengeluaran, dan saldo
- 5 transaksi terbaru
- Perhitungan otomatis dari database

### Transaksi
- Form input transaksi dengan:
  - Tanggal (date picker)
  - Jumlah (nominal Rupiah)
  - Kategori (dropdown dinamis dari database)
  - Keterangan (teks bebas)
- Validasi server-side
- Penyimpanan ke database PostgreSQL

### Riwayat Transaksi
- Tabel riwayat transaksi per pengguna
- Informasi: tanggal, kategori, keterangan, jumlah
- Fitur filter / pencarian client-side (JavaScript)
- Kode warna: hijau untuk pemasukan, merah untuk pengeluaran

### Anggaran (Budget)
- Progress bar per kategori anggaran
- Persentase penggunaan anggaran real-time
- Sidebar dinamis menampilkan anggaran pengguna yang sedang login

### Profil Developer
- Halaman About berisi informasi developer
- Bahasa Indonesia / Inggris (toggle ID/EN)

---

## Tech Stack

### Backend
| Teknologi | Versi |
|---|---|
| Jakarta EE | 10 (Servlet 6.0, JSP 3.1) |
| Apache Tomcat | 10.1 |
| Java | 11+ |
| PostgreSQL | 15 |
| BCrypt (jBCrypt) | 0.4 |
| Maven | 3.9+ |

### Frontend
| Teknologi | Keterangan |
|---|---|
| Tailwind CSS | CDN via `cdn.tailwindcss.com` |
| Material Icons Round | Google Fonts Icons |
| Anthropic Serif + Sans | Font via jsDelivr CDN |
| Skeuomorphic CSS | Custom styles (gradients, emboss, bevel) |
| JSTL | `jakarta.tags.core`, `jakarta.tags.fmt` |

### Deployment
- Docker Compose (app + database container)
- WAR deployment ke Tomcat

---

## Prerequisites

- **Docker** & **Docker Compose** (cara termudah)
- Atau: **Java 11+**, **Maven 3.9+**, **Tomcat 10.1**, **PostgreSQL 15**

---

## Instalasi & Menjalankan

### Via Docker (Direkomendasikan)

```bash
# 1. Clone project
git clone <repo-url>
cd PBO_KeuanganPribadi

# 2. Build & jalankan
docker-compose up --build

# 3. Akses aplikasi
#    http://localhost:8282
```

### Via Maven + Tomcat (Manual)

```bash
# 1. Buat database PostgreSQL
createdb keuangan_pribadi

# 2. Jalankan seed SQL
psql -d keuangan_pribadi -f db/init/seed.sql

# 3. Build project
mvn clean package

# 4. Deploy target/*.war ke Tomcat 10.1

# 5. Akses aplikasi
#    http://localhost:8080/keuanganweb
```

**Catatan:** Untuk mode non-Docker, pastikan `KoneksiDB.java` atau environment variable `DB_URL`, `DB_USER`, `DB_PASS` mengarah ke PostgreSQL lokal (`localhost:5432`).

---

## Akun Default (Seed Data)

Setelah menjalankan `db/init/seed.sql`:

| Role | Username | Password |
|---|---|---|
| Admin | `admin` | `admin123` |
| User | `user1` | `user123` |

Data transaksi dan anggaran sudah tersedia untuk akun `user1`.

---

## Struktur Database

```
roles        (id_role, nama_role)
users        (id_user, username, password_hash, nama_lengkap, email, id_role, created_at)
kategori     (id_kategori, nama_kategori, tipe [PEMASUKAN/PENGELUARAN], id_user)
transaksi    (id_transaksi, tanggal, jumlah, keterangan, id_kategori, id_user)
anggaran     (id_anggaran, jumlah_anggaran, sisa_anggaran, id_kategori, id_user)
```

---

## Struktur Proyek

```
PBO_KeuanganPribadi/
├── docker-compose.yml          # Docker Compose (app + db)
├── Dockerfile                  # Build: Maven → Tomcat WAR
├── pom.xml                     # Maven dependencies & plugins
├── db/
│   └── init/
│       └── seed.sql            # Schema + seed data (DDL + DML)
└── src/
    └── main/
        ├── java/
        │   ├── controller/      # Servlet controllers
        │   │   ├── AuthController.java        # /login, /logout, /register
        │   │   ├── DashboardController.java   # /dashboard
        │   │   ├── TransaksiController.java   # /transaksi
        │   │   ├── RiwayatController.java     # /riwayat
        │   │   ├── AboutController.java       # /about
        │   │   └── BaseController.java        # Abstract base (render, sidebar)
        │   ├── dao/              # Data Access Objects
        │   │   ├── UserDAO.java
        │   │   ├── RoleDAO.java
        │   │   ├── KategoriDAO.java
        │   │   ├── TransaksiDAO.java
        │   │   └── AnggaranDAO.java
        │   ├── model/            # Entity classes
        │   │   ├── User.java
        │   │   ├── Role.java
        │   │   ├── Kategori.java
        │   │   ├── Transaksi.java
        │   │   └── Anggaran.java
        │   ├── filter/           # Servlet filters
        │   │   ├── AuthFilter.java            # Authentication guard
        │   │   └── SidebarFilter.java         # (no-op, deprecated)
        │   └── util/
        │       └── KoneksiDB.java             # JDBC connection manager
        └── webapp/
            ├── index.jsp                    # Master layout
            ├── META-INF/
            │   └── context.xml              # Tomcat context
            ├── WEB-INF/
            │   ├── web.xml                  # Deployment descriptor
            │   └── beans.xml                # CDI (unused)
            ├── auth/
            │   ├── login.jsp                # Login page
            │   └── register.jsp             # Registration page
            ├── layout/
            │   ├── header.jsp               # Header banner
            │   ├── navbar.jsp               # Top navigation
            │   ├── main.jsp                 # Content router
            │   ├── sidebar.jsp              # Right sidebar (cards, budget)
            │   └── footer.jsp               # Footer
            └── pages/
                ├── dashboard.jsp            # Dashboard
                ├── transaksi.jsp            # Transaction form
                ├── riwayat.jsp              # Transaction history
                └── about.jsp                # Developer profile
```

---

## Endpoints

| URL | Method | Deskripsi | Auth |
|---|---|---|---|
| `/login` | GET | Halaman login | ✗ |
| `/login` | POST | Proses login | ✗ |
| `/register` | GET | Halaman registrasi | ✗ |
| `/register` | POST | Proses registrasi | ✗ |
| `/logout` | GET | Logout | ✓ |
| `/dashboard` | GET | Dashboard utama | ✓ |
| `/transaksi` | GET | Form transaksi baru | ✓ |
| `/transaksi` | POST | Simpan transaksi baru | ✓ |
| `/riwayat` | GET | Riwayat transaksi | ✓ |
| `/about` | GET | Profil developer | ✓ |

---

## Environment Variables

Digunakan untuk konfigurasi koneksi database (terutama di Docker):

| Variabel | Default | Deskripsi |
|---|---|---|
| `DB_URL` | `jdbc:postgresql://localhost:5432/keuangan_pribadi` | JDBC URL |
| `DB_USER` | `postgres` | Database user |
| `DB_PASS` | `bismillah` | Database password |

---

## Tampilan

- **Skeuomorphic Design**: Bayangan realistis, gradien 3D, efek emboss/bevel, simulasi fisik
- **Palet Warna**: Emerald hijau (#059669) + Coral oranye (#F97316)
- **Dark Mode**: Toggle di pojok kanan bawah
- **Responsive**: Mobile-friendly dengan Tailwind CSS
- **Font**: Anthropic Serif (heading) + Anthropic Sans (body)

---

## Developer

**Arief Rachman Apriansyah**
- Informasi Teknik Informatika
- Fullstack Developer | DevOps & Cybersecurity Enthusiast
- GitHub: [Riansyah96](https://github.com/Riansyah96)
- Email: arkalbojong@gmail.com

---

## Lisensi

Proyek ini dikembangkan untuk keperluan akademik (mata kuliah Pemrograman Berorientasi Objek).
