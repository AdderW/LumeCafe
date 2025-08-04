import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart.dart'; // CartProvider'ı import edin

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // CartProvider'ı dinliyoruz, böylece sepetteki değişiklikler UI'ya yansır.
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sepetim'),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: cart.items.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_cart_outlined, size: 80, color: Theme.of(context).primaryColor.withOpacity(0.5)),
                        const SizedBox(height: 16),
                        Text(
                          'Sepetinizde ürün bulunmamaktadır.',
                          style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final cartItem = cart.items.values.elementAt(index);
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                        color: Theme.of(context).cardTheme.color, // Tema rengini kullan
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.network(
                                  cartItem.product.imageUrl,
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.broken_image, size: 60),
                                ),
                              ),
                              const SizedBox(width: 12.0),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cartItem.product.name,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16.0,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                    Text(
                                      '${cartItem.product.price.toStringAsFixed(2)} TL',
                                      style: const TextStyle(fontSize: 14.0, color: Colors.black87),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle_outline),
                                    color: Theme.of(context).primaryColor,
                                    onPressed: () {
                                      cart.decreaseQuantity(cartItem.product.id);
                                    },
                                  ),
                                  Text(
                                    cartItem.quantity.toString(),
                                    style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline),
                                    color: Theme.of(context).primaryColor,
                                    onPressed: () {
                                      cart.increaseQuantity(cartItem.product.id);
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline),
                                    color: Colors.red,
                                    onPressed: () {
                                      cart.removeItem(cartItem.product.id);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('${cartItem.product.name} sepetten kaldırıldı.'),
                                          duration: const Duration(seconds: 1),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          // Toplam Fiyat ve Siparişi Tamamla Butonu
          if (cart.itemCount > 0)
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface, // Yüzey rengini kullan
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6.0,
                    offset: Offset(0, -3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Toplam:',
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      Text(
                        '${cart.totalPrice.toStringAsFixed(2)} TL',
                        style: const TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Sipariş onaylama mantığı burada olacak
                        cart.clearCart(); // Şimdilik sepeti temizleyelim
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Siparişiniz Alındı!'),
                            content: const Text('Siparişiniz başarıyla alınmıştır. En kısa sürede hazırlanacaktır.'),
                            actions: <Widget>[
                              TextButton(
                                child: Text('Tamam', style: TextStyle(color: Theme.of(context).primaryColor)),
                                onPressed: () {
                                  Navigator.of(ctx).pop();
                                  Navigator.of(context).pop(); // Sepet ekranından çıkış yap
                                },
                              ),
                            ],
                          ),
                        );
                      },
                      icon: const Icon(Icons.local_cafe), // veya Icons.payment
                      label: const Text('Siparişi Tamamla'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Theme.of(context).colorScheme.onPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        textStyle: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                      ),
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