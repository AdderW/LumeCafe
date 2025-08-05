// lib/screens/cart_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Sepet yönetimi için Provider kullanıyorsanız
import '../models/order.dart'; // Order modelinizi import edin
import '../models/cart.dart'; // Cart modelinizi import edin (eğer varsa)
import '../services/send_email_service.dart'; // Yeni e-posta servisimizi import edin

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Bu metod, sipariş tamamlama butonuna basıldığında çalışır
  Future<void> _completeOrder() async {
    // 1. Kullanıcıya bir yükleniyor göstergesi göster
    showDialog(
      context: context,
      barrierDismissible: false, // Kullanıcının diyaloğu kapatmasını engelle
      builder: (BuildContext context) {
        return const Center(child: CircularProgressIndicator());
      },
    );

    try {
      // 2. Sepet verilerini ve müşteri bilgilerini al
      // Bu kısım sizin uygulamanızdaki sepet ve müşteri bilgilerini nasıl aldığınıza göre değişir.
      // Örnek olarak sabit veriler kullanılmıştır.
      // Gerçek uygulamada: CartProvider'dan veya bir formdan alınır.

      // Örnek sepet öğeleri (kendi Cart modelinize göre uyarlayın)
      final cart = Provider.of<Cart>(context, listen: false); // Eğer Provider kullanıyorsanız

      final List<Map<String, dynamic>> itemsForEmail = cart.items.values.map((cartItem) {
        return {
          'name': cartItem.title,
          'quantity': cartItem.quantity,
          'price': cartItem.price,
        };
      }).toList();

      final double totalAmount = cart.totalAmount;

      // Müşteri bilgileri (gerçek uygulamada bir formdan veya kullanıcı profilinden alınır)
      final String customerName = 'Burak Arda'; // Örnek müşteri adı
      final String customerEmail = 'deneme@example.com'; // Müşterinin e-posta adresi (bu mailde işletme sahibine gönderilecek)
      final String customerPhone = '5321234567'; // Örnek telefon numarası
      final String deliveryAddress = 'Örnek Cad. No: 123, Örnek Mah., Bursa'; // Örnek teslimat adresi
      final String orderNotes = 'Lütfen kapıya bırakın.'; // Örnek sipariş notu

      final String orderId = 'ORD-${DateTime.now().millisecondsSinceEpoch}'; // Benzersiz sipariş ID'si

      // Order modelini oluştur
      final newOrder = Order(
        id: orderId,
        customerName: customerName,
        customerEmail: customerEmail,
        customerPhone: customerPhone,
        deliveryAddress: deliveryAddress,
        items: itemsForEmail,
        totalAmount: totalAmount,
        notes: orderNotes,
      );

      // 3. E-posta gönderme servisini çağır
      bool emailSent = await EmailService.sendOrderConfirmationEmail(
        ownerEmail: 'bb.burak.bb2004@gmail.com', // <-- KENDİ E-POSTA ADRESİNİZİ BURAYA GİRİN
        ownerEmailPassword: 'ggjz vqbc svft ftwk', // <-- KOPYALADIĞINIZ UYGULAMA ŞİFRESİNİ BURAYA GİRİN
        customerName: newOrder.customerName,
        customerEmail: newOrder.customerEmail,
        customerPhone: newOrder.customerPhone,
        deliveryAddress: newOrder.deliveryAddress,
        items: newOrder.items,
        totalAmount: newOrder.totalAmount,
        notes: newOrder.notes,
        orderId: newOrder.id,
      );

      // Yükleniyor göstergesini kapat
      if (mounted) {
        Navigator.of(context).pop();
      }

      // 4. Sonuçları kullanıcıya bildir
      if (emailSent) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Siparişiniz alındı, işletmeye bildirim gönderildi!')),
          );
          cart.clearCart(); // Sepeti temizle (eğer provider kullanıyorsanız)
          // Opsiyonel: Sipariş onay ekranına yönlendir
          // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (ctx) => OrderConfirmationScreen(order: newOrder)));
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Sipariş alındı ancak bildirim gönderilirken bir sorun oluştu. Lütfen tekrar deneyin.')),
          );
        }
      }
    } catch (error) {
      // Herhangi bir beklenmedik hata durumunda
      debugPrint('Sipariş tamamlama sırasında bir hata oluştu: $error');
      if (mounted) {
        Navigator.of(context).pop(); // Yükleniyor göstergesini kapat
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Bir hata oluştu: ${error.toString()}.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Cart modelini dinle (eğer Provider kullanıyorsanız)
    final cart = Provider.of<Cart>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sepetim'),
      ),
      body: Column(
        children: <Widget>[
          // Sepet özeti veya ürün listesi burada gösterilebilir
          Card(
            margin: const EdgeInsets.all(15),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  const Text(
                    'Toplam',
                    style: TextStyle(fontSize: 20),
                  ),
                  const Spacer(),
                  Chip(
                    label: Text(
                      '${cart.totalAmount.toStringAsFixed(2)} TL', // Toplam tutarı göster
                      style: TextStyle(
                        color: Theme.of(context).primaryTextTheme.titleLarge?.color,
                      ),
                    ),
                    backgroundColor: Theme.of(context).primaryColor,
                  ),
                  // "Siparişi Onayla" butonu
                  TextButton(
                    onPressed: (cart.totalAmount <= 0) // Sepet boşsa butonu devre dışı bırak
                        ? null
                        : _completeOrder, // Siparişi tamamla fonksiyonunu çağır
                    child: const Text('Siparişi Onayla'),
                    // Stil ayarlamaları
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (ctx, i) {
                final cartItem = cart.items.values.toList()[i];
                final productId = cart.items.keys.toList()[i];
                return Dismissible(
                  key: ValueKey(productId), // Öğeyi benzersiz tanımlamak için anahtar
                  background: Container(
                    color: Theme.of(context).colorScheme.error,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    margin: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 4,
                    ),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  direction: DismissDirection.endToStart, // Sadece sağdan sola kaydırma
                  onDismissed: (direction) {
                    // Kaydırıldığında sepetten ürünü çıkar
                    cart.removeItem(productId);
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 4,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: FittedBox(
                              child: Text('${cartItem.price}'),
                            ),
                          ),
                        ),
                        title: Text(cartItem.title),
                        subtitle: Text(
                          'Toplam: ${(cartItem.price * cartItem.quantity).toStringAsFixed(2)} TL',
                        ),
                        trailing: Text('${cartItem.quantity} x'),
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}