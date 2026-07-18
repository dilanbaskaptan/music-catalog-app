import 'package:flutter/material.dart';
import '../data/product_data.dart';
import '../models/product.dart';

// Uygulamanın ana ekranı: ürünleri kart şeklinde grid (ızgara) düzeninde listeler
// ve isme göre filtreleme yapan bir arama çubuğu içerir.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Arama kutusunun mevcut metnini kontrol etmek için kullanılır.
  final TextEditingController _searchController = TextEditingController();

  // JSON dosyasından okunan tüm ürünler (arama filtresinden bağımsız, orijinal liste).
  List<Product> _allProducts = [];

  // Ekranda gösterilecek filtrelenmiş ürün listesi.
  List<Product> _filteredProducts = [];

  // assets/data/products.json okuma işleminin durumunu tutan Future.
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = loadProducts();
  }

  @override
  void dispose() {
    // Controller'ı bellekte gereksiz yere tutmamak için kapatıyoruz.
    _searchController.dispose();
    super.dispose();
  }

  // Arama kutusuna her karakter girildiğinde çağrılır.
  // Ürün adında arama metnini içerenleri filtreler.
  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredProducts = _allProducts;
      } else {
        _filteredProducts = _allProducts
            .where((product) =>
                product.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Catalog'),
        actions: [
          // Sepet ekranına gitmek için AppBar'daki sepet ikonu.
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            tooltip: 'Cart',
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Arama çubuğu
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: colorScheme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // Ürünlerin listelendiği grid alanı: JSON verisi FutureBuilder ile okunur.
          Expanded(
            child: FutureBuilder<List<Product>>(
              future: _productsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text('Failed to load products.'));
                }

                // Veri ilk kez geldiğinde listeleri doldur (sadece bir kez).
                if (_allProducts.isEmpty) {
                  _allProducts = snapshot.data!;
                  _filteredProducts = _allProducts;
                }

                if (_filteredProducts.isEmpty) {
                  return const Center(child: Text('No products found.'));
                }

                return GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  // 2 sütunlu bir ızgara düzeni oluşturuyoruz.
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),
                  itemCount: _filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = _filteredProducts[index];
                    return _ProductCard(product: product);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Grid içinde gösterilen tek bir ürün kartı.
// Tıklandığında ürün detay sayfasına yönlendirir.
class _ProductCard extends StatelessWidget {
  final Product product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          // Named route + arguments kullanarak ürün detay sayfasına geçiş.
          Navigator.pushNamed(
            context,
            '/detail',
            arguments: product,
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              // Yerel (asset) ürün görseli.
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(8),
                child: Image.asset(
                  product.imageUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
              child: Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Text(
                '€${product.price.toStringAsFixed(2)}',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
