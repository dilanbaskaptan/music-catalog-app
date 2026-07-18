// Ürün verisini temsil eden model sınıfı.
// JSON verisiyle uygulama arasında köprü görevi görür.
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  // JSON (Map) verisinden bir Product nesnesi oluşturur.
  // Örn: yerel bir listedeki Map'i Product nesnesine çevirmek için kullanılır.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
    );
  }

  // Product nesnesini tekrar JSON (Map) formatına çevirir.
  // Örn: veriyi kaydetmek veya dışa aktarmak istediğimizde kullanılır.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
    };
  }
}
