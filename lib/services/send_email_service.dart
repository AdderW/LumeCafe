// lib/services/send_email_service.dart
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'package:flutter/foundation.dart'; // debugPrint için

// GÜVENLİK UYARISI: Bu yöntem, hassas kimlik bilgilerini doğrudan istemci tarafı kodunda saklar.
// Bu, güvenlik riski taşır ve üretim uygulamaları için önerilmez.
// Profesyonel uygulamalar için, e-posta gönderme işlemini güvenli bir arka uçta (server-side) yapmalısınız.

class EmailService {
  static Future<bool> sendOrderConfirmationEmail({
    required String ownerEmail,
    required String ownerEmailPassword, // Uygulama Şifresi veya E-posta Şifresi
    required String customerName,
    required String customerEmail, // Bu email işletme sahibine gidecek mailin içinde müşteriye ait bilgi olarak geçecek
    required String customerPhone,
    required String deliveryAddress,
    required List<Map<String, dynamic>> items,
    required double totalAmount,
    String? notes,
    required String orderId,
  }) async {
    // smtpServer tanımı burada, sınıfın içinde değil, fonksiyonun içinde olmalı
    final smtpServer = gmail(ownerEmail, ownerEmailPassword);

    // E-posta içeriği (HTML formatında)
    String emailContent = '''
      <h1>Yeni Sipariş Bildirimi - Lume Cafe</h1>
      <p>Merhaba Uygulama Sahibi,</p>
      <p>Yeni bir siparişiniz var! Detaylar aşağıdadır:</p>
      <hr>
      <h2>Sipariş ID: ${orderId}</h2>
      <p><strong>Müşteri Adı:</strong> ${customerName}</p>
      <p><strong>Müşteri E-posta:</strong> ${customerEmail}</p>
      <p><strong>Müşteri Telefon:</strong> ${customerPhone}</p>
      <p><strong>Teslimat Adresi:</strong> ${deliveryAddress}</p>
      <h3>Ürünler:</h3>
      <ul>
        ${items.map((item) => '<li>${item['name']} (${item['quantity']} adet) - ${item['price']?.toFixed(2) ?? 'N/A'} TL</li>').join('')}
      </ul>
      <p><strong>Toplam Tutar: ${totalAmount.toFixed(2)} TL</strong></p>
      <p><strong>Sipariş Notları:</strong> ${notes ?? 'Yok'}</p>
      <hr>
      <p>Bu siparişinizi en kısa sürede işleme alınız.</p>
      <p>Otomatik Sistem</p>
    ''';

    final message = Message()
      ..from = Address(ownerEmail, 'Lume Cafe Sipariş Bildirimi')
      ..to = [Address(ownerEmail)] // E-postayı kendi adresinize göndereceksiniz.
      ..subject = 'Yeni Sipariş Alındı! - Lume Cafe Sipariş ID: $orderId'
      ..html = emailContent;

    try {
      final sendReport = await send(message, smtpServer);
      debugPrint('E-posta gönderildi. Durum: ${sendReport.toString()}');
      return true; // Başarı durumunda true döndür
    } on MailerException catch (e) {
      debugPrint('E-posta gönderme hatası: ${e.message}');
      for (var p in e.problems) {
        debugPrint('Problem: ${p.code}: ${p.msg}');
      }
      return false; // Hata durumunda false döndür
    } catch (e) {
      debugPrint('Bilinmeyen bir hata oluştu: $e');
      return false; // Diğer hata durumlarında false döndür
    }
  }
}

// Double değerleri için yardımcı uzantı (eğer toFixed hatası alıyorsanız)
extension DoubleExtension on double {
  String toFixed(int fractionDigits) {
    return toStringAsFixed(fractionDigits);
  }
}