# Widget Reference - MyShop Mini

## Daftar Lengkap Widget yang Digunakan

### 📱 Top-Level Widgets

#### 1. **MyApp** (StatelessWidget)

```dart
class MyApp extends StatelessWidget
```

- **Tujuan**: Root widget aplikasi
- **Fungsi Utama**:
  - Mengatur konfigurasi Material Design
  - Mendefinisikan tema aplikasi (warna, tipografi)
  - Menentukan halaman pertama (HomeScreen)
- **Props**: Tidak ada
- **Output**: `MaterialApp` dengan HomeScreen sebagai halaman awal
- **Lokasi Kode**: Baris 10-30

---

### 🏠 Screen Widgets (Halaman)

#### 2. **HomeScreen** (StatelessWidget)

```dart
class HomeScreen extends StatelessWidget
```

- **Tujuan**: Halaman utama menampilkan kategori
- **Fungsi Utama**:
  - Menampilkan AppBar dengan judul "MyShop Mini"
  - Menampilkan 3 CategoryCard dalam Row
  - Memberikan navigasi ke ProductListScreen
- **Props**: Tidak ada
- **Layout**:
  ```
  Scaffold
  ├── AppBar (title: "MyShop Mini")
  └── Body (Padding)
      └── Column
          ├── Text ("Kategori Belanja")
          └── Row (3 CategoryCard)
  ```
- **Interaksi**: Tap CategoryCard → Navigasi ke ProductListScreen
- **Lokasi Kode**: Baris 177-222

---

#### 3. **ProductListScreen** (StatelessWidget)

```dart
class ProductListScreen extends StatelessWidget {
  final Category category;
}
```

- **Tujuan**: Menampilkan daftar produk per kategori
- **Fungsi Utama**:
  - Filter produk berdasarkan kategori
  - Menampilkan produk dalam GridView (2 kolom)
  - Memberikan navigasi ke ProductDetailScreen
- **Props**:
  - `category: Category` - Kategori yang dipilih
- **Layout**:
  ```
  Scaffold
  ├── AppBar (title: kategori.name)
  └── Body (Padding)
      └── GridView.builder (2 kolom)
          └── ProductCard
  ```
- **Logika**:
  ```dart
  categoryProducts = products.where(
    (p) => p.categoryId == category.id
  ).toList()
  ```
- **Interaksi**: Tap ProductCard → Navigasi ke ProductDetailScreen
- **Lokasi Kode**: Baris 225-294

---

#### 4. **ProductDetailScreen** (StatelessWidget)

```dart
class ProductDetailScreen extends StatelessWidget {
  final Product product;
}
```

- **Tujuan**: Menampilkan detail lengkap produk
- **Fungsi Utama**:
  - Menampilkan icon produk (100x100 px)
  - Menampilkan nama produk
  - Menampilkan harga dalam format Rupiah
  - Menyediakan tombol kembali
- **Props**:
  - `product: Product` - Data produk
- **Layout**:
  ```
  Scaffold
  ├── AppBar (title: "Detail Produk")
  └── Body (Center)
      └── Column
          ├── Icon (product.icon, size: 100)
          ├── SizedBox (height: 32)
          ├── Text (product.name)
          ├── SizedBox (height: 24)
          ├── Text (Rp price)
          ├── SizedBox (height: 48)
          └── ElevatedButton (Kembali)
  ```
- **Interaksi**:
  - Tap "Kembali" → Navigator.pop(context)
  - Kembali ke ProductListScreen
- **Lokasi Kode**: Baris 297-346

---

### 🎨 Custom Reusable Widgets

#### 5. **CategoryCard** (StatelessWidget)

```dart
class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;
}
```

- **Tujuan**: Widget kartu untuk menampilkan kategori
- **Fungsi Utama**:
  - Menampilkan icon kategori (48x48 px)
  - Menampilkan nama kategori
  - Responsive terhadap tap/click
  - Memiliki gradient background biru
- **Props**:
  - `category: Category` - Data kategori
  - `onTap: VoidCallback` - Callback saat ditekan
- **Visual**:
  - Gradient warna biru (blue.shade400 → blue.shade600)
  - Elevation: 4
  - Border radius: 12
  - Text warna putih
  - Icon warna putih
- **Layout**:
  ```
  GestureDetector
  └── Card (elevation: 4)
      └── Container (gradient background)
          └── Column (mainAxisAlignment: center)
              ├── Icon (48, white)
              ├── SizedBox (height: 12)
              └── Text (category.name, white)
  ```
- **Contoh Penggunaan**:
  ```dart
  CategoryCard(
    category: category,
    onTap: () {
      Navigator.push(context,
        MaterialPageRoute(
          builder: (_) => ProductListScreen(
            category: category
          )
        )
      );
    },
  )
  ```
- **Lokasi Kode**: Baris 349-393

---

#### 6. **ProductCard** (StatelessWidget)

```dart
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
}
```

- **Tujuan**: Widget kartu untuk menampilkan produk dalam grid
- **Fungsi Utama**:
  - Menampilkan icon produk (64x64 px)
  - Menampilkan nama produk (max 2 baris)
  - Menampilkan harga dalam format singkat (Rp XXK)
  - Responsive terhadap tap/click
- **Props**:
  - `product: Product` - Data produk
  - `onTap: VoidCallback` - Callback saat ditekan
- **Visual**:
  - Elevation: 2
  - Border radius: 12
  - Icon warna biru (blue.shade400)
  - Harga warna hijau (green.shade600)
  - Spacing otomatis (spaceBetween)
- **Layout**:
  ```
  GestureDetector
  └── Card (elevation: 2)
      └── Padding (all: 12)
          └── Column (mainAxisAlignment: spaceBetween)
              ├── Icon (64, blue)
              ├── Text (nama, max 2 lines, ellipsis)
              └── Text (harga, format "Rp XXK", green)
  ```
