# Struktur Aplikasi MyShop Mini - Penjelasan Visual

## 📋 Daftar Isi

1. [Diagram Alur Aplikasi](#diagram-alur-aplikasi)
2. [Struktur Folder & File](#struktur-folder--file)
3. [Hubungan Antar Widget](#hubungan-antar-widget)
4. [Data Flow](#data-flow)
5. [State & Props](#state--props)

---

## Diagram Alur Aplikasi

### Flow Chart Navigasi

```
┌─────────────────────────────────────────┐
│            APP START                     │
│        runApp(MyApp())                   │
└──────────────┬──────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────┐
│          MyApp (Root)                   │
│   - Setup MaterialApp                   │
│   - Definisikan Tema                    │
│   - Set HomeScreen sebagai halaman awal │
└──────────────┬──────────────────────────┘
               │
               ▼
┌──────────────────────────────────────────┐
│         🏠 HomeScreen                    │
│     Tampilkan 3 Kategori dalam Row      │
│                                         │
│    ┌──────┐   ┌──────┐   ┌──────┐      │
│    │ Elec │   │ Fash │   │ Book │      │
│    │ (E)  │   │ (S)  │   │ (B)  │      │
│    └──────┘   └──────┘   └──────┘      │
│                                         │
│    Tekan: CategoryCard.onTap()         │
└──────────┬───────────────────────────────┘
           │
           ├─ Tekan "Elektronik"
           │          ▼
           │  ┌───────────────────────────────┐
           │  │ ProductListScreen             │
           │  │ (category: Elektronik)        │
           │  │                               │
           │  │ Tampilkan 4 produk grid 2 kol │
           │  │ ┌──────────┐ ┌──────────┐    │
           │  │ │ Laptop   │ │Smartphone│   │
           │  │ │10M       │ │5M        │   │
           │  │ └──────────┘ └──────────┘   │
           │  │ ┌──────────┐ ┌──────────┐   │
           │  │ │ Tablet   │ │Headphone │   │
           │  │ │3M        │ │0.5M      │   │
           │  │ └──────────┘ └──────────┘   │
           │  │                               │
           │  │ Tekan: ProductCard.onTap()  │
           │  └───────────┬───────────────────┘
           │              │
           │              ├─ Tekan "Laptop"
           │              │       ▼
           │              │  ┌─────────────────────────┐
           │              │  │ProductDetailScreen      │
           │              │  │ (product: Laptop)      │
           │              │  │                         │
           │              │  │    💻 (Icon)           │
           │              │  │     Laptop             │
           │              │  │  Rp 10.000.000         │
           │              │  │   [← Kembali]          │
           │              │  │                         │
           │              │  │ Navigator.pop()        │
           │              │  └───────────┬─────────────┘
           │              │              │
           │              └──────────────┘
           │              (kembali ke ProductListScreen)
           │
           ├─ Tekan "Fashion"
           │          ▼
           │  [ProductListScreen dengan 4 produk fashion]
           │
           └─ Tekan "Buku"
                      ▼
              [ProductListScreen dengan 4 produk buku]
```

---

## Struktur Folder & File

```
uts_naufalf_142/
│
├── lib/
│   └── main.dart (✅ File Utama - Berisi semua kode aplikasi)
│       ├── MyApp (Root Widget)
│       ├── Models
│       │   ├── Category
│       │   └── Product
│       ├── Data (Dummy Data)
│       │   ├── categories (3 kategori)
│       │   └── products (12 produk)
│       ├── Screens (3 Halaman)
│       │   ├── HomeScreen
│       │   ├── ProductListScreen
│       │   └── ProductDetailScreen
│       └── Widgets Reusable (2 Custom Widgets)
│           ├── CategoryCard
│           └── ProductCard
│
├── DOKUMENTASI_APLIKASI.md (📖 Dokumentasi Lengkap)
├── WIDGET_REFERENCE.md (📚 Referensi Widget Detail)
├── QUICK_START.md (⚡ Panduan Cepat)
└── STRUKTUR_VISUAL.md (📊 File Ini - Penjelasan Visual)
```

---

## Hubungan Antar Widget

### Widget Hierarchy (Struktur Pohon)

```
MyApp
│
└── MaterialApp
    │
    ├── HomeScreen
    │   └── Scaffold
    │       ├── AppBar
    │       │   └── Text ("MyShop Mini")
    │       └── Body
    │           └── Padding
    │               └── Column
    │                   ├── Text ("Kategori Belanja")
    │                   └── Expanded
    │                       └── Row
    │                           ├── CategoryCard (Elektronik)
    │                           │   └── Card
    │                           │       └── Container (gradient)
    │                           │           └── Column
    │                           │               ├── Icon
    │                           │               └── Text
    │                           ├── CategoryCard (Fashion)
    │                           └── CategoryCard (Buku)
    │
    ├── ProductListScreen (navigasi push)
    │   └── Scaffold
    │       ├── AppBar
    │       │   └── Text (category.name)
    │       └── Body
    │           └── Padding
    │               └── GridView.builder (2 kolom)
    │                   ├── ProductCard (Produk 1)
    │                   │   └── Card
    │                   │       └── Column
    │                   │           ├── Icon
    │                   │           ├── Text (nama)
    │                   │           └── Text (harga)
    │                   ├── ProductCard (Produk 2)
    │                   └── ... (produk lainnya)
    │
    └── ProductDetailScreen (navigasi push)
        └── Scaffold
            ├── AppBar
            │   └── Text ("Detail Produk")
            └── Body
                └── Center
                    └── Column
                        ├── Icon (product.icon)
                        ├── SizedBox
                        ├── Text (product.name)
                        ├── SizedBox
                        ├── Text (product.price)
                        ├── SizedBox
                        └── ElevatedButton ("Kembali")
```

---

## Data Flow

### Alur Data Dari HomeScreen ke ProductDetailScreen

```
┌──────────────────────────────────────────────────────────┐
│                    HomeScreen                            │
│  categories = [                                          │
│    {id: 'electronics', name: 'Elektronik', icon: ...},  │
│    {id: 'fashion', name: 'Fashion', icon: ...},         │
│    {id: 'books', name: 'Buku', icon: ...}               │
│  ]                                                       │
└────────────────────┬─────────────────────────────────────┘
                     │ Tekan CategoryCard
                     │ Pass: Category object
                     ▼
┌──────────────────────────────────────────────────────────┐
│             ProductListScreen                            │
│  Terima: category = Elektronik                           │
│  Filter: products.where(                                 │
│    (p) => p.categoryId == 'electronics'                  │
│  )                                                       │
│  Hasil: [Laptop, Smartphone, Tablet, Headphone]          │
└────────────────────┬─────────────────────────────────────┘
                     │ Tekan ProductCard
                     │ Pass: Product object
                     ▼
┌──────────────────────────────────────────────────────────┐
│         ProductDetailScreen                              │
│  Terima: product = {                                     │
│    id: '1',                                              │
│    name: 'Laptop',                                       │
│    price: 10000000,                                      │
│    icon: Icons.laptop,                                   │
│    categoryId: 'electronics'                             │
│  }                                                       │
│  Tampilkan:                                              │
│    - Icon: 💻                                            │
│    - Nama: Laptop                                        │
│    - Harga: Rp 10.000.000                                │
└──────────────────────────────────────────────────────────┘
```

---

## State & Props

### Props yang Diterima Setiap Widget

#### HomeScreen

```dart
class HomeScreen extends StatelessWidget {
  // Tidak menerima props (parameter kosong)

  Properties:
  - Menggunakan global data: categories, products
  - State: Tidak ada (StatelessWidget)
}
```

#### ProductListScreen

```dart
class ProductListScreen extends StatelessWidget {
  final Category category;  // ← Props dari HomeScreen

  Properties:
  - category.id
  - category.name
  - category.icon
}
```

#### ProductDetailScreen

```dart
class ProductDetailScreen extends StatelessWidget {
  final Product product;  // ← Props dari ProductListScreen

  Properties:
  - product.id
  - product.name
  - product.price
  - product.icon
  - product.categoryId
}
```

#### CategoryCard

```dart
class CategoryCard extends StatelessWidget {
  final Category category;      // ← Data untuk ditampilkan
  final VoidCallback onTap;     // ← Callback saat ditekan

  Properties:
  - category.id
  - category.name
  - category.icon
}
```

#### ProductCard

```dart
class ProductCard extends StatelessWidget {
  final Product product;        // ← Data untuk ditampilkan
  final VoidCallback onTap;     // ← Callback saat ditekan

  Properties:
  - product.id
  - product.name
  - product.price
  - product.icon
}
```

---

## Callback & Event Flow

### Saat User Menekan CategoryCard

```
User Tap CategoryCard (Elektronik)
            │
            ▼
GestureDetector.onTap()
            │
            ▼
CategoryCard.onTap (callback)
            │
            ▼
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ProductListScreen(
      category: category  // ← Pass Category object
    )
  )
)
            │
            ▼
ProductListScreen ditampilkan
```

### Saat User Menekan ProductCard

```
User Tap ProductCard (Laptop)
            │
            ▼
GestureDetector.onTap()
            │
            ▼
ProductCard.onTap (callback)
            │
            ▼
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ProductDetailScreen(
      product: product  // ← Pass Product object
    )
  )
)
            │
            ▼
ProductDetailScreen ditampilkan
```

### Saat User Menekan Tombol "Kembali"

```
User Tap "Kembali" Button
            │
            ▼
ElevatedButton.onPressed()
            │
            ▼
Navigator.pop(context)
            │
            ▼
ProductListScreen ditampilkan (kembali)
```

---

## Widget Composition Pattern

### Pattern: Presentational Widget

Semua widget dalam aplikasi ini adalah **Presentational Widgets** (StatelessWidget), yang berarti:

- Tidak menyimpan state internal
- Hanya menampilkan data yang diberikan
- Menggunakan callback untuk interaksi

Struktur:

```dart
class MyCard extends StatelessWidget {
  final Data data;              // Props - Data untuk ditampilkan
  final VoidCallback onTap;     // Props - Callback

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,            // Trigger callback
      child: Card(
        child: Column(
          children: [
            Icon(data.icon),    // Tampilkan data
            Text(data.name),    // Tampilkan data
          ],
        ),
      ),
    );
  }
}
```

---

## Layout System

### Column (Vertikal)

```
┌─────────────┐
│   Widget 1  │  ↑
├─────────────┤  ↓ mainAxisAlignment
│   Widget 2  │
├─────────────┤
│   Widget 3  │
└─────────────┘
```

### Row (Horizontal)

```
┌─────────────────────────────┐
│ W1  W2  W3  W4  W5  │
│ ← mainAxisAlignment →│
└─────────────────────────────┘
```

### GridView (2D)

```
┌────────────────────────────┐
│ W1      │ W2      │       │
├─────────┼─────────┤ 2 kolom
│ W3      │ W4      │       │
├─────────┼─────────┤
│ W5      │ W6      │       │
└────────────────────────────┘
```

---

## Styling Hierarchy

```
MyApp (Global Theme)
  └── ColorScheme.fromSeed(blue)
      ├── HomeScreen
      │   ├── AppBar (default dari theme)
      │   └── CategoryCard
      │       ├── Gradient (Blue.shade400 → Blue.shade600)
      │       └── Text (white, 14px, w600)
      │
      ├── ProductListScreen
      │   ├── AppBar (default dari theme)
      │   └── ProductCard
      │       ├── Icon (Blue.shade400, 64px)
      │       ├── Text (14px, w600)
      │       └── Price Text (Green.shade600, 13px, bold)
      │
      └── ProductDetailScreen
          ├── AppBar (default dari theme)
          ├── Icon (Blue, 100px)
          ├── Name Text (28px, bold)
          └── Price Text (Green, 24px, w600)
```

---

## Performance Considerations

### Data Filtering (ProductListScreen)

```dart
// Dijalankan setiap build
final categoryProducts = products
    .where((product) => product.categoryId == category.id)
    .toList();

// Untuk data besar, pertimbangkan:
// 1. Lazy loading (hanya load yang terlihat)
// 2. Caching hasil filter
// 3. State management (Provider/BLoC)
```

### Grid Rendering (ProductListScreen)

```dart
// GridView.builder hanya render widget yang terlihat
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,           // Tetap 2 kolom
    childAspectRatio: 0.75,      // Ukuran card konsisten
  ),
  itemBuilder: (context, index) => ProductCard(...)  // Render on-demand
)
```

---

## Kesimpulan Struktur

1. **Layering**: HomeScreen → ProductListScreen → ProductDetailScreen
2. **Data Flow**: Category → Products → Product Detail
3. **Navigation**: Push (masuk halaman baru) dan Pop (kembali)
4. **Reusability**: CategoryCard dan ProductCard dapat digunakan ulang
5. **Scalability**: Mudah menambah kategori/produk dengan edit data saja
6. **Maintainability**: Semua kode terpusat dalam satu file dengan struktur jelas
