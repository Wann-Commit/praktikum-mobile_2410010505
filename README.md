# Praktikum Mobile: Aplikasi Akademik

Aplikasi akademik sederhana untuk mengelola data mahasiswa, mata kuliah, dan jadwal kuliah. Proyek ini terdiri dari dua bagian:

- **Web API** dibuat dengan Laravel (`mahasiswa-api`), menyediakan data melalui REST API.
- **Aplikasi mobile** dibuat dengan Flutter (`praktikumakademik`), mengonsumsi API tersebut dan dijalankan di emulator Android.

Proyek ini dibuat sebagai bagian dari Praktikum Mobile Semester 7/8.

## Fitur

- Menampilkan, menambah, mengubah, dan menghapus data mahasiswa
- Menampilkan, menambah, mengubah, dan menghapus data mata kuliah
- Menampilkan, menambah, mengubah, dan menghapus data jadwal kuliah
- Mencetak daftar mata kuliah ke PDF
- Navigasi melalui drawer menu

## Teknologi

| Bagian | Teknologi |
|---|---|
| Backend | Laravel, MySQL (Laragon) |
| Frontend | Flutter, Dart, GetX, package `http` |
| Pengujian API | Postman |
| Editor | VS Code, Android Studio (emulator) |

## Struktur Proyek

```
mahasiswa-api/            # Laravel Web API
├── app/
│   ├── Http/Controllers/
│   │   ├── MahasiswaController.php
│   │   ├── MataKuliahController.php
│   │   └── JadwalController.php
│   └── Models/
│       ├── Mahasiswa.php
│       ├── MataKuliah.php
│       └── Jadwal.php
├── database/migrations/
└── routes/api.php

praktikumakademik/        # Flutter app
└── lib/
    ├── controllers/      # Koneksi ke API (GetX dan http)
    ├── models/           # Mahasiswa, MataKuliah, Jadwal
    ├── views/            # Halaman aplikasi
    └── main.dart
```

## Persyaratan

- PHP dan Composer
- Laragon (MySQL dan virtual host)
- Flutter SDK dan Dart
- Android Studio dengan emulator Android
- Postman (untuk menguji API)

## Instalasi

### 1. Web API (Laravel)

```bash
cd mahasiswa-api
composer install
cp .env.example .env
php artisan key:generate
```

Atur koneksi database di `.env`:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=mahasiswa
DB_USERNAME=root
DB_PASSWORD=
```

Buat database `mahasiswa` di phpMyAdmin (Laragon), lalu jalankan migrasi:

```bash
php artisan migrate
```

Jalankan server agar bisa diakses dari emulator (alamat `10.0.2.2:8000`):

```bash
php artisan serve
```

Cek daftar rute:

```bash
php artisan route:list
```

### 2. Aplikasi Flutter

```bash
cd praktikumakademik
flutter pub get
flutter run
```

Pastikan nama package di setiap `import` (misalnya `package:praktikumakademik/...`) sama dengan `name:` di `pubspec.yaml`.

## Konfigurasi Alamat API

Alamat di `lib/controllers/` bergantung pada cara aplikasi dijalankan:

| Cara menjalankan | Alamat |
|---|---|
| Emulator Android | `http://10.0.2.2:8000/api/...` |
| Flutter run di komputer | `http://127.0.0.1:8000/api/...` |
| Virtual host Laragon | `http://mahasiswa-api.test/api/...` |

Gunakan `10.0.2.2` untuk emulator. Alamat `127.0.0.1` tidak bisa diakses dari emulator, karena merujuk ke emulator itu sendiri.

## Endpoint API

Semua endpoint memakai awalan `/api`.

| Method | Endpoint | Keterangan |
|---|---|---|
| GET | `/api/mahasiswa` | Semua data mahasiswa |
| POST | `/api/mahasiswa` | Tambah mahasiswa |
| GET | `/api/mahasiswa/{id}` | Satu data mahasiswa |
| PUT | `/api/mahasiswa/{id}` | Ubah mahasiswa |
| DELETE | `/api/mahasiswa/{id}` | Hapus mahasiswa (204) |
| GET | `/api/mata-kuliah` | Semua mata kuliah |
| POST | `/api/mata-kuliah` | Tambah mata kuliah |
| PUT | `/api/mata-kuliah/{id}` | Ubah mata kuliah |
| DELETE | `/api/mata-kuliah/{id}` | Hapus mata kuliah |
| GET | `/api/jadwal` | Semua jadwal |
| POST | `/api/jadwal` | Tambah jadwal |
| GET | `/api/jadwal/{id}` | Satu jadwal |
| PUT | `/api/jadwal/{id}` | Ubah jadwal |
| DELETE | `/api/jadwal/{id}` | Hapus jadwal |

Contoh body JSON untuk `POST /api/jadwal`:

```json
{
    "nama_matakuliah": "Pemrograman Mobile",
    "tanggal": "2026-01-20",
    "jam": "08:00-10:30",
    "ruangan": "Lab 2"
}
```

## Pengujian

1. Jalankan `php artisan serve`.
2. Tambahkan beberapa data melalui Postman, lalu uji setiap endpoint (GET, POST, PUT, DELETE).
3. Jalankan aplikasi Flutter di emulator dan uji fitur tambah, ubah, dan hapus.

## Catatan

- Logo di drawer menggunakan variabel `kLogoUrl` di `lib/views/homescreen.dart`. Isi URL gambar (format PNG atau JPG) di sana. Jika kosong, aplikasi menampilkan huruf "A" sebagai gantinya.
- Setelah mengubah `main.dart` atau daftar modul, jalankan ulang aplikasi (bukan hot reload).

## Penulis

- Nama: [Nama Anda]
- NPM: [NPM Anda]
- Kelompok: [Nama kelompok]

## Lisensi

Proyek ini dibuat untuk keperluan praktikum. Silakan sesuaikan sesuai kebutuhan.
