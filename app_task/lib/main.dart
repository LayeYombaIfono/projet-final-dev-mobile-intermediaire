import 'package:app_task/pages/auth/login.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      theme: ThemeData(
        // Couleurs principales basées sur le wireframe
        primarySwatch: Colors.teal,
        primaryColor: const Color(0xFF094C56), // Vert foncé pour connexion
        scaffoldBackgroundColor: const Color(0xFFF9F9F9), // Gris très clair
        
        // Configuration de la police Ubuntu
        fontFamily: 'Ubuntu',
        
        // Couleurs personnalisées
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF094C56),
          primary: const Color(0xFF094C56), // Vert foncé pour connexion
          secondary: const Color(0xFF8BA7AD), // Couleur pour inscription
          surface: Colors.white,
          // ignore: deprecated_member_use
          background: const Color(0xFFF9F9F9), // Gris très clair
          error: const Color(0xFFE57373),
        ),
        
        // Style des boutons
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF094C56), // Couleur par défaut (connexion)
            foregroundColor: Colors.white,
            textStyle: const TextStyle(
              fontFamily: 'Ubuntu',
              fontWeight: FontWeight.bold,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
          ),
        ),
        
        // Style des champs de texte
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF094C56), width: 2),
          ),
          labelStyle: const TextStyle(
            fontFamily: 'Ubuntu',
            color: Colors.grey,
          ),
          hintStyle: const TextStyle(
            fontFamily: 'Ubuntu',
            color: Colors.grey,
          ),
        ),
        
        // Style de l'AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF094C56),
          foregroundColor: Colors.white,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontFamily: 'Ubuntu',
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
          iconTheme: IconThemeData(
            color: Color(0xFF0A545F), // Couleur des icônes
          ),
        ),
        
        // Style des cartes
        cardTheme: CardThemeData(
          color: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        
        // Style du texte général
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontFamily: 'Ubuntu',
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          headlineMedium: TextStyle(
            fontFamily: 'Ubuntu',
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          titleLarge: TextStyle(
            fontFamily: 'Ubuntu',
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          titleMedium: TextStyle(
            fontFamily: 'Ubuntu',
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          bodyLarge: TextStyle(
            fontFamily: 'Ubuntu',
            color: Colors.black87,
          ),
          bodyMedium: TextStyle(
            fontFamily: 'Ubuntu',
            color: Colors.black87,
          ),
        ),
      ),
      home: const Login(),
    );
  }
}
