import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

/// Fungsi untuk format harga Rupiah dengan pemisah ribuan
String formatHarga(double harga) {
  final format = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );
  return format.format(harga);
}

// ============================================================================
// APP ROOT WIDGET
// ============================================================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// ============================================================================
// MODELS/DATA CLASSES
// ============================================================================

/// Model untuk kategori produk
class Category {
  final String id;
  final String name;
  final IconData icon;

  Category({required this.id, required this.name, required this.icon});
}

/// Model untuk produk
class Product {
  final String id;
  final String name;
  final double price;
  final IconData icon;
  final String categoryId;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.icon,
    required this.categoryId,
  });
}

// ============================================================================
// DUMMY DATA
// ============================================================================

final List<Category> categories = [
  Category(id: 'electronics', name: 'Elektronik', icon: Icons.devices),
  Category(id: 'fashion', name: 'Fashion', icon: Icons.checkroom),
  Category(id: 'books', name: 'Buku', icon: Icons.book),
];

final List<Product> products = [
  // Elektronik
  Product(
    id: '1',
    name: 'Laptop',
    price: 10000000,
    icon: Icons.laptop,
    categoryId: 'electronics',
  ),
  Product(
    id: '2',
    name: 'Smartphone',
    price: 5000000,
    icon: Icons.phone_iphone,
    categoryId: 'electronics',
  ),
  Product(
    id: '3',
    name: 'Tablet',
    price: 3000000,
    icon: Icons.tablet,
    categoryId: 'electronics',
  ),
  Product(
    id: '4',
    name: 'Headphone',
    price: 500000,
    icon: Icons.headphones,
    categoryId: 'electronics',
  ),
  Product(
    id: '5',
    name: 'Monitor',
    price: 2500000,
    icon: Icons.desktop_mac,
    categoryId: 'electronics',
  ),
  Product(
    id: '6',
    name: 'Keyboard',
    price: 750000,
    icon: Icons.keyboard,
    categoryId: 'electronics',
  ),
  Product(
    id: '7',
    name: 'Mouse',
    price: 350000,
    icon: Icons.touch_app,
    categoryId: 'electronics',
  ),
  Product(
    id: '8',
    name: 'USB Hub',
    price: 400000,
    icon: Icons.usb,
    categoryId: 'electronics',
  ),
  Product(
    id: '9',
    name: 'Charger',
    price: 250000,
    icon: Icons.charging_station,
    categoryId: 'electronics',
  ),
  // Fashion (contoh)
  Product(
    id: '10',
    name: 'T-Shirt Casual',
    price: 150000,
    icon: Icons.checkroom,
    categoryId: 'fashion',
  ),
  Product(
    id: '11',
    name: 'Jaket Bomber',
    price: 500000,
    icon: Icons.outdoor_grill,
    categoryId: 'fashion',
  ),
  Product(
    id: '12',
    name: 'Sneakers',
    price: 750000,
    icon: Icons.directions_run,
    categoryId: 'fashion',
  ),
  // Buku (contoh)
  Product(
    id: '13',
    name: 'Novel Populer',
    price: 120000,
    icon: Icons.menu_book,
    categoryId: 'books',
  ),
  Product(
    id: '14',
    name: 'Belajar Pemrograman',
    price: 200000,
    icon: Icons.code,
    categoryId: 'books',
  ),
  Product(
    id: '15',
    name: 'Buku Masak',
    price: 150000,
    icon: Icons.restaurant_menu,
    categoryId: 'books',
  ),
];

// ============================================================================
// SCREEN 1: HOME SCREEN
// ============================================================================
/// HomeScreen: Menampilkan daftar kategori produk
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MyShop Mini'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.indigo.shade50, Colors.cyan.shade50],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'MyShop Mini',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Pilih kategori untuk berbelanja',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return CategoryCard(
                      category: category,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductListScreen(category: category),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 2: PRODUCT LIST SCREEN
// ============================================================================
/// ProductListScreen: Menampilkan daftar produk dalam bentuk Grid
class ProductListScreen extends StatelessWidget {
  final Category category;

  const ProductListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    // Filter produk berdasarkan kategori
    final categoryProducts = products
        .where((product) => product.categoryId == category.id)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.indigo.shade50, Colors.cyan.shade50],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.75,
            ),
            itemCount: categoryProducts.length,
            itemBuilder: (context, index) {
              final product = categoryProducts[index];
              return ProductCard(
                product: product,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ProductDetailScreen(product: product),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 3: PRODUCT DETAIL SCREEN
// ============================================================================
/// ProductDetailScreen: Menampilkan detail produk (icon, nama, harga)
class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.indigo.shade50, Colors.cyan.shade50],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon produk dalam card
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.indigo.shade300, Colors.cyan.shade400],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.indigo.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Icon(product.icon, size: 80, color: Colors.white),
                ),
                const SizedBox(height: 40),
                // Nama produk
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                // Harga produk
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.cyan.shade400, Colors.cyan.shade600],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.cyan.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    formatHarga(product.price),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 60),
                // Tombol kembali
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.indigo.shade400, Colors.indigo.shade700],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.indigo.withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 18,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    icon: const Icon(
                      Icons.arrow_back,
                      size: 24,
                      color: Colors.white,
                    ),
                    label: const Text(
                      'Kembali',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// REUSABLE WIDGETS/COMPONENTS
// ============================================================================

/// CategoryCard: Widget kartu kategori dengan icon dan label
///
/// Fungsi:
/// - Menampilkan icon kategori
/// - Menampilkan nama kategori
/// - Memberikan visual feedback saat ditekan (onTap)
class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryCard({super.key, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.indigo.shade400,
              Colors.indigo.shade600,
              Colors.cyan.shade700,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.indigo.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(category.icon, size: 80, color: Colors.white),
                const SizedBox(height: 16),
                Text(
                  category.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ProductCard: Widget kartu produk dengan icon, nama, dan harga
///
/// Fungsi:
/// - Menampilkan icon produk
/// - Menampilkan nama produk
/// - Menampilkan harga produk dalam format Rupiah
/// - Memberikan navigasi ke detail produk saat ditekan
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, Colors.grey.shade50],
            ),
            border: Border.all(color: Colors.indigo.shade100, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.indigo.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Icon produk
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.indigo.shade300,
                            Colors.cyan.shade400,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(product.icon, size: 45, color: Colors.white),
                    ),
                    // Nama produk
                    Text(
                      product.name,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                    // Harga produk
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.cyan.shade400, Colors.cyan.shade500],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        formatHarga(product.price),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
