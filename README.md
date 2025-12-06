# 🛒 REVALINA MART - Mobile Product Management System

> **Aplikasi Mobile Manajemen Produk Modern dengan Flutter & CodeIgniter 4**
> 
> Sebuah sistem manajemen inventori produk yang dirancang untuk supermarket dengan UI yang indah, kategori produk pintar, dan integrasi API yang robust.

--- 
## **Nama : Revalina Fidiya Anugrah**
## **NIM : H1D023011**
## **Shift Awal (KRS) : D**
## **Shift Akhir : B**
--- 
## VIDEO DEMO


https://github.com/user-attachments/assets/1175afaf-0bc1-4713-af5a-ed64cc65e21a



## 📋 Daftar Isi

- [🌟 Fitur Utama](#-fitur-utama)
- [🏗️ Tech Stack](#️-tech-stack)
- [🚀 Setup & Installation](#-setup--installation)
- [📡 API Endpoints](#-api-endpoints)
- [💻 Penjelasan Kode](#-penjelasan-kode)
- [🎨 UI/UX Features](#-uiux-features)
- [📱 Struktur Folder](#-struktur-folder)
- [👥 Developer](#-developer)

---

## 🌟 Fitur Utama

✅ **CRUD Produk** - Create, Read, Update, Delete  
✅ **Kategori Otomatis** - Deteksi jenis produk dari nama  
✅ **Tracking Stok** - Monitor jumlah & tanggal masuk/expired  
✅ **Autentikasi** - Login & Registrasi user  
✅ **UI Modern** - Material Design 3 dengan tema hijau

### 🎯 9 Kategori Produk

| Kategori             | Keywords                            |
| -------------------- | ----------------------------------- |
| 🐟 Seafood           | ikan, udang, cumi, kerang, salmon   |
| 🥬 Produk Segar      | sayur, buah, tomat, wortel, bawang  |
| 🥤 Minuman           | minuman, kopi, teh, susu, jus, soda |
| 🍔 Makanan & Minuman | kacang, mie, roti, beras, gula      |
| 🥩 Daging & Telur    | daging, ayam, sapi, babi, telur     |
| 👕 Pakaian & Tekstil | baju, celana, kaos, hanger, kain    |
| 🪑 Furniture         | kasur, kursi, meja, sofa, lemari    |
| 🏠 Rumah Tangga      | sabun, tissue, deterjen, pembersih  |
| 📦 Produk Lainnya    | default category                    |

---

## 🏗️ Tech Stack

| Layer      | Teknologi         | Versi  |
| ---------- | ----------------- | ------ |
| Frontend   | Flutter           | 3.x+   |
| Language   | Dart              | 3.9.2+ |
| State Mgmt | BLoC Pattern      | -      |
| HTTP       | http              | 1.2.1  |
| Storage    | SharedPreferences | 2.0.11 |
| Formatting | intl              | 0.18.0 |
| Backend    | CodeIgniter       | 4.x    |
| Database   | MySQL             | 5.7+   |

---

## 🚀 Panduan Setup

### Prasyarat

- ✅ Flutter SDK 3.x+
- ✅ Dart 3.9.2+
- ✅ CodeIgniter 4.x Backend
- ✅ MySQL/MariaDB Database
- ✅ Postman (untuk testing API)

### 1️⃣ Setup Backend (CodeIgniter 4)

#### Create Database

```sql
CREATE DATABASE revalina_mart;
USE revalina_mart;

-- Users Table
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(100) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products Table
CREATE TABLE produk (
  id INT PRIMARY KEY AUTO_INCREMENT,
  kode_produk VARCHAR(50) UNIQUE NOT NULL,
  nama_produk VARCHAR(255) NOT NULL,
  harga INT NOT NULL,
  jumlah INT,
  kategori VARCHAR(100),
  tanggal_masuk DATE,
  tanggal_kedaluwarsa DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

#### Create CodeIgniter Controller

```php
// app/Controllers/ProdukController.php
<?php namespace App\Controllers;

class ProdukController extends BaseController {

  // GET all products
  public function index() {
    $model = new \App\Models\ProdukModel();
    $data = $model->findAll();
    return $this->response->setJSON(['status' => 'success', 'data' => $data]);
  }

  // POST - Create product
  public function create() {
    $json = $this->request->getJSON();
    // Process and save to database
    return $this->response->setJSON(['status' => 'success']);
  }

  // PUT - Update product
  public function update($id) {
    $json = $this->request->getJSON();
    // Update in database
    return $this->response->setJSON(['status' => 'success']);
  }

  // DELETE - Delete product
  public function delete($id) {
    // Delete from database
    return $this->response->setJSON(['status' => 'success']);
  }
}
?>
```

### 2️⃣ Setup Frontend (Flutter)

```bash
# Clone atau extract project
cd responsi2

# Install dependencies
flutter pub get

# Generate locale data
flutter pub get

# Run aplikasi di web
flutter run -d edge --web-browser-flag "--disable-web-security"

# Build untuk production
flutter build web --release
```

### 3️⃣ Konfigurasi API URL

Edit `lib/helpers/api_url.dart`:

```dart
class ApiUrl {
  static const String baseUrl = 'http://localhost:8080';
  // Ubah sesuai dengan IP/domain backend Anda

  static const String registrasi = baseUrl + '/registrasi';
  static const String login = baseUrl + '/login';
  static const String listProduk = baseUrl + '/produk';
  static const String createProduk = baseUrl + '/produk';

  static String updateProduk(int id) => baseUrl + '/produk/$id';
  static String deleteProduk(int id) => baseUrl + '/produk/$id';
}
```

---

## 📡 API Endpoints

### Authentication API

#### 📝 Registrasi User

```http
POST /registrasi HTTP/1.1
Host: localhost:8080
Content-Type: application/json

{
  "username": "revalina",
  "email": "admin@revalina.com",
  "password": "password123"
}
```

**Response:**

```json
{
  "status": "success",
  "message": "Registrasi berhasil"
}
```

#### 🔑 Login

```http
POST /login HTTP/1.1
Host: localhost:8080
Content-Type: application/json

{
  "username": "revalina",
  "password": "password123"
}
```

**Response:**

```json
{
  "status": "success",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "username": "revalina",
    "email": "admin@revalina.com"
  }
}
```

---

### Product API

#### 📦 Get All Products (GET)

```http
GET /produk HTTP/1.1
Host: localhost:8080
Authorization: Bearer eyJhbGciOiJIUzI1NiIs...
```

**Response:**

```json
{
  "status": "success",
  "data": [
    {
      "id": "1",
      "kode_produk": "PRD001",
      "nama_produk": "Cumi Segar",
      "harga": 65000,
      "jumlah": 10,
      "kategori": "Seafood",
      "tanggal_masuk": "2025-12-01",
      "tanggal_kedaluwarsa": "2025-12-08"
    }
  ]
}
```

#### ➕ Create Product (POST)

```http
POST /produk HTTP/1.1
Host: localhost:8080
Content-Type: application/json
Authorization: Bearer eyJhbGciOiJIUzI1NiIs...

{
  "kode_produk": "PRD002",
  "nama_produk": "Kacang Goreng",
  "harga": 15000,
  "jumlah": 50,
  "kategori": "Makanan & Minuman",
  "tanggal_masuk": "2025-12-06",
  "tanggal_kedaluwarsa": "2025-12-31"
}
```

**Response:**

```json
{
  "status": "success",
  "message": "Produk berhasil ditambahkan",
  "data": {
    "id": "2",
    "kode_produk": "PRD002",
    "nama_produk": "Kacang Goreng",
    "harga": 15000,
    "jumlah": 50,
    "kategori": "Makanan & Minuman"
  }
}
```

#### ✏️ Update Product (PUT)

```http
PUT /produk/1 HTTP/1.1
Host: localhost:8080
Content-Type: application/json
Authorization: Bearer eyJhbGciOiJIUzI1NiIs...

{
  "kode_produk": "PRD001",
  "nama_produk": "Cumi Segar Premium",
  "harga": 75000,
  "jumlah": 8,
  "kategori": "Seafood",
  "tanggal_masuk": "2025-12-01",
  "tanggal_kedaluwarsa": "2025-12-10"
}
```

#### 🗑️ Delete Product (DELETE)

```http
DELETE /produk/1 HTTP/1.1
Host: localhost:8080
Authorization: Bearer eyJhbGciOiJIUzI1NiIs...
```

---

## 💻 Penjelasan Kode

### 🔵 `lib/main.dart`

Setup app theme & routing otomatis berdasarkan login status.

### 🔵 `lib/bloc/produk_bloc.dart`

Handles CRUD: getProduks() (GET), addProduk() (POST), updateProduk() (PUT), deleteProduk() (DELETE).

### 🔵 `lib/helpers/api.dart`

HTTP wrapper dengan token JWT di headers. Methods: get(), postJson(), put(), delete().

### 🔵 `lib/helpers/product_category.dart`

Auto category detection via keyword matching. Provides getCategoryName(), getCategoryIcon(), getCategoryColor().

### 🔵 `lib/model/produk.dart`

Data model dengan fields: id, kodeProduk, namaProduk, hargaProduk (int), jumlah (int), kategori, tanggalMasuk, tanggalKedaluwarsa.

### 🔵 `lib/ui/produk_page.dart`

Product list dengan dynamic category cards. DisplayCategory icons & colors from ProductCategory helper.

### 🔵 `lib/ui/produk_form.dart`

Add/edit form dengan category dropdown. Validates kategori & supports async date initialization.

---

## 🎨 UI/UX Features

**Color Palette (Green Theme):**  
#1B5E20 (Dark), #2E7D32 (Primary), #558B2F (Light), #C8E6C9 (Very Light), #F1F8F6 (White)

**Features:**

- Category-aware cards dengan icon & warna dinamis
- Gradient headers untuk visual appeal
- Premium price card dengan gradient
- Responsive layout untuk web & mobile
- Smooth animations antar halaman

---

## 📱 Struktur Folder

```
responsi2/
├── lib/
│   ├── main.dart                          # App entry point
│   │
│   ├── bloc/                              # Business Logic Layer
│   │   ├── login_bloc.dart                # Login logic
│   │   ├── logout_bloc.dart               # Logout logic
│   │   ├── produk_bloc.dart               # Product CRUD logic
│   │   └── registrasi_bloc.dart           # Registration logic
│   │
│   ├── helpers/                           # Helper utilities
│   │   ├── api.dart                       # HTTP client wrapper
│   │   ├── api_url.dart                   # API endpoint constants
│   │   ├── app_exception.dart             # Exception handling
│   │   ├── product_category.dart          # Category detection & styling
│   │   └── user_info.dart                 # Token management
│   │
│   ├── model/                             # Data models
│   │   ├── login.dart                     # Login model
│   │   ├── produk.dart                    # Product model
│   │   └── registrasi.dart                # Registration model
│   │
│   ├── ui/                                # User Interface
│   │   ├── login_page.dart                # Login screen
│   │   ├── produk_page.dart               # Product list screen
│   │   ├── produk_detail.dart             # Product detail screen
│   │   ├── produk_form.dart               # Add/Edit form
│   │   └── registrasi_page.dart           # Registration screen
│   │
│   └── widget/                            # Reusable widgets
│       ├── success_dialog.dart            # Success dialog
│       └── warning_dialog.dart            # Warning/error dialog
│
├── android/                               # Android native files
├── ios/                                   # iOS native files
├── web/                                   # Web platform files
├── pubspec.yaml                           # Dependencies
├── pubspec.lock                           # Locked versions
└── README.md                              # This file
```

---

## 👥 Developer & Credits

**Project:** Revalina Mart Mobile Application  
**Developer:** REVALINA  
**Framework:** Flutter + Dart  
**Backend:** CodeIgniter 4  
**Database:** MySQL  
**Semester:** 5 - Praktikum Pemrograman Mobile

---

## 📦 Dependencies

```yaml
dependencies:
  http: ^1.2.1
  shared_preferences: ^2.0.11
  intl: ^0.18.0
  cupertino_icons: ^1.0.8
```

---

**Selamat Menggunakan REVALINA MART! 🚀**
