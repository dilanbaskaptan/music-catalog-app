// Basit bir Flutter widget testi: ana sayfanın doğru şekilde
// yüklendiğini ve temel elemanların (başlık, arama çubuğu) göründüğünü doğrular.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mini_katalog_uygulamasi/main.dart';

void main() {
  testWidgets('Ana sayfa AppBar basligini ve arama cubugunu gosterir',
      (WidgetTester tester) async {
    // Uygulamayı oluşturup bir çerçeve (frame) tetikliyoruz.
    await tester.pumpWidget(const MyApp());
    // Ürün verisi assets/data/products.json dosyasından asenkron okunduğu için
    // yükleme tamamlanana kadar bekliyoruz.
    await tester.pumpAndSettle();

    // AppBar başlığının ekranda olduğunu doğrula.
    expect(find.text('Mini Catalog'), findsOneWidget);

    // Arama çubuğunun (TextField) ekranda bulunduğunu doğrula.
    expect(find.byType(TextField), findsOneWidget);
  });
}
