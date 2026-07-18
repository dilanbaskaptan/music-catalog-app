import 'package:flutter/material.dart';
import '../models/product.dart';

// Basit bir öğretim projesi olduğu için sepeti, uygulama genelinde
// paylaşılan global bir liste olarak tutuyoruz (state management paketi kullanmıyoruz).
// Gerçek bir üründe bu Provider/Riverpod/Bloc gibi bir çözümle yönetilir.
List<Product> cartItems = [];

// Sepet sayfası: eklenen ürünleri listeler, çıkarmaya izin verir
// ve toplam tutarı hesaplar.
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Sepetten bir ürünü çıkarır ve ekranı günceller.
  void _removeFromCart(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  // Sepetteki tüm ürünlerin toplam fiyatını hesaplar.
  double get _totalPrice =>
      cartItems.fold(0.0, (total, product) => total + product.price);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: cartItems.isEmpty
          ? const Center(child: Text('Your cart is empty.'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final product = cartItems[index];
                      return ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 56,
                            height: 56,
                            color: Colors.white,
                            padding: const EdgeInsets.all(4),
                            child: Image.asset(
                              product.imageUrl,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        title: Text(product.name),
                        subtitle: Text('€${product.price.toStringAsFixed(2)}'),
                        // Sepetten çıkarma butonu.
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Remove from cart',
                          onPressed: () => _removeFromCart(index),
                        ),
                      );
                    },
                  ),
                ),
                // Alt kısımda toplam tutarı gösteren sabit bir bölüm.
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '€${_totalPrice.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
