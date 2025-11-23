# 🛍️ MyShop Mini - Aplikasi Flutter E-Commerce

> Aplikasi Flutter sederhana yang menampilkan kategori produk, daftar produk dalam grid, dan detail produk.

## 📋 Daftar Isi

- [Quick Overview](#-quick-overview)
- [Fitur Aplikasi](#-fitur-aplikasi)
- [Struktur Project](#-struktur-project)
- [Menjalankan Aplikasi](#-menjalankan-aplikasi)
- [Alur Navigasi](#-alur-navigasi)
- [Widget Yang Digunakan](#-widget-yang-digunakan)
- [File Dokumentasi](#-file-dokumentasi)

---

## 🎯 Quick Overview

**MyShop Mini** adalah aplikasi e-commerce mini yang memungkinkan pengguna untuk:

1. ✅ Melihat **3 kategori produk** (Elektronik, Fashion, Buku)
2. ✅ Melihat **daftar produk** dalam setiap kategori dalam bentuk **Grid 2 kolom**
3. ✅ Melihat **detail produk** dengan icon, nama, dan harga

**Status**: ✅ Ready to Run (Tidak ada error)

---

## 🎨 Fitur Aplikasi

### Halaman 1: HomeScreen 🏠

- Menampilkan judul aplikasi "MyShop Mini"
- Menampilkan 3 kategori dalam bentuk Row dengan Card bergradient
- Setiap card menampilkan icon dan nama kategori
- Tap kategori → navigasi ke ProductListScreen

### Halaman 2: ProductListScreen 📱

- Menampilkan nama kategori yang dipilih di AppBar
- Menampilkan produk dalam Grid 2 kolom
- Setiap item menampilkan icon, nama, dan harga singkat
- Tap produk → navigasi ke ProductDetailScreen

### Halaman 3: ProductDetailScreen 🔍

- Menampilkan icon produk besar (centered)
- Menampilkan nama produk
- Menampilkan harga lengkap dalam format Rupiah
- Tombol "Kembali" untuk navigasi balik

---

## 📁 Struktur Project

```
uts_naufalf_142/
├── lib/
│   └── main.dart (451 baris - Semua kode aplikasi)
│       ├── Models
│       ├── Data
│       ├── Screens (3 halaman)
│       └── Custom Widgets
├── Dokumentasi
│   ├── DOKUMENTASI_APLIKASI.md (Lengkap & Detail)
│   ├── QUICK_START.md (Panduan Cepat)
│   ├── WIDGET_REFERENCE.md (Referensi Widget)
│   └── STRUKTUR_VISUAL.md (Diagram & Visual)
└── [Build folders: android, ios, web, windows, linux, macos]
```

---

## 🚀 Menjalankan Aplikasi

### Prerequisites

```bash
flutter --version  # Pastikan Flutter terinstall
flutter devices    # Pastikan ada device/emulator
```

### Langkah-Langkah

1. **Navigate ke project**

   ```bash
   cd uts_naufalf_142
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Jalankan aplikasi**
   ```bash
   flutter run
   ```

### Keyboard Shortcuts

- `r` → Hot Reload
- `R` → Hot Restart
- `q` → Quit

---

## 🔄 Alur Navigasi

```
HomeScreen (3 kategori)
    ↓ (tap kategori)
ProductListScreen (grid produk)
    ↓ (tap produk)
ProductDetailScreen (detail produk)
    ↓ (tap Kembali)
ProductListScreen (kembali)
```

---

## 📦 Widget Yang Digunakan

### Custom Widgets

- **CategoryCard**: Menampilkan kartu kategori dengan gradient
- **ProductCard**: Menampilkan kartu produk dalam grid

### Built-in Widgets

Column, Row, Center, Scaffold, AppBar, Card, GridView, Icon, Text, ElevatedButton, GestureDetector, Container, Padding, dan lainnya.

---

## 📖 File Dokumentasi

1. **DOKUMENTASI_APLIKASI.md** - Dokumentasi lengkap & detail
2. **QUICK_START.md** - Panduan cepat
3. **WIDGET_REFERENCE.md** - Referensi teknis widget
4. **STRUKTUR_VISUAL.md** - Diagram & visual

---

## 📊 Data yang Tersedia

- **3 Kategori**: Elektronik, Fashion, Buku
- **12 Produk**: 4 produk per kategori
- Setiap produk memiliki icon, nama, dan harga

---

**Aplikasi untuk UTS Pemrograman Mobile - Semester 7**
**Dibuat oleh: Naufal Farras - 142**
**Status: ✅ Ready to Run**
