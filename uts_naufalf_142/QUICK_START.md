# MyShop Mini - Quick Start Guide

## 📱 Ringkasan Aplikasi

**MyShop Mini** adalah aplikasi Flutter e-commerce sederhana dengan 3 kategori produk.

```
Halaman 1: HomeScreen (Kategori)
    ↓ (tap kategori)
Halaman 2: ProductListScreen (Grid produk)
    ↓ (tap produk)
Halaman 3: ProductDetailScreen (Detail produk)
```

---

## 🏗️ Struktur Kode

### 1. **Models** (Baris 54-76)

```dart
// Kategori produk
class Category {
  String id, name;
  IconData icon;
}

// Produk
class Product {
  String id, name;
  double price;
  IconData icon;
  String categoryId;
}
```

### 2. **Data** (Baris 79-169)

```dart
final List<Category> categories = [...] // 3 kategori
final List<Product> products = [...] // 12 produk
```

### 3. **Screens** (Halaman)

- **HomeScreen** (Baris 177-222): Tampilkan 3 kategori
- **ProductListScreen** (Baris 225-294): Grid 2 kolom produk per kategori
- **ProductDetailScreen** (Baris 297-346): Detail icon, nama, harga

### 4. **Custom Widgets**

- **CategoryCard** (Baris 349-393): Kartu kategori dengan gradient
- **ProductCard** (Baris 396-451): Kartu produk dalam grid

---

## 🎯 Widget yang Digunakan

### Layout Widgets

| Widget     | Fungsi            |
| ---------- | ----------------- |
| `Column`   | Susun vertikal    |
| `Row`      | Susun horizontal  |
| `Center`   | Pusatkan konten   |
| `Padding`  | Beri jarak        |
| `SizedBox` | Beri ukuran/jarak |

### Container Widgets

| Widget      | Fungsi                 |
| ----------- | ---------------------- |
| `Scaffold`  | Layout halaman dasar   |
| `Card`      | Kartu dengan elevation |
| `Container` | Box dengan styling     |

### Content Widgets

| Widget             | Fungsi         |
| ------------------ | -------------- |
| `AppBar`           | Header halaman |
| `Text`             | Tampilkan teks |
| `Icon`             | Tampilkan ikon |
| `GridView.builder` | Grid dinamis   |

### Interactive Widgets

| Widget            | Fungsi      |
| ----------------- | ----------- |
| `GestureDetector` | Deteksi tap |
| `ElevatedButton`  | Tombol      |

### Style Widgets

| Widget                   | Fungsi         |
| ------------------------ | -------------- |
| `LinearGradient`         | Gradient warna |
| `TextStyle`              | Style teks     |
| `RoundedRectangleBorder` | Border sudut   |

---

## 🔄 Navigasi Antar Halaman

### HomeScreen → ProductListScreen

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ProductListScreen(
      category: category,
    ),
  ),
);
```

### ProductListScreen → ProductDetailScreen

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ProductDetailScreen(
      product: product,
    ),
  ),
);
```

### ProductDetailScreen → Kembali

```dart
Navigator.pop(context);
```

---

## 📊 Data yang Tersedia

### Kategori (3 buah)

1. **Elektronik** (4 produk)

   - Laptop Rp10.000.000
   - Smartphone Rp5.000.000
   - Tablet Rp3.000.000
   - Headphone Rp500.000

2. **Fashion** (4 produk)

   - T-Shirt Rp150.000
   - Celana Rp250.000
   - Sepatu Rp350.000
   - Jaket Rp400.000

3. **Buku** (4 produk)
   - Pemrograman Dart Rp75.000
   - Flutter Guide Rp85.000
   - Mobile Dev Rp95.000
   - Web Design Rp65.000

---

## 🎨 Tema & Warna

- **Warna Utama**: Biru (`Colors.blue`)
- **Warna Aksen**: Hijau untuk harga (`Colors.green`)
- **Gradient Kategori**: Blue.shade400 → Blue.shade600
- **Elevation Card**: 2-4
- **Border Radius**: 12

---

## 📱 Layar-Layar

### Screen 1: HomeScreen

```
┌─────────────────────┐
│    MyShop Mini      │ (AppBar)
├─────────────────────┤
│ Kategori Belanja    │
│                     │
│  ┌───┐  ┌───┐ ┌───┐│
│  │ E │  │ F │ │ B ││ (3 kartu kategori)
│  └───┘  └───┘ └───┘│
│                     │
└─────────────────────┘
```

### Screen 2: ProductListScreen

```
┌─────────────────────┐
│    Elektronik       │ (AppBar)
├─────────────────────┤
│  ┌──────┐ ┌──────┐  │
│  │Laptop│ │Phone │  │
│  │10M   │ │5M    │  │
│  └──────┘ └──────┘  │
│  ┌──────┐ ┌──────┐  │
│  │Tablet│ │Head  │  │
│  │3M    │ │0.5M  │  │
│  └──────┘ └──────┘  │
│                     │
└─────────────────────┘
```

### Screen 3: ProductDetailScreen

```
┌─────────────────────┐
│   Detail Produk     │ (AppBar)
├─────────────────────┤
│                     │
│       💻 (icon)    │
│                     │
│      Laptop         │
│                     │
│   Rp 10.000.000     │
│                     │
│    [← Kembali]      │
│                     │
└─────────────────────┘
```

---

## 🚀 Menjalankan Aplikasi

```bash
# 1. Masuk folder project
cd uts_naufalf_142

# 2. Install dependencies
flutter pub get

# 3. Jalankan aplikasi
flutter run

# 4. Hot reload (tekan 'r' di terminal)
# 5. Hot restart (tekan 'R' di terminal)
```

---

## 💡 Tips

1. **Harga Format**: Menggunakan `.toStringAsFixed()` untuk pemformatan
2. **Filter Data**: `.where()` untuk filter produk per kategori
3. **Grid Responsif**: `GridView.builder` dengan 2 kolom tetap
4. **Navigasi**: `Navigator.push()` dan `Navigator.pop()`
5. **Custom Widget**: Reusable untuk CategoryCard dan ProductCard

---

## 📝 File-File Penting

- `lib/main.dart` - Semua kode aplikasi
- `DOKUMENTASI_APLIKASI.md` - Dokumentasi lengkap
- `WIDGET_REFERENCE.md` - Referensi widget detail
- `pubspec.yaml` - Konfigurasi dependencies

---

## ❓ FAQ

**Q: Bagaimana menambah kategori?**
A: Tambah item baru di list `categories`

**Q: Bagaimana menambah produk?**
A: Tambah item baru di list `products`

**Q: Bagaimana mengubah warna tema?**
A: Ubah `seedColor` di `ColorScheme.fromSeed()`

**Q: Bagaimana mengubah jumlah kolom grid?**
A: Ubah `crossAxisCount` di GridView

**Q: Bagaimana cara menambahkan shopping cart?**
A: Gunakan state management (Provider/BLoC) dan tambahkan tombol "Beli" di ProductDetailScreen

---

## 📚 Dokumentasi Lengkap

Untuk detail lebih lengkap, baca:

- `DOKUMENTASI_APLIKASI.md` - Dokumentasi komprehensif
- `WIDGET_REFERENCE.md` - Referensi semua widget

---

**Dibuat untuk: UTS Pemrograman Mobile**
**Aplikasi: MyShop Mini v1.0**
**Status: Ready to Run** ✅
