import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Couleur de variante d'un article (la petite pastille ronde affichée sur
/// la carte produit).
///
/// La maquette affichait "Black / Silver / Space Grey" (univers high-tech).
/// On adapte à l'univers bébé avec **Rose / Bleu / Beige**, plus cohérent
/// avec Baby Shop.
enum Variante {
  rose,
  bleu,
  beige;

  /// Libellé affiché à côté de la pastille (ex : "Rose").
  String get libelle {
    switch (this) {
      case Variante.rose:
        return 'Rose';
      case Variante.bleu:
        return 'Bleu';
      case Variante.beige:
        return 'Beige';
    }
  }

  /// Couleur de la pastille (petit cercle coloré).
  Color get pastille {
    switch (this) {
      case Variante.rose:
        return AppColors.varianteRose;
      case Variante.bleu:
        return AppColors.varianteBleu;
      case Variante.beige:
        return AppColors.varianteBeige;
    }
  }
}

/// Catégorie d'article, utilisée pour filtrer selon l'onglet actif
/// ("Articles" / "Cadeaux") dans Baby Shop.
enum Categorie {
  articles,
  cadeaux;

  /// Libellé affiché dans l'onglet.
  String get libelle => this == Categorie.articles ? 'Articles' : 'Cadeaux';
}

/// Modèle d'un produit de la boutique Baby Shop.
///
/// La classe est **immuable** : tous les champs sont `final`, on ne modifie
/// jamais un [Produit] en place. Pour changer un état (ex : basculer le
/// favori), on crée une nouvelle instance avec [copyWith]. C'est l'approche
/// recommandée en Flutter pour garder un état prévisible.
///
/// Propriétés nécessaires à la maquette :
///  - [nom], [prix], [categorie], [image], [variante], [stock], [estDisponible]
///  - [estFavori] : pour l'interaction "cœur" de l'étape E.
class Produit {
  final String id;
  final String nom;
  final double prix;
  final Categorie categorie;
  final String image; // chemin d'asset local (assets/images/...)
  final Variante variante;
  final int stock;

  /// Badge vert "Disponible" sur la carte (équivalent du "Active" de la maquette).
  final bool estDisponible;

  /// État favori, basculable par l'utilisateur (interaction étape E).
  final bool estFavori;

  const Produit({
    required this.id,
    required this.nom,
    required this.prix,
    required this.categorie,
    required this.image,
    required this.variante,
    required this.stock,
    this.estDisponible = true,
    this.estFavori = false,
  });

  /// Crée une copie en ne changeant que les champs fournis.
  /// Utilisé pour basculer le favori sans toucher au reste du produit.
  Produit copyWith({
    bool? estFavori,
    bool? estDisponible,
    int? stock,
  }) {
    return Produit(
      id: id,
      nom: nom,
      prix: prix,
      categorie: categorie,
      image: image,
      variante: variante,
      stock: stock ?? this.stock,
      estDisponible: estDisponible ?? this.estDisponible,
      estFavori: estFavori ?? this.estFavori,
    );
  }

  /// Prix formaté à la française : "29,90 €" (virgule décimale + devise).
  String get prixFormate =>
      '${prix.toStringAsFixed(2).replaceAll('.', ',')} €';

  @override
  String toString() => 'Produit($nom, ${prix.toStringAsFixed(2)} €, '
      '${categorie.libelle}, ${variante.libelle}, stock=$stock)';
}
/// 7 articles variés : 5 articles bébé du quotidien + 2 coffrets cadeaux de
/// Noël. Chaque article a sa propre variante (Rose / Bleu / Beige), son prix,
/// son stock et son image (**asset local**, fiable hors-ligne — aucune
/// dépendance réseau lors de la présentation).
final List<Produit> produits = [
  // ===== Onglet "Articles" (du quotidien bébé 0-3 ans) =====
  const Produit(
    id: 'gigoteuse',
    nom: 'Gigoteuse velours',
    prix: 29.90,
    categorie: Categorie.articles,
    image: 'assets/images/gigoteuse.jpg',
    variante: Variante.rose,
    stock: 142,
    estFavori: true,
  ),
  const Produit(
    id: 'body',
    nom: 'Body coton bio (lot de 3)',
    prix: 19.90,
    categorie: Categorie.articles,
    image: 'assets/images/body.jpg',
    variante: Variante.bleu,
    stock: 76,
  ),
  const Produit(
    id: 'bavoir',
    nom: 'Bavoir étanche',
    prix: 12.50,
    categorie: Categorie.articles,
    image: 'assets/images/bavoir.jpg',
    variante: Variante.beige,
    stock: 345,
  ),
  const Produit(
    id: 'tapis',
    nom: 'Tapis d\'éveil',
    prix: 39.90,
    categorie: Categorie.articles,
    image: 'assets/images/tapis.jpg',
    variante: Variante.beige,
    stock: 23,
  ),
  const  Produit(
    id: 'hochet',
    nom: 'Hochet musical',
    prix: 8.90,
    categorie: Categorie.articles,
    image: 'assets/images/hochet.jpg',
    variante: Variante.rose,
    stock: 210,
  ),

  // ===== Onglet "Cadeaux" (coffrets de Noël) =====
  const Produit(
    id: 'doudou',
    nom: 'Doudou nounours',
    prix: 24.90,
    categorie: Categorie.cadeaux,
    image: 'assets/images/doudou.jpg',
    variante: Variante.beige,
    stock: 89,
    estFavori: true,
  ),
  const Produit(
    id: 'coffret',
    nom: 'Coffret jouets de Noël',
    prix: 34.90,
    categorie: Categorie.cadeaux,
    image: 'assets/images/coffret.jpg',
    variante: Variante.rose,
    stock: 12,
  ),
];
