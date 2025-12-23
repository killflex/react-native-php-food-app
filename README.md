# LAPORAN PROYEK APLIKASI FOOD DELIVERY

## 📱 Tentang Proyek

Aplikasi Food Delivery berbasis React Native dan PHP yang memungkinkan pengguna untuk melihat menu makanan, melakukan pemesanan, dan mengelola profil mereka. Aplikasi ini dibangun dengan arsitektur client-server menggunakan React Native Expo sebagai frontend dan PHP dengan MySQL sebagai backend.

---

## 👥 Informasi Proyek

**Mata Kuliah:** Pemrograman Mobile / Pengembangan Aplikasi  
**Teknologi:** React Native, PHP, MySQL  
**Platform:** Android, iOS (via Expo Go)

---

## 🎯 Fitur Utama

1. **Autentikasi Pengguna**

   - Register akun baru
   - Login dengan email dan password
   - Token-based authentication

2. **Menu Makanan**

   - Tampilan daftar makanan dengan harga
   - Detail makanan lengkap dengan deskripsi
   - Informasi restoran

3. **Pemesanan**

   - Checkout dan konfirmasi pesanan
   - Riwayat pesanan pengguna
   - Status pesanan

4. **Manajemen Menu (Admin)**

   - Tambah menu makanan baru
   - Upload gambar makanan
   - Set harga dan deskripsi

5. **Profil Pengguna**
   - Lihat informasi akun
   - Logout

---

## 🛠️ Teknologi yang Digunakan

### Frontend (Client)

- **React Native** 0.81.5
- **Expo SDK** ~54.0.30
- **React Navigation** 7.x (Bottom Tabs & Stack Navigator)
- **AsyncStorage** - Penyimpanan lokal
- **Expo Image Picker** - Upload gambar

### Backend (Server)

- **PHP** 7.4+
- **MySQL** - Database
- **PDO** - Database connection
- **JSON API** - Data exchange format

### Tools & Environment

- **Laragon** - Local development server
- **Expo Go** - Mobile testing
- **VS Code** - Code editor

---

## 📂 Struktur Proyek

```
react-native-php-food-app/
│
├── client/                          # Frontend React Native
│   ├── src/
│   │   ├── config/
│   │   │   └── api.js              # Konfigurasi API endpoint
│   │   ├── screens/
│   │   │   ├── HomeScreen.js       # Halaman utama (daftar menu)
│   │   │   ├── LoginScreen.js      # Halaman login
│   │   │   ├── RegisterScreen.js   # Halaman registrasi
│   │   │   ├── FoodDetailScreen.js # Detail makanan
│   │   │   ├── CheckoutScreen.js   # Proses checkout
│   │   │   ├── OrdersScreen.js     # Riwayat pesanan
│   │   │   ├── ProfileScreen.js    # Profil pengguna
│   │   │   └── AddMenuScreen.js    # Tambah menu (admin)
│   │   └── utils/
│   │       └── api.js              # API helper functions
│   ├── App.js                       # Root component & navigation
│   └── package.json                 # Dependencies
│
├── server/                          # Backend PHP
│   ├── db.php                       # Database connection
│   ├── helpers.php                  # Helper functions
│   ├── register.php                 # API: Register user
│   ├── login.php                    # API: Login user
│   ├── foods.php                    # API: Get all foods
│   ├── food_detail.php              # API: Get food detail
│   ├── add_food.php                 # API: Add new food
│   ├── add_order.php                # API: Create order
│   ├── orders.php                   # API: Get user orders
│   └── images/                      # Uploaded food images
│
└── database/                        # Database Schema
    └── schema.sql                   # SQL script untuk setup database
```

---

## 🚀 Cara Instalasi dan Menjalankan Proyek

### A. Persiapan Database

