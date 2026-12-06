import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Barre de navigation inférieure flottante de la boutique.
///
/// Reproduit la maquette :
///  - barre **blanche flottante** (coins supérieurs arrondis, ombre douce),
///  - 4 items de navigation (Accueil, Favoris, Articles, Plus) répartis autour
///    d'un espace central,
///  - un **bouton central rouge en saillie** (au-dessus de la barre) : action
///    "panier", qui porte un **badge compteur** quand le panier n'est pas vide.
///
/// L'item actif (Articles par défaut) est en rouge.
///
/// Construit avec un [Stack] : la barre en fond et le bouton central positionné
/// en surplomb (`top` négatif) — effet "en saillie" de la maquette.
///
/// **Stateless** : reçoit `compteurPanier` et `onItemTapped` (étape E). L'état
/// du panier vit dans l'écran [StatefulWidget].
class BarreNavigation extends StatelessWidget {
  const BarreNavigation({
    super.key,
    this.actif = 2, // index 2 = "Articles"
    this.compteurPanier = 0,
    this.onItemTapped,
  });

  /// Index de l'item actif (0 Accueil, 1 Favoris, 2 Articles, 3 Plus).
  final int actif;

  /// Nombre d'articles dans le panier (badge sur le bouton central).
  final int compteurPanier;

  /// Appelé quand l'utilisateur tape un item ou le bouton central.
  /// Le bouton central est signalé par la valeur `-1`.
  final ValueChanged<int>? onItemTapped;

  @override
  Widget build(BuildContext context) {
    // Inset bas du device (barre de gesture) pour que la nav flotte au-dessus.
    final insetBas = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + insetBas),
      child: SizedBox(
        height: 64,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // --- La barre flottante ---
            Container(
              decoration: const BoxDecoration(
                color: AppColors.blanc,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.ombre,
                    blurRadius: 16,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    _ItemNav(
                      icon: Icons.home_outlined,
                      libelle: 'Accueil',
                      actif: actif == 0,
                      onTap: () => onItemTapped?.call(0),
                    ),
                    _ItemNav(
                      icon: Icons.favorite_border_rounded,
                      libelle: 'Favoris',
                      actif: actif == 1,
                      onTap: () => onItemTapped?.call(1),
                    ),
                    // Espace réservé pour le bouton central en saillie.
                    const SizedBox(width: 56),
                    _ItemNav(
                      icon: Icons.grid_view_rounded,
                      libelle: 'Articles',
                      actif: actif == 2,
                      onTap: () => onItemTapped?.call(2),
                    ),
                    _ItemNav(
                      icon: Icons.more_horiz_rounded,
                      libelle: 'Plus',
                      actif: actif == 3,
                      onTap: () => onItemTapped?.call(3),
                    ),
                  ],
                ),
              ),
            ),

            // --- Bouton central rouge en saillie (panier) + badge compteur ---
            Positioned(
              top: -22,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () => onItemTapped?.call(-1),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: const BoxDecoration(
                          color: AppColors.rouge,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.ombre,
                              blurRadius: 12,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.shopping_bag_outlined,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      // Badge : nombre d'articles dans le panier.
                      if (compteurPanier > 0)
                        Positioned(
                          top: -2,
                          right: -2,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 2),
                            constraints: const BoxConstraints(
                                minWidth: 20, minHeight: 20),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                    color: AppColors.ombre,
                                    blurRadius: 4,
                                    offset: Offset(0, 1)),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                '$compteurPanier',
                                style: const TextStyle(
                                  color: AppColors.rouge,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Un item de la barre de navigation : icône + libellé.
class _ItemNav extends StatelessWidget {
  const _ItemNav({
    required this.icon,
    required this.libelle,
    required this.actif,
    this.onTap,
  });

  final IconData icon;
  final String libelle;
  final bool actif;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final couleur = actif ? AppColors.rouge : AppColors.texteSecondaire;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: couleur, size: 24),
            const SizedBox(height: 2),
            Text(
              libelle,
              style: TextStyle(
                color: couleur,
                fontSize: 10,
                fontWeight: actif ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
