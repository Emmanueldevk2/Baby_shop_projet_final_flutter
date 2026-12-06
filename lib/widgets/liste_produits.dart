import 'package:flutter/material.dart';

import '../produit.dart';
import '../theme/app_spacing.dart';
import 'produit_card.dart';

/// Zone d'affichage des produits, **responsive**.
///
/// Exigence étape D : adapter l'affichage à la largeur de l'écran via un
/// [LayoutBuilder].
///  - largeur disponible < [AppSpacing.seuil2Colonnes] (téléphone portrait) :
///    **1 colonne** sous forme de [ListView.separated] (fidèle à la maquette),
///  - largeur disponible >= seuil (tablette ou mode paysage) : **2 colonnes**
///    sous forme de [GridView.builder].
///
/// La même [ProduitCard] est réutilisée dans les deux cas.
///
/// **Stateless** : reçoit la liste (déjà filtrée par l'écran) et des callbacks
/// `onTapFavori` / `onTap` (étape E). L'état (favoris, panier, recherche) vit
/// dans l'écran [StatefulWidget] — d'où la distinction demandée par le barème.
class ListeProduits extends StatelessWidget {
  const ListeProduits({
    super.key,
    required this.produits,
    this.onTapFavori,
    this.onTap,
  });

  /// Liste des produits à afficher (déjà filtrée par catégorie + recherche).
  final List<Produit> produits;

  /// Appelé quand l'utilisateur tape le cœur d'une carte (bascule favori).
  final void Function(Produit)? onTapFavori;

  /// Appelé quand l'utilisateur tape une carte (ajout au panier).
  final void Function(Produit)? onTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final deuxColonnes =
            constraints.maxWidth >= AppSpacing.seuil2Colonnes;
        return deuxColonnes ? _grille() : _liste();
      },
    );
  }

  /// Version 1 colonne : liste défilante (maquette).
  Widget _liste() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.ecranH,
        4,
        AppSpacing.ecranH,
        AppSpacing.listePaddingBas,
      ),
      itemCount: produits.length,
      separatorBuilder: (_, _) =>
          const SizedBox(height: AppSpacing.carteEcart),
      itemBuilder: (context, i) {
        final p = produits[i];
        return ProduitCard(
          produit: p,
          onTapFavori: () => onTapFavori?.call(p),
          onTap: () => onTap?.call(p),
        );
      },
    );
  }

  /// Version 2 colonnes : grille (tablette / paysage).
  Widget _grille() {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.ecranH,
        4,
        AppSpacing.ecranH,
        AppSpacing.listePaddingBas,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.carteEcart,
        crossAxisSpacing: AppSpacing.carteEcart,
        childAspectRatio: 2.1,
      ),
      itemCount: produits.length,
      itemBuilder: (context, i) {
        final p = produits[i];
        return ProduitCard(
          produit: p,
          onTapFavori: () => onTapFavori?.call(p),
          onTap: () => onTap?.call(p),
        );
      },
    );
  }
}