1. Jalankan **Laragon** dan pastikan MySQL aktif
2. Buka **phpMyAdmin** (http://localhost/phpmyadmin)
3. Import file SQL schema yang sudah tersedia:
   - Buka tab **Import** di phpMyAdmin
   - Pilih file: `database/schema.sql`
   - Klik **Go** untuk menjalankan script

**Atau jalankan manual via command line:**

```bash
mysql -u root -p < database/schema.sql
```

**File `database/schema.sql` akan otomatis:**

- Membuat database `shopeefood_modul`
- Membuat semua tabel yang diperlukan
- Mengisi data dummy untuk testing

### B. Konfigurasi Backend (PHP)

1. Pastikan folder `server` berada di dalam `laragon/www/react-native-php-food-app/`
2. Edit file `server/db.php` sesuai konfigurasi database Anda:

```php
$host = "localhost";
$db = "shopeefood_modul";
$user = "root";
$pass = ""; // Kosongkan jika tidak ada password
```

3. Pastikan Laragon berjalan dan Apache + MySQL aktif
4. Test API di browser: http://localhost/react-native-php-food-app/server/foods.php
   - Harus menampilkan JSON array dari foods

### C. Konfigurasi Frontend (React Native)

1. Buka terminal/CMD di folder `client`
2. Install dependencies:

```bash
npm install
```

3. Edit file `client/src/config/api.js` dan sesuaikan dengan IP address komputer Anda:

```javascript
// Untuk testing di perangkat fisik, gunakan IP komputer
export const API_BASE = "http://192.168.x.x/react-native-php-food-app/server";

// Atau untuk emulator Android
export const API_BASE = "http://10.0.2.2/react-native-php-food-app/server";

// Atau untuk testing localhost
export const API_BASE = "http://localhost/react-native-php-food-app/server";
```

**Cara mendapatkan IP Address:**

- Windows: Buka CMD, ketik `ipconfig`, cari "IPv4 Address"
- Mac/Linux: Buka Terminal, ketik `ifconfig`, cari "inet"

4. Jalankan aplikasi:

```bash
npm start
```

5. Scan QR code dengan **Expo Go** app di smartphone Anda

---

## 📱 Cara Penggunaan Aplikasi

### 1. Register & Login

- Buka aplikasi, klik "Register" jika belum punya akun
- Isi nama, email, dan password
- Setelah berhasil, login dengan kredensial yang telah dibuat

### 2. Melihat Menu

- Di halaman Home, akan muncul daftar makanan
- Klik salah satu makanan untuk melihat detail

### 3. Melakukan Pemesanan

- Di halaman detail makanan, klik tombol "Order"
- Masuk ke halaman Checkout
- Konfirmasi pesanan

### 4. Melihat Riwayat Pesanan

- Klik tab "Orders" di bottom navigation
- Akan muncul daftar pesanan yang pernah dibuat

### 5. Tambah Menu (Admin)

- Klik tab "Profile", kemudian pilih "Add Menu"
- Isi nama makanan, deskripsi, dan harga
- Pilih gambar dari galeri
- Klik "Upload"

---

## 🔧 Troubleshooting

### Error: "Unable to resolve module"

**Solusi:** Install ulang dependencies

```bash
cd client
npm install
```

### Error: "Network request failed"

**Solusi:**

1. Pastikan Laragon running dan MySQL aktif
2. Cek API_BASE di `config/api.js` sudah sesuai dengan IP komputer
3. Smartphone dan komputer harus dalam jaringan WiFi yang sama
4. Test endpoint di browser: http://your-ip/react-native-php-food-app/server/foods.php

### Error: "JSON Parse error"

**Solusi:**

1. Cek console log untuk melihat response dari server
2. Pastikan database sudah dibuat dan tabel-tabel sudah ada
3. Test API endpoint langsung di browser untuk melihat response-nya
4. Pastikan file PHP tidak ada syntax error (cek Laragon error log)

### Error: "DB connection failed"

**Solusi:**

1. Pastikan MySQL service berjalan di Laragon
2. Cek kredensial database di `server/db.php`
3. Pastikan database `shopeefood_modul` sudah dibuat
   �️ Database Schema

Proyek ini menggunakan database MySQL dengan struktur sebagai berikut:

### Tabel-tabel Database

#### 1. **users** - Data pengguna aplikasi

| Column     | Type                 | Description          |
| ---------- | -------------------- | -------------------- |
| id         | INT (PK)             | ID user              |
| name       | VARCHAR(150)         | Nama lengkap user    |
| email      | VARCHAR(255)         | Email (unique)       |
| password   | VARCHAR(255)         | Password (hashed)    |
| token      | VARCHAR(255)         | Authentication token |
| role       | ENUM('user','admin') | Role pengguna        |
| created_at | TIMESTAMP            | Waktu registrasi     |

#### 2. **restaurants** - Data restoran/merchant

| Column      | Type         | Description        |
| ----------- | ------------ | ------------------ |
| id          | INT (PK)     | ID restoran        |
| name        | VARCHAR(150) | Nama restoran      |
| description | TEXT         | Deskripsi restoran |
| created_at  | TIMESTAMP    | Waktu dibuat       |

#### 3. **foods** - Data menu makanan

| Column        | Type         | Description       |
| ------------- | ------------ | ----------------- |
| id            | INT (PK)     | ID makanan        |
| restaurant_id | INT (FK)     | ID restoran       |
| name          | VARCHAR(150) | Nama makanan      |
| description   | TEXT         | Deskripsi makanan |
| price         | INT          | Harga makanan     |
| image         | VARCHAR(255) | Path gambar       |
| created_at    | TIMESTAMP    | Waktu dibuat      |

#### 4. **orders** - Data pesanan

| Column     | Type        | Description                                |
| ---------- | ----------- | ------------------------------------------ |
| id         | INT (PK)    | ID order                                   |
| user_id    | INT (FK)    | ID user pemesan                            |
| total      | INT         | Total harga                                |
| status     | VARCHAR(50) | Status order (pending/completed/cancelled) |
| created_at | TIMESTAMP   | Waktu order                                |

#### 5. **order_items** - Detail item pesanan

| Column   | Type     | Description    |
| -------- | -------- | -------------- |
| id       | INT (PK) | ID order item  |
| order_id | INT (FK) | ID order       |
| food_id  | INT (FK) | ID makanan     |
| qty      | INT      | Jumlah item    |
| price    | INT      | Harga per item |

### Relasi Antar Tabel

```
users (1) ─────→ (N) orders
restaurants (1) ─────→ (N) foods
orders (1) ─────→ (N) order_items
foods (1) ─────→ (N) order_items
```

**Keterangan:**

- **ON DELETE CASCADE**: Data child otomatis terhapus jika parent dihapus
- **ON DELETE SET NULL**: Foreign key di-set NULL jika parent dihapus

> **File Schema:** Lihat detail lengkap di `database/schema.sql`

---

## �

---

## 📊 API Endpoints

| Method | Endpoint                   | Deskripsi            | Auth Required      |
| ------ | -------------------------- | -------------------- | ------------------ |
| POST   | `/register.php`            | Registrasi user baru | No                 |
| POST   | `/login.php`               | Login user           | No                 |
| GET    | `/foods.php`               | Get semua makanan    | No                 |
| GET    | `/food_detail.php?id={id}` | Get detail makanan   | No                 |
| POST   | `/add_food.php`            | Tambah makanan baru  | Yes (Bearer Token) |
| POST   | `/add_order.php`           | Buat pesanan baru    | Yes (Bearer Token) |
| GET    | `/orders.php`              | Get pesanan user     | Yes (Bearer Token) |

---

## 📝 Catatan Pengembangan

### Fitur yang Dapat Dikembangkan

- [ ] Implementasi payment gateway
- [ ] Notifikasi real-time untuk status pesanan
- [ ] Rating dan review makanan
- [ ] Filter dan pencarian makanan
- [ ] Keranjang belanja (cart)
- [ ] History pesanan yang lebih detail
- [ ] Admin dashboard untuk kelola pesanan

### Pembelajaran yang Didapat

1. Integrasi React Native dengan PHP REST API
2. Implementasi autentikasi dengan token
3. Navigation flow dengan React Navigation
4. Upload file/gambar dari mobile app
5. State management dengan React Hooks
6. Asynchronous operations dengan async/await
7. Database design dan relasi antar tabel

---

## 📚 Referensi

- [React Native Documentation](https://reactnative.dev/)
- [Expo Documentation](https://docs.expo.dev/)
- [React Navigation](https://reactnavigation.org/)
- [PHP Documentation](https://www.php.net/)
- [MySQL Documentation](https://dev.mysql.com/doc/)

---

## 👨‍💻 Kontributor

Proyek ini dibuat untuk keperluan pembelajaran mata kuliah Pemrograman Mobile.

---

## 📄 Lisensi

Project ini dibuat untuk keperluan edukasi dan pembelajaran.

---

**Catatan Penting:**  
Aplikasi ini masih dalam tahap pengembangan dan perlu perbaikan lebih lanjut untuk production-ready. Pastikan untuk selalu menggunakan environment yang aman dan jangan expose sensitive data di production.
