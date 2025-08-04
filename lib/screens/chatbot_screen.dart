// lib/screens/chatbot_screen.dart
import 'package:flutter/material.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _textController = TextEditingController();
  final List<Map<String, String>> _messages = []; // 'sender': 'user'/'bot', 'message': '...'

  void _handleSubmitted(String text) {
    _textController.clear();
    setState(() {
      _messages.add({'sender': 'user', 'message': text});
    });
    _generateBotResponse(text);
  }

  void _generateBotResponse(String userMessage) {
    String botResponse = 'Üzgünüm, sorunuzu anlayamadım. Size nasıl yardımcı olabilirim?'; // Varsayılan yanıt
    String lower = userMessage.toLowerCase(); // Kullanıcının mesajını küçük harfe çevir

    if (lower.contains("kahve")) {
      botResponse = "Filtre kahvemiz 145 TL, latte 150 TL.";
    } else if (lower.contains("açık mısınız") || lower.contains("saat") || lower.contains("çalışma saat")) {
      // "çalışma saat" kelimesini de içerdiği için bu koşulu birleştirdim
      botResponse = "Kafemiz her gün 09:00 - 23:00 arası açıktır.";
    } else if (lower.contains("rezervasyon")) {
      botResponse = "Rezervasyon için 0555 123 45 67 numarasını arayabilirsiniz.";
    } else if (lower.contains("wifi") || lower.contains("wi-fi")) { // Wi-Fi veya wifi
      botResponse = "Evet, ücretsiz Wi-Fi hizmetimiz vardır. Lume Cafe🛜 Şifre: LUME2025.";
    } else if (lower.contains("menü")) {
      botResponse = "Menümüzü yukarıdaki sekmelerden görebilirsiniz: Soğuk Kahveler, Sıcak Kahveler, Tatlılar..";
    } else if (lower.contains("konum") || lower.contains("nerede")) {
      // Konum ve nerede'yi birleştirdim
      botResponse = "Adresimiz: Özlüce Bulvarı No:42, Nilüfer, Bursa..";
    } else if (lower.contains("tuvalet") || lower.contains("lavabo")) {
      botResponse = "Tuvaletimiz içeride, arka bölümde yer almaktadır..";
    } else if (lower.contains("cheesecake")) {
      botResponse = "Cheesecake tatlı menümüzde yer alıyor ve fiyatı 160 TL.";
    } else if (lower.contains("kahvaltı")) {
      botResponse = "Şu anda kahvaltı menümüz bulunmamaktadır, sadece kahve ve tatlı servisi yapıyoruz..";
    } else if (lower.contains("içecek")) {
      botResponse = "Soğuk ve sıcak kahve çeşitlerimiz için yukarıdaki menüyü inceleyebilirsiniz..";
    } else if (lower.contains("öğrenci indirimi")) {
      botResponse = "Evet, öğrencilere özel %10 indirimimiz mevcuttur. Öğrenci kartınızı göstermeniz yeterli.";
    } else if (lower.contains("kredi kartı") || lower.contains("nakit")) {
      // Kredi kartı ve nakit'i birleştirdim
      botResponse = "Evet, kredi kartı ve nakit ödeme kabul ediyoruz..";
    } else if (lower.contains("tatlı öner")) {
      botResponse = "Cheesecake ve tiramisu çok seviliyor, denemenizi öneririz!.";
    } else if (lower.contains("tatlı çeşitleri") || lower.contains("tatlı")) {
      // Tatlı çeşitleri ve tatlı'yı birleştirdim (daha spesifik olan "tatlı öner" yukarıda olmalı)
      botResponse = "Tatlı menümüzde cheesecake (160 TL), tiramisu (155 TL), brownie (150 TL) var. Ayrıca birçok seçenek var!";
    } else if (lower.contains("vegan")) {
      botResponse = "Şu anda vegan seçeneklerimiz sınırlı, ancak yakında menümüze eklenecek..";
    } else if (lower.contains("kalabalık") || lower.contains("yoğun") || lower.contains("yoğunluk")) {
      // Kalabalık, yoğun ve yoğunluk'u birleştirdim
      botResponse = "Yoğunluk saatlerimiz genellikle 18:00-21:00 arasıdır. Daha sakin bir ortam için sabah saatlerini tercih edebilirsiniz..";
    } else if (lower.contains("avm") || lower.contains("alışveriş")) {
      botResponse = "Yakınımızda birkaç butik mağaza ve bir alışveriş merkezi bulunuyor..";
    } else if (lower.contains("tatil")) {
      botResponse = "Resmi tatillerde açık olup olmadığımızı öğrenmek için lütfen Instagram sayfamızı kontrol edin: @lumecafe.";
    } else if (lower.contains("instagram") || lower.contains("insta") || lower.contains("ig") || lower.contains("sosyal medya")) {
      // Sosyal medya ile ilgili tüm anahtar kelimeleri birleştirdim
      botResponse = "Instagram hesabımız: @lumecafe — takip etmeyi unutmayın 😊.";
    } else if (lower.contains("iyi akşamlar")) {
      botResponse = "İyi akşamlar! Lume Cafe'de sizi ağırlamaktan mutluluk duyarız.";
    } else if (lower.contains("en çok satan tatlı")) {
      botResponse = "En çok tercih edilen tatlılarımız cheesecake ve tiramisudur.";
    } else if (lower.contains("kahve çeşitleri")) {
      botResponse = "Kahve çeşitlerimiz arasında filtre kahve, espresso, latte, mocha ve daha fazlası var.";
    } else if (lower.contains("park yeri") || lower.contains("otopark")) { // Otopark kelimesini de ekledim
      botResponse = "Mekanın önünde ücretsiz park yeri bulunmaktadır.";
    } else if (lower.contains("çalışan sayısı")) {
      botResponse = "Kafemizde 10 kişilik güler yüzlü bir ekip çalışmaktadır.";
    } else if (lower.contains("müzik")) {
      botResponse = "Arka planda yumuşak caz ve klasik müzikler çalıyor.";
    } else if (lower.contains("evcil hayvan")) {
      botResponse = "Evcil hayvan dostu bir kafeyiz, dış mekanda evcil hayvan kabul ediyoruz.";
    } else if (lower.contains("doğum günü")) {
      botResponse = "Doğum günü kutlamaları için önceden rezervasyon yapabilirsiniz.";
    } else if (lower.contains("kahve workshop")) {
      botResponse = "Yakında kahve workshopları düzenleyeceğiz, takipte kalın!";
    } else if (lower.contains("özel sipariş")) {
      botResponse = "Özel siparişler için lütfen telefonla veya Instagram'dan bize ulaşın.";
    } else if (lower.contains("görüş")) {
      botResponse = "Misafirlerimizin görüşleri bizim için çok önemli, Instagram sayfamızdan yorumları okuyabilirsiniz.";
    } else if (lower.contains("hizmetler")) {
      botResponse = "Kafe olarak kahve, tatlı, ücretsiz wifi ve samimi bir ortam sunuyoruz.";
    } else if (lower.contains("rezervasyon iptal")) {
      botResponse = "Rezervasyon iptali için lütfen bizi arayın: 0555 123 45 67.";
    } else if (lower.contains("iş başvurusu")) {
      botResponse = "İş başvuruları için info@lumecafe.com adresine mail atabilirsiniz.";
    } else if (lower.contains("engelli erişimi")) {
      botResponse = "Kafemiz engelli erişimine uygundur, rahatça gelebilirsiniz.";
    } else if (lower.contains("çalışma ortamı")) {
      botResponse = "Sessiz ve rahat çalışma ortamı sunuyoruz, wifi de ücretsiz.";
    } else if (lower.contains("misafir ağırlama")) {
      botResponse = "Toplu misafir ağırlama için önceden haber verirseniz hazırlık yaparız.";
    } else if (lower.contains("günaydın") || lower.contains("merhaba") || lower.contains("selam") || lower.contains("iyi günler") || lower.contains("selamlar")) {
      // Selamlaşmaları birleştirdim
      botResponse = "Merhaba! Güzel bir kahveyle harika bir gün sizi bekliyor!";
    } else if (lower.contains("nasılsın")) {
      botResponse = "Çok teşekkür ederim size hizmet etmek için buradayım, siz nasılsınız?";
    } else if (lower.contains("boy") || lower.contains("orta boy") || lower.contains("küçük boy") || lower.contains("büyük boy")) {
      botResponse = "Kahvelerimizi özenle belirlediğimiz tek boyda sunuyoruz. Böylece her fincanda aynı lezzeti garanti ediyoruz ☕";
    } else if (lower.contains("laktozlu") || lower.contains("laktozsuz") || lower.contains("laktoslu") || lower.contains("laktossuz")) {
      botResponse = "Laktozsuz süt seçeneklerimiz mevcuttur. Sipariş verirken belirtebilirsiniz."; // Buradaki yanıtı güncelledim
    } else if (lower.contains("kampanya")) {
      botResponse = "Şu anda 2 tatlı sipariş eden müşterilerimize bir soğuk içeceği bizden hediye!";
    }

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _messages.add({'sender': 'bot', 'message': botResponse});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lume Cafe Chatbot'),
      ),
      body: Column(
        children: <Widget>[
          Flexible(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              reverse: true, // En yeni mesaj en altta olsun
              itemBuilder: (_, int index) {
                final message = _messages[index];
                final bool isUser = message['sender'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4.0),
                    padding: const EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.brown[100] : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Text(
                      message['message']!,
                      style: TextStyle(
                        color: isUser ? Colors.brown[900] : Colors.black87,
                      ),
                    ),
                  ),
                );
              },
              itemCount: _messages.length,
            ),
          ),
          const Divider(height: 1.0),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
            ),
            child: _buildTextComposer(),
          ),
        ],
      ),
    );
  }

  Widget _buildTextComposer() {
    return IconTheme(
      data: IconThemeData(color: Theme.of(context).colorScheme.secondary),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          children: <Widget>[
            Flexible(
              child: TextField(
                controller: _textController,
                onSubmitted: _handleSubmitted,
                decoration: const InputDecoration.collapsed(hintText: 'Mesajınızı yazın...'),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: () => _handleSubmitted(_textController.text),
            ),
          ],
        ),
      ),
    );
  }
}