- **Contoh Penggunaan**:
  ```dart
  ProductCard(
    product: product,
    onTap: () {
      Navigator.push(context,
        MaterialPageRoute(
          builder: (_) => ProductDetailScreen(
            product: product
          )
        )
      );
    },
  )
  ```
- **Lokasi Kode**: Baris 396-451

---

### 📊 Built-in Flutter Widgets Used

| Widget                                      | Tujuan                       | Props Utama                                                         |
| ------------------------------------------- | ---------------------------- | ------------------------------------------------------------------- |
| `Scaffold`                                  | Layout dasar Material Design | appBar, body, floatingActionButton                                  |
| `AppBar`                                    | Header halaman               | title, centerTitle, elevation                                       |
| `MaterialApp`                               | Root aplikasi                | title, theme, home                                                  |
| `Column`                                    | Layout vertikal              | crossAxisAlignment, mainAxisAlignment, children                     |
| `Row`                                       | Layout horizontal            | mainAxisAlignment, mainAxisAlignment, children                      |
| `GridView.builder`                          | Grid dinamis                 | gridDelegate, itemCount, itemBuilder                                |
| `SliverGridDelegateWithFixedCrossAxisCount` | Konfigurasi grid             | crossAxisCount, crossAxisSpacing, mainAxisSpacing, childAspectRatio |
| `Card`                                      | Container dengan elevation   | elevation, shape, child                                             |
| `GestureDetector`                           | Detektor tap                 | onTap, child                                                        |
| `Center`                                    | Pusatkan konten              | child                                                               |
| `Padding`                                   | Ruang kosong sekitar widget  | padding, child                                                      |
| `SizedBox`                                  | Ukuran/spacing               | height, width, child                                                |
| `Container`                                 | Box styling                  | decoration, child, padding                                          |
| `Text`                                      | Teks                         | style, textAlign, maxLines, overflow                                |
| `Icon`                                      | Ikon Material                | icon, size, color                                                   |
| `ElevatedButton`                            | Tombol terangkat             | onPressed, child, icon                                              |
| `ElevatedButton.icon`                       | Tombol dengan ikon           | onPressed, icon, label                                              |
| `LinearGradient`                            | Gradient warna               | begin, end, colors                                                  |
| `RoundedRectangleBorder`                    | Border dengan sudut          | borderRadius                                                        |
| `ColorScheme.fromSeed()`                    | Skema warna                  | seedColor                                                           |
| `TextStyle`                                 | Styling teks                 | fontSize, fontWeight, color                                         |

---

## 🔄 Alur Widget Hierarchy

```
MyApp (root)
│
└── MaterialApp
    │
    └── Scaffold (HomeScreen)
        ├── AppBar ("MyShop Mini")
        └── Column
            ├── Text ("Kategori Belanja")
            └── Row
                ├── CategoryCard
                │   └── GestureDetector
                │       └── Card
                │           └── Container (gradient)
                │               └── Column
                │                   ├── Icon
                │                   └── Text
                ├── CategoryCard (...)
                └── CategoryCard (...)

    └── Scaffold (ProductListScreen) *navigasi
        ├── AppBar (category.name)
        └── GridView.builder
            └── ProductCard
                └── GestureDetector
                    └── Card
                        └── Column
                            ├── Icon
                            ├── Text (nama)
                            └── Text (harga)

    └── Scaffold (ProductDetailScreen) *navigasi
        ├── AppBar ("Detail Produk")
        └── Center
            └── Column
                ├── Icon
                ├── Text (nama)
                ├── Text (harga)
                └── ElevatedButton
```

---

## 🎯 Widget Purpose Matrix

| Widget           | HomeScreen | ProductListScreen | ProductDetailScreen |
| ---------------- | :--------: | :---------------: | :-----------------: |
| Scaffold         |     ✅     |        ✅         |         ✅          |
| AppBar           |     ✅     |        ✅         |         ✅          |
| Column           |     ✅     |         -         |         ✅          |
| Row              |     ✅     |         -         |          -          |
| GridView.builder |     -      |        ✅         |          -          |
| CategoryCard     |     ✅     |         -         |          -          |
| ProductCard      |     -      |        ✅         |          -          |
| Icon             |     ✅     |        ✅         |         ✅          |
| Text             |     ✅     |        ✅         |         ✅          |
| Center           |     -      |         -         |         ✅          |
| ElevatedButton   |     -      |         -         |         ✅          |

---

## 📝 Catatan Penting

1. **Responsiveness**: GridView.builder di ProductListScreen secara otomatis menyesuaikan dengan ukuran layar
2. **Performance**: Menggunakan `.toList()` untuk filter produk, bisa dioptimasi dengan lazy loading untuk data besar
3. **Navigation**: Menggunakan MaterialPageRoute untuk transisi standar
4. **Data Structure**: Model-model didesain sederhana untuk kemudahan pembelajaran
5. **Theming**: Menggunakan ColorScheme.fromSeed untuk konsistensi warna di seluruh aplikasi

---

## 🔧 Customization Tips

### Mengubah jumlah kolom grid:

```dart
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 3,  // Ubah dari 2 menjadi 3
  ...
)
```

### Mengubah warna tema:

```dart
theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),  // Ubah warna
  ...
)
```

### Menambah spacing antar item:

```dart
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisSpacing: 20,  // Ubah dari 16 menjadi 20
  mainAxisSpacing: 20,   // Ubah dari 16 menjadi 20
  ...
)
```

---

Dokumentasi ini memberikan referensi lengkap semua widget yang digunakan dalam aplikasi MyShop Mini beserta fungsi, props, dan contoh penggunaannya.
