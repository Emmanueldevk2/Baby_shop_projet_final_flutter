import 'package:flutter/material.dart';

import '../produit.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';


/// réutilisable et indépendante de l'écran. C'est un [StatelessWidget] : elle
/// reçoit un [Produit] et des callbacks ; l'état (favori, panier) est géré
/// plus haut par l'écran [StatefulWidget] (étape E).
///
/// Mise en page (maquette) :
///  - conteneur blanc, coins arrondis 16, ombre légère,
///  - [Row] : image (box arrondie fond crème) + colonne infos + cœur favori,
///  - colonne : badge vert "Disponible" + nom + ligne prix/pastille/stock.
class ProduitCard extends StatelessWidget {
  const ProduitCard({
    super.key,
    required this.produit,
    this.onTapFavori,
    this.onTap,
  });

  final Produit produit;

  /// Appelé quand on tape le cœur (câblé à l'étape E : bascule favori).
  final VoidCallback? onTapFavori;

  /// Appelé quand on tape la carte (page détail, optionnel).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // Pas de marge externe : l'écart entre cartes est géré par la liste
        // (separatorBuilder) ou la grille (mainAxisSpacing) → espacement cohérent.
        padding: const EdgeInsets.all(AppSpacing.cartePadding),
        decoration: BoxDecoration(
          color: AppColors.blanc,
          borderRadius: BorderRadius.circular(AppSpacing.carteRayon),
          boxShadow: const [
            BoxShadow(
                color: AppColors.ombre, blurRadius: 10, offset: Offset(0, 3)),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Image produit dans une box arrondie (fond crème) ---
            // Image dans une box arrondie fond crème.
            // Même structure qu'aux étapes A & B (ClipRRect → SizedBox → Image)
            // pour un rendu stable ; le ColoredBox crème reste visible derrière
            // l'image = le "cadre" de la maquette, même pendant le chargement.
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSpacing.carteImageRayon),
              child: SizedBox(
                width: AppSpacing.carteImageTaille,
                height: AppSpacing.carteImageTaille,
                child: ColoredBox(
                  color: AppColors.creme,
                  child: Image.asset(
                    produit.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Center(
                      child: Icon(
                        Icons.image_outlined,
                        color: AppColors.texteSecondaire,
                        size: 28,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.ecartStandard),

            // --- Colonne infos ---
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _BadgeDisponible(),
                  const SizedBox(height: 6),
                  Text(
                    produit.nom,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textePrimaire,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Ligne infos : prix + pastille variante + variante + stock.
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        '${produit.prix.toStringAsFixed(2)} €',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textePrimaire,
                        ),
                      ),
                      const SizedBox(width: 8),
                      _PastilleVariante(couleur: produit.variante.pastille),
                      const SizedBox(width: 4),
                      Text(
                        produit.variante.libelle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.texteSecondaire,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '• ${produit.stock} en stock',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.texteSecondaire,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // --- Cœur favori (haut droite) ---
            GestureDetector(
              onTap: onTapFavori,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.only(left: 8, top: 2),
                child: Icon(
                  produit.estFavori
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: produit.estFavori
                      ? AppColors.rouge
                      : AppColors.texteSecondaire,
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Badge vert "● Disponible" (équivalent du badge "Active" de la maquette).
class _BadgeDisponible extends StatelessWidget {
  const _BadgeDisponible();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.badgeDisponibleFond,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.badgeDisponibleTexte,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Text(
            'Disponible',
            style: TextStyle(
              color: AppColors.badgeDisponibleTexte,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Petite pastille ronde de la couleur de la variante.
class _PastilleVariante extends StatelessWidget {
  const _PastilleVariante({required this.couleur});

  final Color couleur;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: couleur,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black12, width: 0.5),
      ),
    );
  }
}
