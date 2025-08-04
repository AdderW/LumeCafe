import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lume_cafe/screens/home_screen.dart';
import 'package:lume_cafe/models/cart.dart'; // CartProvider'ı import edin

// Özel Lume Cafe Renkleri
const Color lumePrimaryColor = Color(0xFF5C3B1E); // Koyu kahve tonu
const Color lumeAccentColor = Color(0xFFF5DCB4); // Açık kahve/krem tonu

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lume Cafe',
      theme: ThemeData(
        // 'primaryColorDark' yerine ColorScheme kullanıldı
        colorScheme: ColorScheme.light(
          primary: lumePrimaryColor,
          onPrimary: Colors.white,
          secondary: lumeAccentColor,
          onSecondary: Colors.black,
          background: Colors.white,
          surface: Colors.white,
          error: Colors.red,
        ),
        
        visualDensity: VisualDensity.adaptivePlatformDensity,
        
        appBarTheme: const AppBarTheme( // 'const' eklendi
          backgroundColor: lumePrimaryColor,
          foregroundColor: lumeAccentColor,
        ),

        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: lumePrimaryColor,
          unselectedItemColor: Colors.grey,
          backgroundColor: lumeAccentColor.withOpacity(0.4), 
        ),

        cardTheme: CardThemeData( // 'CardThemeData' kullanıldı
          color: lumeAccentColor.withOpacity(0.7), 
          elevation: 4.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        
        chipTheme: ChipThemeData(
          selectedColor: lumePrimaryColor,
          labelStyle: TextStyle(
            color: lumeAccentColor,
          ),
          secondaryLabelStyle: TextStyle(
            color: lumePrimaryColor,
          ),
          backgroundColor: Colors.grey[200],
        ),
        
        textTheme: const TextTheme( // 'const' eklendi
          bodyLarge: TextStyle(color: Colors.black87),
          bodyMedium: TextStyle(color: Colors.black87),
        ),
      ),
      home: const HomeScreen(), // 'const' eklendi
    );
  }
}