import 'package:flutter/material.dart';

/// Palette de couleurs de Baby Shop.
///
/// Volontairement centralisée dans un seul fichier pour :
///  - garder une cohérence visuelle sur tout l'écran,

abstract final class AppColors {
  // --- Couleurs de marque ---
  /// Rouge principal de Baby Shop (boutons, titre, bouton central flottant).
  static const Color rouge = Color(0xFFE63946);

  /// Rouge légèrement plus sombre pour les états pressés / dégradés.
  static const Color rougeFonce = Color(0xFFC42B38);

  /// Fond de page crème.
  static const Color creme = Color(0xFFFAF0E6);

  /// Surface des cartes, barre de recherche, barre de navigation.
  static const Color blanc = Color(0xFFFFFFFF);

  /// Accent doré (soulignement de l'onglet actif, détails).
  static const Color dore = Color(0xFFD4A24E);

  // --- Textes ---
  /// Texte principal (titres, nom produit, prix).
  static const Color textePrimaire = Color(0xFF1A1A1A);

  /// Texte secondaire (stocks, onglets inactifs, placeholders).
  static const Color texteSecondaire = Color(0xFF9E9E9E);

  // --- États / badges ---
  /// Badge "Disponible" (équivalent du badge vert "Active" de la maquette).
  static const Color badgeDisponibleFond = Color(0xFFE6F6EA);
  static const Color badgeDisponibleTexte = Color(0xFF34A853);

  /// Badge de notification (cloche) et de compteur panier.
  static const Color badgeNotif = Color(0xFFEB4335);

  // --- Pastilles de variante (la maquette affichait Black/Silver/Space Grey) ---
  /// Variante Rose (ex: gigoteuse rose).
  static const Color varianteRose = Color(0xFFF8A5B8);

  /// Variante Bleu (ex: body bleu).
  static const Color varianteBleu = Color(0xFF7FB8D4);

  /// Variante Beige (ex: doudou beige).
  static const Color varianteBeige = Color(0xFFE8D5B7);

  // --- Ombres ---
  /// Couleur d'ombre légère utilisée sur les cartes et la barre de navigation.
  static const Color ombre = Color(0x14000000);
}
