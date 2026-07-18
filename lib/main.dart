import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';

void main() {
  runApp(const MyApp());
}

// Uygulamanın kök widget'ı.
// Named routes (isimlendirilmiş rotalar) ve genel tema burada tanımlanır.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Color Hunt paletinden seçilen mavi/yeşil ağırlıklı renkler.
    const primaryColor = Color(0xFF09637E); // koyu lacivert-teal
    const secondaryColor = Color(0xFF088395); // teal
    const tertiaryColor = Color(0xFF7AB2B2); // yeşilimsi mavi
    const backgroundColor = Color(0xFFEBF4F6); // açık mavi-beyaz

    return MaterialApp(
      title: 'Mini Catalog App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          primary: primaryColor,
          secondary: secondaryColor,
          tertiary: tertiaryColor,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: secondaryColor,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ),
      // Uygulamanın başlangıç rotası.
      initialRoute: '/',
      // Named routes: sayfalar arasında isimle geçiş yapmamızı sağlar.
      // Böylece Navigator.pushNamed(context, '/cart') gibi çağrılar kullanılabilir.
      routes: {
        '/': (context) => const HomeScreen(),
        '/detail': (context) => const ProductDetailScreen(),
        '/cart': (context) => const CartScreen(),
      },
    );
  }
}
