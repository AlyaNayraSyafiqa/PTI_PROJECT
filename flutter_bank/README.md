# Trash Wallet - Bank Sampah Digital

Aplikasi mobile bank sampah berbasis Flutter yang memungkinkan pengguna untuk menjual sampah, mendapatkan poin, dan berkontribusi untuk lingkungan.

## 🌟 Fitur Utama

### 1. **Trash Wallet**

- Aktivasi wallet dengan deposit awal Rp 20.000
- Menampilkan saldo dan poin yang diperoleh
- Riwayat transaksi lengkap
- Statistik total sampah dan poin

### 2. **Trash Pickup**

- Penjadwalan penjemputan sampah dari rumah
- Pilih tanggal, waktu, dan jenis sampah
- Tracking status penjemputan
- Catatan khusus untuk petugas

### 3. **Trash Map**

- Peta lokasi bank sampah terdekat
- Informasi lengkap (alamat, jam operasional, kontak)
- Jenis sampah yang diterima
- Navigasi ke lokasi (coming soon)

### 4. **Jual Sampah dengan QR Code**

- Input detail sampah (nama, jenis, berat, harga/kg)
- Generate QR Code untuk transaksi
- Scan QR untuk pembayaran (khusus komunitas)
- Sistem poin: 1 kg = 10 poin

### 5. **Leaderboard Eco Hero**

- Peringkat pengguna berdasarkan kontribusi
- Kompetisi peduli lingkungan
- Badge untuk top 3 kontributor
- Statistik lengkap per pengguna

### 6. **Sistem Notifikasi**

- Notifikasi reward bulanan
- Pengingat jadwal pickup
- Update transaksi

## 👥 Tipe Pengguna

### User Biasa

- Hanya bisa **menjual** sampah
- Generate QR code untuk transaksi
- Mendapatkan poin dan saldo

### Komunitas

- Bisa **menjual** dan **membeli** sampah
- Scan QR code untuk membayar
- Akses fitur lengkap

## 🚀 Cara Menjalankan Aplikasi

### Prasyarat

1. **Flutter SDK** (versi 3.0 atau lebih baru)

   - Download dari: https://flutter.dev/docs/get-started/install
   - Pastikan Flutter sudah ditambahkan ke PATH

2. **Android Studio** atau **VS Code**

   - Android Studio: https://developer.android.com/studio
   - VS Code: https://code.visualstudio.com/

3. **Emulator Android** atau **Device Fisik**
   - Setup emulator di Android Studio, atau
   - Aktifkan USB Debugging di device Android

### Langkah Instalasi

1. **Clone atau Download Project**

   ```bash
   cd d:\flutter_bank
   ```

2. **Install Dependencies**

   ```bash
   flutter pub get
   ```

3. **Cek Device yang Tersedia**

   ```bash
   flutter devices
   ```

4. **Jalankan Aplikasi**

   Untuk Android Emulator:

   ```bash
   flutter run
   ```

   Untuk device tertentu:

   ```bash
   flutter run -d <device_id>
   ```

   Untuk Chrome (web):

   ```bash
   flutter run -d chrome
   ```

### Build APK (Opsional)

Untuk membuat file APK yang bisa diinstall:

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

File APK akan tersimpan di: `build/app/outputs/flutter-apk/`

## 📱 Cara Menggunakan Aplikasi

### 1. Register & Login

- Buka aplikasi
- Pilih "Daftar Sekarang"
- Isi data: Nama, Email, Password
- Pilih tipe user: **User Biasa** atau **Komunitas**
- Login dengan kredensial yang sudah dibuat

### 2. Aktivasi Wallet

- Masuk ke tab "Wallet"
- Klik "Aktivasi Wallet"
- Deposit awal: Rp 20.000
- Wallet siap digunakan

### 3. Jual Sampah (Semua User)

- Masuk ke tab "Jual"
- Klik "Tambah Item"
- Isi detail sampah:
  - Nama sampah
  - Jenis (Organik/Anorganik)
  - Berat (kg)
  - Harga per kg
  - Deskripsi
- Klik "Generate QR Code"
- Tunjukkan QR ke pembeli (komunitas)

### 4. Beli Sampah (Khusus Komunitas)

- Di tab "Jual", klik icon QR Scanner
- Masukkan ID Transaksi atau scan QR
- Konfirmasi pembayaran
- Saldo akan otomatis terpotong

### 5. Jadwalkan Pickup

- Masuk ke tab "Pickup"
- Klik "Jadwalkan Pickup"
- Isi form:
  - Alamat lengkap
  - Tanggal penjemputan
  - Waktu (pilih slot)
  - Jenis sampah
  - Catatan (opsional)
- Klik "Jadwalkan"

### 6. Lihat Leaderboard

- Masuk ke tab "Leaderboard"
- Lihat peringkat Eco Hero
- Posisi Anda ditandai dengan badge "Anda"
- Top 3 mendapat badge khusus (Gold, Silver, Bronze)

## 🛠️ Teknologi yang Digunakan

- **Flutter** - Framework UI
- **Provider** - State Management
- **SharedPreferences** - Local Storage
- **QR Flutter** - Generate QR Code
- **Intl** - Format tanggal dan mata uang
- **Google Maps Flutter** - Peta (coming soon)

## 📂 Struktur Project

```
lib/
├── models/              # Data models
│   ├── user_model.dart
│   ├── trash_item_model.dart
│   ├── transaction_model.dart
│   ├── pickup_model.dart
│   └── bank_location_model.dart
├── providers/           # State management
│   ├── auth_provider.dart
│   ├── transaction_provider.dart
│   └── pickup_provider.dart
├── screens/            # UI Screens
│   ├── auth/
│   ├── home/
│   ├── wallet/
│   ├── sell/
│   ├── pickup/
│   ├── map/
│   └── leaderboard/
└── main.dart           # Entry point
```

## 🎯 Fitur Mendatang

- [ ] Integrasi Google Maps real-time
- [ ] QR Scanner dengan kamera
- [ ] Notifikasi push
- [ ] Integrasi payment gateway
- [ ] Export laporan PDF
- [ ] Gamifikasi dengan badge
- [ ] Chat dengan petugas
- [ ] Multi-bahasa

## 📝 Catatan Penting

1. **Data Lokal**: Aplikasi menggunakan SharedPreferences untuk menyimpan data. Data akan hilang jika aplikasi di-uninstall.
2. **Demo Mode**: Beberapa fitur masih dalam mode demo (Maps, QR Scanner dengan kamera).
3. **Testing**: Gunakan emulator atau device fisik untuk testing lengkap.

## 🐛 Troubleshooting

### Error: "Flutter SDK not found"

```bash
flutter doctor
```

Pastikan Flutter SDK terinstall dengan benar.

### Error: "No devices found"

- Pastikan emulator sudah running, atau
- Device fisik sudah terhubung dengan USB Debugging aktif

### Error saat `flutter pub get`

```bash
flutter clean
flutter pub get
```

## 👨‍💻 Developer

Dibuat dengan ❤️ menggunakan Flutter

---

**Trash Wallet** - Peduli Lingkungan, Raih Keuntungan! 🌱♻️
