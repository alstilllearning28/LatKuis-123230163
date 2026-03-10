# LatKuis-[NIM]

Aplikasi Flutter untuk Latihan Kuis Mobile IF-B.

## Cara Menjalankan

1. Clone repository ini
2. Jalankan `flutter pub get`
3. Jalankan `flutter run`

## Login

- **Username:** `163`
- **Password:** `163`

## Fitur

### 1. Halaman Login
- Form username dan password
- Validasi input (tidak boleh kosong)
- Login menggunakan 3 digit terakhir NIM (`163`)
- Navigasi otomatis ke Daftar Film setelah berhasil login
- Tombol show/hide password

### 2. Halaman Daftar Film
- ListView berisi 8 film populer
- Menampilkan: poster, judul, tahun, genre, dan rating bintang
- Klik item untuk masuk ke halaman detail
- Tombol logout untuk kembali ke halaman login

### 3. Halaman Detail Film
- Poster film sebagai header dengan efek parallax
- Informasi lengkap: judul, tahun rilis, genre (chips), sutradara, pemeran, rating
- Sinopsis terperinci
- Tombol "Buka di Wikipedia" (membuka browser eksternal)
- Tombol kembali ke daftar film

### 4. Tombol Tambahkan ke Daftar
- Terdapat di setiap item pada halaman Daftar Film
- Default: latar putih dengan garis abu-abu
- Setelah diklik: berubah menjadi biru dengan garis biru
- Klik lagi untuk toggle kembali

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  url_launcher: ^6.2.5
  cupertino_icons: ^1.0.6
```

## Struktur Project

```
lib/
├── main.dart
├── models/
│   ├── film.dart         # Model data Film
│   └── film_data.dart    # Data 8 film
└── pages/
    ├── login_page.dart        # Halaman Login
    ├── daftar_film_page.dart  # Halaman Daftar Film
    └── detail_film_page.dart  # Halaman Detail Film
```
