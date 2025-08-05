import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lume_cafe/screens/home_screen.dart';
import 'package:lume_cafe/models/cart.dart';

// Özel Lume Cafe Renkleri
const Color lumePrimaryColor = Color(0xFF5C3B1E);
const Color lumeAccentColor = Color(0xFFF5DCB4);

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
      debugShowCheckedModeBanner: false, // Bu satırı ekleyin
      theme: ThemeData(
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
        appBarTheme: const AppBarTheme(
          backgroundColor: lumePrimaryColor,
          foregroundColor: lumeAccentColor,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: lumePrimaryColor,
          unselectedItemColor: Colors.grey,
          backgroundColor: lumeAccentColor.withOpacity(0.4),
        ),
        cardTheme: CardThemeData(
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
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.black87),
          bodyMedium: TextStyle(color: Colors.black87),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
