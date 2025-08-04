// lib/models/cart.dart
import 'package:flutter/material.dart';
import '../models/product.dart';

// Sepetteki her bir ürünü temsil eden model
class CartItem {
  final Product product; // Ürünün kendisi (artık özelleştirme bilgileri içeriyor)
  int quantity;         // Sepetteki miktarı

  CartItem({required this.product, this.quantity = 1});

  String get formattedPrice => (product.price * quantity).toStringAsFixed(2);
}

// Sepetin tüm durumunu yöneten sağlayıcı sınıfı
class CartProvider with ChangeNotifier {
  // Map'in key'i ürünün *özelleştirilmiş* ID'si olmalı
  // Eğer aynı ürün farklı özelleştirmelerle eklenirse ayrı öğeler olurlar
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {..._items};

  int get itemCount {
    int count = 0;
    _items.forEach((key, cartItem) {
      count += cartItem.quantity;
    });
    return count;
  }

  double get totalPrice {
    double total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.product.price * cartItem.quantity;
    });
    return total;
  }

  // addItem metodu artık özelleştirme bilgileri içeren Product alıyor
  void addItem(Product product) {
    // Özelleştirilmiş ürün için benzersiz bir anahtar oluşturun
    // Eğer aynı ID ve aynı özelleştirmelere sahip bir ürün varsa, miktarını artırın.
    // Şimdilik ProductDetailScreen'de ID'yi benzersiz hale getirdiğimiz için
    // her "Sepete Ekle" farklı bir ürün ekleyecektir.
    // Eğer aynı özelleştirmeli ürün tekrar eklenirse miktarını artırmak istiyorsanız,
    // burada Product'ın tüm özelleştirme alanlarını kontrol eden bir hashing veya eşitlik metodu yazmanız gerekir.
    // Şu anki basit ID oluşturma mantığı ile her eklenen özelleştirilmiş ürün yeni bir sepet öğesi olur.
    // Bu, müşterinin "3 normal sütlü latte, 1 laktozsuz latte" gibi sipariş vermesine olanak tanır.
    
    if (_items.containsKey(product.id)) {
      _items.update(
        product.id,
        (existingCartItem) => CartItem(
          product: existingCartItem.product,
          quantity: existingCartItem.quantity + 1,
        ),
      );
    } else {
      _items.putIfAbsent(
        product.id, // Ürünün ID'sini key olarak kullan
        () => CartItem(product: product, quantity: 1),
      );
    }
    notifyListeners();
  }

  // removeItem, increaseQuantity, decreaseQuantity, clearCart aynı kalıyor
  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void increaseQuantity(String productId) {
    if (_items.containsKey(productId)) {
      _items.update(
        productId,
        (existingCartItem) => CartItem(
          product: existingCartItem.product,
          quantity: existingCartItem.quantity + 1,
        ),
      );
      notifyListeners();
    }
  }

  void decreaseQuantity(String productId) {
    if (_items.containsKey(productId)) {
      if (_items[productId]!.quantity > 1) {
        _items.update(
          productId,
          (existingCartItem) => CartItem(
            product: existingCartItem.product,
            quantity: existingCartItem.quantity - 1,
          ),
        );
      } else {
        _items.remove(productId);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}