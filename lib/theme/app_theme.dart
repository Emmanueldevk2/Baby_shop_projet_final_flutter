import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Thème global de Baby Shop.
///
/// On définit ici toutes les valeurs de style au même endroit pour que l'UI
/// de la maquette soit cohérente et facile à ajuster. L'écran s'appuie ensuite
/// uniquement sur `Theme.of(context)` et sur `AppColors` : aucune couleur n'est
/// écrite "en dur" dans les widgets.
class AppTheme {
  const AppTheme._();

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,

      // Schéma de couleurs construit à partir de la palette Baby Shop.
      colorScheme: const ColorScheme.light(
        primary: AppColors.rouge,
        onPrimary: Colors.white,
        secondary: AppColors.dore,
        onSecondary: Colors.white,
        surface: AppColors.blanc,
        onSurface: AppColors.textePrimaire,
        error: AppColors.badgeNotif,
      ),

      // Fond de page crème (Scaffold.backgroundColor).
      scaffoldBackgroundColor: AppColors.creme,

      // Typographie lisible et douce, cohérente avec un univers bébé/Noël.
      fontFamily: null,

      // Cartes : coins arrondis et ombre très légère (style maquette).
      cardTheme: const CardThemeData(
        color: AppColors.blanc,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),

      // Champs de texte (barre de recherche) : coins très arrondis (pill).
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.blanc,
        hintStyle: const TextStyle(color: AppColors.texteSecondaire),
        prefixIconColor: AppColors.texteSecondaire,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: AppColors.dore, width: 1.4),
        ),
      ),

      // App bar : on n'utilise pas l'AppBar par défaut (en-tête personnalisé),
      // mais on garde un thème propre au cas où.
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.creme,
        foregroundColor: AppColors.textePrimaire,
        elevation: 0,
        centerTitle: false,
      ),

      // Style des puces (badges arrondis "pill").
      chipTheme: const ChipThemeData(
        backgroundColor: AppColors.badgeDisponibleFond,
        labelStyle: TextStyle(
          color: AppColors.badgeDisponibleTexte,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        side: BorderSide.none,
        shape: StadiumBorder(),
      ),
    );
  }
}
