# Presensi Apps

**Presensi Apps** adalah aplikasi seluler absensi digital yang dirancang untuk menyederhanakan proses kehadiran kerja harian. Aplikasi ini menggabungkan autentikasi pengguna, check-in dan check-out berbasis lokasi, peta interaktif, serta informasi profil dalam satu platform terpadu.

Presensi Apps hadir untuk menggantikan proses absensi manual dengan sistem yang lebih cepat, akurat, dan mudah digunakan langsung dari perangkat mobile.

---

## 🖼️ Tampilan Aplikasi



---

## ✨ Fitur Utama

### 🔐 Autentikasi Pengguna
- Login dengan email dan kata sandi
- Registrasi akun baru
- Validasi form sederhana
- Session token untuk akses API
- Logout dari halaman Home

---

### 📍 Check In & Check Out Berbasis Lokasi
- Tombol Check In dan Check Out di halaman Home
- Peta Google Maps dengan marker lokasi
- Izin lokasi otomatis saat halaman dibuka
- Tombol **Lokasi Saya** untuk memperbarui posisi
- Reverse geocoding untuk detail alamat
- Kirim data absensi ke API (koordinat + alamat)

---

### ℹ️ Halaman About
- Informasi nama aplikasi dan versi
- Data profil pengguna dari API
- Deskripsi aplikasi
- Informasi pengembang

---

### 🎨 UI & Pengalaman Pengguna
- Tampilan login dan register yang bersih
- SnackBar berwarna (sukses, error, peringatan, info)
- Komponen UI reusable di folder `widgets`
- Tema warna terpusat di `style`

---

## 💻 Teknologi yang Digunakan

| Kategori | Teknologi | Keterangan |
|----------|------------|------------|
| Framework | Flutter | UI & Cross-platform |
| HTTP Client | http | Komunikasi REST API |
| Maps | google_maps_flutter | Peta interaktif |
| Lokasi | geolocator | GPS & izin lokasi |
| Geocoding | geocoding | Koordinat ke alamat |
| App Info | package_info_plus | Versi aplikasi di About |

---

## 📂 Struktur Project

```
lib/
├── api/
│   └── api.dart                 # Base URL API
├── model/
│   ├── check_in_model.dart      # Model response check-in
│   ├── chek_out_model.dart      # Model response check-out
│   ├── login_model.dart         # Model response login
│   ├── register_model.dart      # Model response register
│   └── profile_model.dart       # Model response profil
├── screens/
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── home_screen.dart
│   ├── check_in_screen.dart
│   ├── check_out_screen.dart
│   └── about_screen.dart
├── service/
│   ├── auth_service.dart        # Login, register, profil, absensi
│   └── geo_service.dart         # Izin lokasi & alamat
├── style/
│   ├── app_colors.dart
│   └── app_theme.dart
├── widgets/
│   ├── app_snackbar.dart
│   ├── app_text_field.dart
│   ├── password_field.dart
│   ├── loading_button.dart
│   ├── location_map_view.dart
│   ├── address_detail_panel.dart
│   └── ...
└── main.dart
```

---

## 🔌 Layanan & API

### AuthService
- `register()` — pendaftaran akun baru
- `login()` — masuk dan mendapatkan token
- `getProfile()` — mengambil data profil pengguna
- `checkin()` — kirim data check-in
- `checkout()` — kirim data check-out

### GeoService
- `ensureLocationPermission()` — cek & minta izin lokasi
- `getCurrentPosition()` — ambil koordinat GPS
- `getAddressFromCoordinates()` — ubah koordinat ke alamat
- `getCurrentLocationDetail()` — lokasi + alamat sekaligus

**Base URL API:** `https://absensib1.mobileprojp.com`

| Endpoint | Method | Fungsi |
|----------|--------|--------|
| `/api/register` | POST | Registrasi |
| `/api/login` | POST | Login |
| `/api/profile` | GET | Profil pengguna |
| `/api/absen/check-in` | POST | Check-in |
| `/api/absen/check-out` | POST | Check-out |

---

## 🔄 Alur Kerja Aplikasi

1. User membuka aplikasi dan masuk ke halaman Login
2. User login atau daftar akun baru
3. Setelah login, user diarahkan ke Home
4. User memilih **Check In** atau **Check Out**
5. Aplikasi meminta izin lokasi dan menampilkan peta
6. Lokasi dan alamat diambil otomatis
7. User menekan tombol Check In / Check Out
8. Data dikirim ke API dan muncul notifikasi hasil
9. User dapat melihat profil di halaman About

---

Project ini dibuat untuk keperluan pembelajaran dan pengembangan aplikasi mobile layout / presensi digital.
