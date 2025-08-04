// lib/models/product.dart


class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;

  // Yeni eklenecek alanlar (opsiyonel)
  final String? milkOption;
  final String? sugarLevel;
  final String? notes;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.milkOption, // Yeni
    this.sugarLevel, // Yeni
    this.notes,      // Yeni
  });

  // Ürünün tam açıklamasını, özelleştirmelerle birlikte döndüren bir getter
  String get fullDescription {
    String desc = description;
    if (milkOption != null && milkOption!.isNotEmpty) {
      desc += '\nSüt: $milkOption';
    }
    if (sugarLevel != null && sugarLevel!.isNotEmpty) {
      desc += '\nŞeker: $sugarLevel';
    }
    if (notes != null && notes!.isNotEmpty) {
      desc += '\nNot: $notes';
    }
    return desc;
  }
}