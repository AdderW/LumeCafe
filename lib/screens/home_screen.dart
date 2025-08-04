// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Provider'ı import edin
import 'package:badges/badges.dart' as badges; // badge paketi için import
import '../models/cart.dart'; // CartProvider'ı import edin
import '../screens/menu_screen.dart';
import '../screens/chatbot_screen.dart';
import '../screens/cart_screen.dart'; // CartScreen'i import edin



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    MenuScreen(),
    ChatbotScreen(),
    // Buraya diğer ekranları ekleyebilirsiniz (örneğin Konum, Hakkımızda vb.)
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // CartProvider'daki itemCount'u dinliyoruz
    final cartItemCount = Provider.of<CartProvider>(context).itemCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lume Cafe'),
        centerTitle: true,
        actions: <Widget>[
          // Sepet İkonu ve Ürün Sayısı Rozeti
          badges.Badge( // badges.Badge'i kullanıyoruz
            showBadge: cartItemCount > 0, // Sepette ürün varsa rozeti göster
            badgeContent: Text(
              cartItemCount.toString(),
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
            badgeStyle: badges.BadgeStyle( // BadgeStyle'ı güncelledik
              badgeColor: Theme.of(context).colorScheme.secondary, // Vurgu renginizi kullanın
              padding: const EdgeInsets.all(6),
            ),
            position: badges.BadgePosition.topEnd(top: 0, end: 3), // Konumu ayarla
            child: IconButton(
              icon: const Icon(Icons.shopping_cart),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (ctx) => const CartScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 8), // Biraz boşluk bırakalım
        ],
      ),
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Menü',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chatbot',
          ),
          // Diğer navigasyon öğeleri
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}