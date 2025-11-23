# Dokumentasi Aplikasi Flutter "MyShop Mini"

## Daftar Isi

1. [Ringkasan Aplikasi](#ringkasan-aplikasi)
2. [Arsitektur Aplikasi](#arsitektur-aplikasi)
3. [Alur Navigasi](#alur-navigasi)
4. [Model Data](#model-data)
5. [Halaman-Halaman (Screens)](#halaman-halaman-screens)
6. [Widget dan Fungsinya](#widget-dan-fungsinya)
7. [Menjalankan Aplikasi](#menjalankan-aplikasi)

---

## Ringkasan Aplikasi

**MyShop Mini** adalah aplikasi e-commerce sederhana yang dibangun dengan Flutter. Aplikasi ini memungkinkan pengguna untuk:

- Melihat kategori produk (Elektronik, Fashion, Buku)
- Melihat daftar produk dalam setiap kategori dalam bentuk grid
- Melihat detail produk termasuk icon, nama, dan harga

---

## Arsitektur Aplikasi

```
main.dart
├── MyApp (Root Widget)
├── Models
│   ├── Category
│   └── Product
├── Data
│   ├── categories (List)
│   └── products (List)
├── Screens
│   ├── HomeScreen
│   ├── ProductListScreen
│   └── ProductDetailScreen
└── Components/Widgets
    ├── CategoryCard
    └── ProductCard
```

---

## Alur Navigasi

```
┌──────────────┐
│  HomeScreen  │ ← START (menampilkan 3 kategori)
└──────┬───────┘
       │ (tekan card kategori)
       ↓
┌──────────────────────┐
│ ProductListScreen    │ (menampilkan grid 2 kolom produk)
└──────┬───────────────┘
       │ (tekan produk card)
       ↓
┌──────────────────────┐
│ ProductDetailScreen  │ (menampilkan icon, nama, harga)
└──────┬───────────────┘
       │ (tekan tombol Kembali)
       ↓
┌──────────────────────┐
│ ProductListScreen    │ (kembali ke daftar produk)
└──────────────────────┘
```

---

## Model Data

### 1. Category Model

```dart
class Category {
  final String id;        // Identitas unik kategori
  final String name;      // Nama kategori
  final IconData icon;    // Icon untuk tampilan
}
```

**Contoh Data:**

- ID: `electronics`, Nama: `Elektronik`, Icon: `Icons.devices`
- ID: `fashion`, Nama: `Fashion`, Icon: `Icons.shopping_bag`
- ID: `books`, Nama: `Buku`, Icon: `Icons.menu_book`

### 2. Product Model

```dart
class Product {
  final String id;           // Identitas unik produk
  final String name;         // Nama produk
  final double price;        // Harga produk
  final IconData icon;       // Icon produk
  final String categoryId;   // Referensi ke kategori
}
```

**Contoh Data:**

- Laptop: Harga Rp 10.000.000, Kategori: Elektronik
- T-Shirt: Harga Rp 150.000, Kategori: Fashion
- Buku Dart: Harga Rp 75.000, Kategori: Buku

---

## Halaman-Halaman (Screens)

### 1. HomeScreen

**Fungsi:**

- Halaman pertama yang ditampilkan saat aplikasi dibuka
- Menampilkan judul aplikasi "MyShop Mini" di AppBar
- Menampilkan daftar kategori dalam bentuk Row dengan 3 kartu
- Setiap kartu menampilkan icon dan nama kategori

**UI Components:**

- `AppBar`: Menampilkan judul aplikasi
- `Scaffold`: Container utama halaman
- `Column`: Layout vertikal untuk judul dan kategori
- `Row`: Layout horizontal untuk 3 kartu kategori
- `CategoryCard`: Widget custom untuk setiap kategori

**Interaksi:**

```
Pengguna menekan CategoryCard
        ↓
Navigasi ke ProductListScreen dengan kategori yang dipilih
```

---

### 2. ProductListScreen

**Fungsi:**

- Menampilkan daftar produk berdasarkan kategori yang dipilih
- Menampilkan nama kategori di AppBar
- Menampilkan produk dalam bentuk Grid (2 kolom)
- Setiap item grid adalah ProductCard dengan icon, nama, dan harga

**Properti Input:**

```dart
final Category category;  // Kategori yang dipilih dari HomeScreen
```

**UI Components:**

- `AppBar`: Menampilkan nama kategori
- `Scaffold`: Container utama halaman
- `GridView.builder`: Grid dengan 2 kolom
- `ProductCard`: Widget custom untuk setiap produk

**Logika:**

```dart
// Filter produk berdasarkan kategori
final categoryProducts = products
    .where((product) => product.categoryId == category.id)
    .toList();
```

**Interaksi:**

```
Pengguna menekan ProductCard
        ↓
Navigasi ke ProductDetailScreen dengan data produk yang dipilih
```

---

### 3. ProductDetailScreen

**Fungsi:**

- Menampilkan detail lengkap dari produk yang dipilih
- Menampilkan icon produk (besar, di tengah)
- Menampilkan nama produk
- Menampilkan harga produk dalam format Rupiah
- Menyediakan tombol kembali untuk navigasi balik

**Properti Input:**

```dart
final Product product;  // Data produk dari ProductListScreen
```

**UI Components:**

- `AppBar`: Menampilkan "Detail Produk"
- `Scaffold`: Container utama halaman
- `Center`: Menempatkan konten di tengah layar
- `Column`: Layout vertikal untuk icon, nama, dan harga
- `Icon`: Menampilkan icon produk
- `Text`: Menampilkan nama dan harga
- `ElevatedButton`: Tombol kembali

**Interaksi:**

```
Pengguna menekan tombol "Kembali"
        ↓
Navigator.pop(context) - Kembali ke ProductListScreen
```

---

## Widget dan Fungsinya

### Widget Bawaan Flutter

| Widget             | Fungsi                                             |
| ------------------ | -------------------------------------------------- |
| `MaterialApp`      | Root widget aplikasi, mengatur tema dan routing    |
| `Scaffold`         | Container dasar untuk Material Design              |
| `AppBar`           | Header di atas halaman                             |
| `Column`           | Layout vertikal untuk menyusun widget anak         |
| `Row`              | Layout horizontal untuk menyusun widget anak       |
| `GridView.builder` | Grid dengan jumlah item dinamis (2 kolom)          |
| `Card`             | Widget untuk menampilkan konten dalam bentuk kartu |
| `GestureDetector`  | Mendeteksi aksi sentuhan (tap/click) pengguna      |
| `Text`             | Menampilkan teks                                   |
| `Icon`             | Menampilkan icon Material Design                   |
| `ElevatedButton`   | Tombol dengan efek elevasi                         |
| `Padding`          | Memberikan ruang kosong di sekitar widget          |
| `SizedBox`         | Widget untuk memberi ukuran atau spacing           |
| `Center`           | Menempatkan widget anak di tengah                  |
| `Container`        | Widget dasar untuk styling dan positioning         |

### Widget Custom

#### 1. **CategoryCard**

```dart
class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: ...);
  }
}
```

**Fungsi:**

- Menampilkan kartu kategori dengan icon dan label
- Menggunakan gradient warna biru untuk background
- Memberikan aksi ketika ditekan (callback onTap)
- Elevation dan border radius untuk efek visual

**Struktur:**

```
CategoryCard
├── GestureDetector (listener tap)
│   └── Card (elevation: 4)
│       └── Container (gradient background)
│           └── Column (centered)
│               ├── Icon (48px, white)
│               └── Text (label kategori, white)
```

**Props:**

- `category: Category` - Data kategori
- `onTap: VoidCallback` - Callback saat ditekan

---

#### 2. **ProductCard**

```dart
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: ...);
  }
}
```

**Fungsi:**

- Menampilkan kartu produk dalam grid
- Menampilkan icon produk (64px)
- Menampilkan nama produk dengan truncate (max 2 baris)
- Menampilkan harga dalam format singkat (Rp XXK)
- Memberikan aksi ketika ditekan

**Struktur:**

```
ProductCard
├── GestureDetector (listener tap)
│   └── Card (elevation: 2)
│       └── Padding
│           └── Column (space-between)
│               ├── Icon (64px, blue)
│               ├── Text (nama, max 2 lines)
│               └── Text (harga, green, format Rp XXK)
```

**Props:**

- `product: Product` - Data produk
- `onTap: VoidCallback` - Callback saat ditekan

---

## Fitur-Fitur

### 1. Navigasi Antar Halaman

Menggunakan `Navigator.push()` untuk berpindah halaman:

```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => NextScreen()),
);
```

Menggunakan `Navigator.pop()` untuk kembali:

```dart
Navigator.pop(context);
```

### 2. Data Filtering

Memfilter produk berdasarkan kategori yang dipilih:

```dart
final categoryProducts = products
    .where((product) => product.categoryId == category.id)
    .toList();
```

### 3. Styling dan Theming

- Menggunakan `ColorScheme.fromSeed()` untuk konsistensi warna
- Gradient background untuk efek visual yang menarik
- Elevation untuk depth effect pada Card

### 4. Responsif Layout

- Menggunakan `GridView.builder` untuk layout responsif
- Aspect ratio 0.75 untuk ukuran card yang proporsional
- Padding dan spacing yang konsisten

---

## Data yang Tersedia

### Kategori

1. **Elektronik** (4 produk)

   - Laptop: Rp 10.000.000
   - Smartphone: Rp 5.000.000
   - Tablet: Rp 3.000.000
   - Headphone: Rp 500.000

2. **Fashion** (4 produk)

   - T-Shirt: Rp 150.000
   - Celana: Rp 250.000
   - Sepatu: Rp 350.000
   - Jaket: Rp 400.000

3. **Buku** (4 produk)
   - Pemrograman Dart: Rp 75.000
   - Flutter Guide: Rp 85.000
   - Mobile Dev: Rp 95.000
   - Web Design: Rp 65.000

---

## Menjalankan Aplikasi

### Prerequisites

- Flutter SDK terinstall
- Android/iOS emulator atau perangkat fisik

### Langkah-Langkah

1. **Clone atau copy project**

```bash
cd path/to/project
```

2. **Install dependencies**

```bash
flutter pub get
```

3. **Jalankan aplikasi**

```bash
flutter run
```

4. **Hot Reload**

- Tekan `r` di terminal untuk hot reload
- Tekan `R` untuk hot restart

### Troubleshooting

- Jika ada error, coba jalankan `flutter clean` kemudian `flutter pub get`
- Pastikan emulator atau device sudah terhubung

---

## Struktur File Proyek

```
lib/
└── main.dart
    ├── MyApp (root widget)
    ├── Category (model)
    ├── Product (model)
    ├── categories (data)
    ├── products (data)
    ├── HomeScreen
    ├── ProductListScreen
    ├── ProductDetailScreen
    ├── CategoryCard (custom widget)
    └── ProductCard (custom widget)
```

---

## Pengembangan Lebih Lanjut

Untuk meningkatkan aplikasi ini, Anda dapat:

1. **Menambah fitur:**

   - Keranjang belanja (shopping cart)
   - Favorit/wishlist
   - Sistem rating dan review
   - Search/filter produk

2. **Ulasan UI/UX:**

   - Animasi transisi halaman
   - Loading indicator
   - Error handling
   - Onboarding screens

3. **Backend Integration:**

   - API REST untuk data produk
   - Authentication sistem
   - Database cloud (Firestore)

4. **State Management:**
   - Provider pattern
   - BLoC pattern
   - Riverpod

---

## Kesimpulan

Aplikasi **MyShop Mini** mendemonstrasikan konsep dasar Flutter termasuk:

- Navigation antar halaman
- Custom widgets
- Data filtering dan management
- Material Design principles
- Layout responsif

Semua implementasi tersedia dalam satu file (`main.dart`) dengan struktur yang terorganisir dan komentar yang jelas.
