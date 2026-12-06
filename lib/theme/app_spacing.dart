/// Espacements et dimensions centralisés de l'app Baby Shop.
///
/// Toutes les valeurs de padding, margin, rayons et écarts sont définies **ici
/// en un seul endroit** pour garantir une cohérence visuelle sur tout l'écran
/// (exigence de l'étape D) et permettre un ajustement global facile.
///
/// Utilisé par [BoutiqueScreen] (écarts entre blocs), [ListeProduits] (padding
/// de la liste / grille) et [ProduitCard] (padding, rayons, taille d'image).
abstract class AppSpacing {
  /// Padding horizontal appliqué aux blocs pleine largeur (header, onglets…).
  static const double ecranH = 20.0;

  /// Écarts verticaux entre les blocs de l'écran.
  static const double ecartGrand = 16.0;
  static const double ecartStandard = 12.0;
  static const double ecartCourt = 8.0;

  // --- Carte produit ---
  static const double cartePadding = 12.0;
  static const double carteRayon = 16.0;
  static const double carteImageTaille = 72.0;
  static const double carteImageRayon = 12.0;

  /// Écart entre cartes (utilisé à la fois par la liste et par la grille).
  static const double carteEcart = 12.0;

  /// Dégagement bas de la liste pour ne pas masquer la barre de navigation.
  static const double listePaddingBas = 110.0;

  /// Largeur (en pixels logiques) à partir de laquelle on bascule en 2 colonnes.
  ///
  /// En dessous : téléphone portrait → 1 colonne (liste, fidèle à la maquette).
  /// Au-dessus : tablette ou mode paysage → 2 colonnes (grille).
  static const double seuil2Colonnes = 600.0;
}
