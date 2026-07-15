import 'package:flutter/material.dart';

// Classe abstraite contenant les thèmes personnalisés de l'application
abstract class ThemePerso {
  // Thème utilisé en mode clair
  static final modeclair = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple, // Couleur de base utilisée pour générer la palette
      primary: Colors.pink, // Couleur principale de l'application
      secondary: Colors.pink.shade800, // Couleur secondaire de l'application
      tertiary: Colors.amber, // Couleur tertiaire de l'application
      error: Colors.red, // Couleur pour les messages d'erreur
    ),
    useMaterial3: true, // Utilise le design Material 3 pour les composants de l'application
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.green, // Couleur de fond de la barre d'application
      foregroundColor: Colors.white, // Couleur du texte et des icônes dans la barre d'application
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 20, // Taille de la police pour les titres principaux
        fontWeight: FontWeight.bold, // Poids de la police pour les titres principaux
        color: Colors.black, // Couleur du texte pour les titres principaux
      ),
      titleMedium: TextStyle(
        fontSize: 20, // Taille de la police pour les titres secondaires
        fontWeight: FontWeight.w600, // Poids de la police pour les titres secondaires
        color: Colors.black87, // Couleur du texte pour les titres secondaires
      ),
      titleSmall: TextStyle(
        fontSize: 16, // Taille de la police pour les titres tertiaires
        fontWeight: FontWeight.w500, // Poids de la police pour les titres tertiaires
        color: Colors.black54, // Couleur du texte pour les titres tertiaires
      ),
      headlineLarge: TextStyle(
        fontSize: 26, // Taille de la police pour les en-têtes principaux
        fontWeight: FontWeight.bold, // Poids de la police pour les en-têtes principaux
        color: Colors.black, // Couleur du texte pour les en-têtes principaux
      ),
      headlineMedium: TextStyle(
        fontSize: 22, // Taille de la police pour les en-têtes secondaires
        fontWeight: FontWeight.w600, // Poids de la police pour les en-têtes secondaires
        color: Colors.black87, // Couleur du texte pour les en-têtes secondaires
      ),
      headlineSmall: TextStyle(
        fontSize: 18, // Taille de la police pour les en-têtes tertiaires
        fontWeight: FontWeight.w500, // Poids de la police pour les en-têtes tertiaires
        color: Colors.black54, // Couleur du texte pour les en-têtes tertiaires
      ),
      bodyLarge: TextStyle(
        fontSize: 20, // Taille de la police pour le texte principal
        fontWeight: FontWeight.normal, // Poids de la police pour le texte principal
        color: Colors.black, // Couleur du texte pour le texte principal
      ),
      bodyMedium: TextStyle(
        fontSize: 16, // Taille de la police pour le texte secondaire
        fontWeight: FontWeight.normal, // Poids de la police pour le texte secondaire
        color: Colors.black87, // Couleur du texte pour le texte secondaire
      ),
      bodySmall: TextStyle(
        fontSize: 12, // Taille de la police pour le texte tertiaire
        fontWeight: FontWeight.normal, // Poids de la police pour le texte tertiaire
        color: Colors.black54, // Couleur du texte pour le texte tertiaire
      ),
    ),
  ); // fin modeclair

  // Thème utilisé en mode sombre
  static final modeSombre = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple, // Couleur de base utilisée pour générer la palette
      brightness: Brightness.dark, // Indique qu'on génère une palette adaptée au mode sombre
      primary: Colors.pink, // Couleur principale de l'application
      secondary: Colors.pink.shade800, // Couleur secondaire de l'application
      tertiary: Colors.amber, // Couleur tertiaire de l'application
      error: Colors.red, // Couleur pour les messages d'erreur
    ),
    useMaterial3: true, // Utilise le design Material 3 pour les composants de l'application
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.green, // Couleur de fond de la barre d'application
      foregroundColor: Colors.white, // Couleur du texte et des icônes dans la barre d'application
      centerTitle: true, // Centre le titre dans la barre d'application
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 24, // Taille de la police pour les titres principaux
        fontWeight: FontWeight.bold, // Poids de la police pour les titres principaux
        color: Colors.white, // Couleur du texte pour les titres principaux
      ),
      titleMedium: TextStyle(
        fontSize: 20, // Taille de la police pour les titres secondaires
        fontWeight: FontWeight.w600, // Poids de la police pour les titres secondaires
        color: Colors.white70, // Couleur du texte pour les titres secondaires
      ),
      titleSmall: TextStyle(
        fontSize: 16, // Taille de la police pour les titres tertiaires
        fontWeight: FontWeight.w500, // Poids de la police pour les titres tertiaires
        color: Colors.white60, // Couleur du texte pour les titres tertiaires
      ),
      headlineLarge: TextStyle(
        fontSize: 28, // Taille de la police pour les en-têtes principaux
        fontWeight: FontWeight.bold, // Poids de la police pour les en-têtes principaux
        color: Colors.white, // Couleur du texte pour les en-têtes principaux
      ),
      headlineMedium: TextStyle(
        fontSize: 24, // Taille de la police pour les en-têtes secondaires
        fontWeight: FontWeight.w600, // Poids de la police pour les en-têtes secondaires
        color: Colors.white70, // Couleur du texte pour les en-têtes secondaires
      ),
      headlineSmall: TextStyle(
        fontSize: 20, // Taille de la police pour les en-têtes tertiaires
        fontWeight: FontWeight.w500, // Poids de la police pour les en-têtes tertiaires
        color: Colors.white60,// Couleur du texte pour les en-têtes tertiaires
      ),
    ),
  ); // fin modeSombre
}