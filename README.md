# Mini Catalog App (Mini Katalog Uygulaması)

Flutter ile geliştirilmiş, ekstra paket kullanmadan (yalnızca `material.dart`) hazırlanmış, müzik ekipmanları temalı basit bir mobil ürün katalog uygulaması. Eğitim amaçlı geliştirilmiştir; kod yorum satırları Türkçe, uygulama arayüzü İngilizcedir.

## Özellikler

- **Ana Sayfa**: `GridView.builder` ile 2 sütunlu ürün kartı listesi ve canlı arama çubuğu
- **Ürün Detay Sayfası**: Named route + `arguments` ile taşınan ürün bilgisiyle detay gösterimi, sepete ekleme
- **Sepet Sayfası**: Ürün ekleme/çıkarma, `setState` ile anlık güncelleme, toplam tutar hesaplama
- **Navigasyon**: Named routes (`/`, `/detail`, `/cart`) ile sayfalar arası geçiş
- **Tema**: Mavi/yeşil ağırlıklı özel renk paleti (Color Hunt'tan seçilmiştir)
- **Veri Kaynağı**: `assets/data/products.json` dosyasından `rootBundle` ile asenkron okunan, gerçek bir API kullanılmayan yerel (local) JSON verisi

## Proje Yapısı

```
lib/
  models/
    product.dart              # Product modeli (fromJson/toJson)
  data/
    product_data.dart         # assets/data/products.json dosyasını okuyup Product listesine çevirir
  screens/
    home_screen.dart          # Ana sayfa (grid + arama)
    product_detail_screen.dart# Ürün detay sayfası
    cart_screen.dart          # Sepet sayfası
  main.dart                   # Uygulama girişi, tema, named routes
assets/
  data/
    products.json             # 10 ürünlük katalog verisi
  images/
    *.png                     # Ürün görselleri (bkz. Görseller Hakkında)
```

## Kullanılan Flutter Sürümü

- Flutter 3.44.6 (stable channel)
- Dart 3.12.2

## Çalıştırma Adımları

1. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
2. Statik analiz ile kod kontrolü yapın (isteğe bağlı):
   ```bash
   flutter analyze
   ```
3. Uygulamayı bir emülatörde, fiziksel cihazda ya da tarayıcıda çalıştırın:
   ```bash
   flutter run
   ```
   Birden fazla cihaz/hedef bağlıysa `flutter devices` ile listeleyip `flutter run -d <device-id>` ile hedef seçebilirsiniz.

## Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Sepet |
|---|---|---|
| ![Home screen](screenshots/home_screen.png) | ![Product detail screen](screenshots/product_detail_screen.png) | ![Cart screen](screenshots/cart_screen.png) |

## Görseller Hakkında

`assets/images/` klasöründeki ürün görselleri **yapay zeka ile üretilmiştir**. Gerçek ürün fotoğrafı değildir, internetten indirilmemiştir ve herhangi bir markaya/satıcıya ait değildir. Görseller yalnızca eğitim amaçlı bu katalog uygulamasında örnek veri olarak kullanılmak üzere oluşturulmuştur; telif hakkı iddiası taşımaz.

## Notlar

- Uygulama gerçek bir API kullanmaz; tüm ürün verisi `assets/data/products.json` içinde tanımlıdır ve `lib/data/product_data.dart` tarafından okunur.
- Sepet verisi, öğretici basitlik amacıyla `cart_screen.dart` içinde global bir liste (`cartItems`) olarak tutulur; kalıcı depolama (ör. `shared_preferences`) veya state management paketi (Provider, Riverpod vb.) kullanılmamıştır.
- Fiyatlar Euro (€) cinsindendir.
