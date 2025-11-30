# 🚀 Quick Start Guide - Trash Wallet

## Cara Cepat Menjalankan Aplikasi

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Jalankan Aplikasi

**Untuk Web (Chrome):**
```bash
flutter run -d chrome
```

**Untuk Windows Desktop:**
```bash
flutter run -d windows
```

**Untuk Android Emulator:**
```bash
flutter run
```

### 3. Testing Aplikasi

#### A. Register User Baru
1. Klik "Daftar Sekarang"
2. Isi form:
   - Nama: `John Doe`
   - Email: `john@example.com`
   - Password: `123456`
   - Tipe User: Pilih **Komunitas** (untuk akses penuh)
3. Klik "Daftar"

#### B. Aktivasi Wallet
1. Login dengan akun yang baru dibuat
2. Di tab "Wallet", klik "Aktivasi Wallet"
3. Saldo awal: Rp 20.000

#### C. Jual Sampah
1. Masuk ke tab "Jual"
2. Klik "Tambah Item"
3. Isi data sampah:
   - Nama: `Botol Plastik`
   - Jenis: `Anorganik`
   - Berat: `2` kg
   - Harga/kg: `5000`
   - Deskripsi: `Botol plastik bekas minuman`
4. Klik "Tambah"
5. Klik "Generate QR Code"
6. QR Code akan muncul dengan ID transaksi

#### D. Beli Sampah (Khusus Komunitas)
1. Buat user kedua dengan tipe **Komunitas**
2. Aktivasi wallet user kedua
3. Di tab "Jual", klik icon QR Scanner (pojok kanan atas)
4. Masukkan ID Transaksi dari user pertama
5. Klik "Bayar"
6. Konfirmasi pembayaran
7. Transaksi selesai!

#### E. Jadwalkan Pickup
1. Masuk ke tab "Pickup"
2. Klik "Jadwalkan Pickup"
3. Isi form penjadwalan
4. Klik "Jadwalkan"

#### F. Lihat Leaderboard
1. Masuk ke tab "Leaderboard"
2. Lihat peringkat Eco Hero
3. User dengan transaksi terbanyak akan di top

## 📱 Fitur yang Tersedia

✅ Login & Register dengan 2 tipe user
✅ Aktivasi Wallet (Rp 20.000)
✅ Jual Sampah dengan QR Code
✅ Scan QR untuk Pembayaran
✅ Trash Pickup Scheduling
✅ Trash Map (lokasi bank sampah)
✅ Leaderboard Eco Hero
✅ Riwayat Transaksi
✅ Sistem Poin (1 kg = 10 poin)

## 🎯 Demo Credentials

### User 1 (Penjual)
- Email: `seller@trash.com`
- Password: `123456`
- Tipe: User Biasa

### User 2 (Pembeli/Komunitas)
- Email: `buyer@trash.com`
- Password: `123456`
- Tipe: Komunitas

## 🔧 Troubleshooting

### Aplikasi tidak muncul di browser
- Tunggu hingga muncul pesan "Debug service listening"
- Buka: http://localhost:[PORT]
- PORT akan muncul di terminal

### Error saat flutter run
```bash
flutter clean
flutter pub get
flutter run -d chrome
```

### Hot Reload
Tekan `r` di terminal untuk hot reload
Tekan `R` untuk hot restart
Tekan `q` untuk quit

## 📝 Catatan

- Data disimpan di SharedPreferences (local storage)
- Data akan hilang jika aplikasi di-uninstall
- Untuk production, gunakan backend API dan database

---

**Selamat Mencoba! 🌱♻️**

