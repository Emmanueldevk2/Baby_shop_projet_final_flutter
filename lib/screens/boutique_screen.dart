import 'package:flutter/material.dart';


import '../produit.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../widgets/barre_navigation.dart';
import '../widgets/liste_produits.dart';

/// Écran principal de la boutique Baby Shop.
///
/// === ÉTAPE E — Interactions & état ===
/// Seul [StatefulWidget] de l'app : il gère quatre états interactifs :
///  - **favoris** : ensemble d'identifiants, basculés au tap sur le cœur ;
///  - **panier** : compteur incrémenté au tap sur une carte ;
///  - **recherche** : filtre la liste en temps réel ;
///  - **onglet actif** : filtre par catégorie (Articles / Cadeaux).
///
/// === Organisation des widgets ===
/// Seuls les composants **réutilisables** ou à **logique propre** sont extraits
/// dans `widgets/` : [ProduitCard] (utilisée 7× dans les builders),
/// [ListeProduits] (responsive [LayoutBuilder]) et [BarreNavigation] (bouton
/// central + badge panier). Ils restent **Stateless** : ils reçoivent des
/// données et des callbacks, l'état « descend » depuis ici.
///
/// Les blocs de présentation **single-use** (en-tête, onglets, recherche,
/// filtres) sont inlinés ici comme **méthodes privées `_buildXxx()`** : pas de
/// callback plumbing, ils lisent directement l'état (`_ongletActif`,
/// `_rechercheCtrl`…) et appellent `setState`. Leurs petites sous-parties
/// (_ClocheAvecBadge, _Onglet…) restent des [StatelessWidget] privées au
/// fichier, regroupées en bas de celui-ci.
class BoutiqueScreen extends StatefulWidget {
  const BoutiqueScreen({super.key});

  @override
  State<BoutiqueScreen> createState() => _BoutiqueScreenState();
}

class _BoutiqueScreenState extends State<BoutiqueScreen> {
  /// Identifiants des produits marqués favoris (initialisés depuis les données).
  final Set<String> _favoris = {
    for (final p in produits)
      if (p.estFavori) p.id,
  };

  /// Nombre d'articles dans le panier.
  int _panier = 0;

  /// Onglet actif : 0 = Articles, 1 = Cadeaux.
  int _ongletActif = 0;

  /// Texte de recherche courant (filtrage en temps réel).
  String _recherche = '';

  /// Contrôleur du champ de recherche (pour pouvoir le vider visuellement).
  final TextEditingController _rechercheCtrl = TextEditingController();

  @override
  void dispose() {
    _rechercheCtrl.dispose();
    super.dispose();
  }

  // ---------------- Actions ----------------

  /// Bascule l'état favori d'un produit (cœur).
  void _basculerFavori(Produit p) {
    setState(() {
      if (_favoris.contains(p.id)) {
        _favoris.remove(p.id);
      } else {
        _favoris.add(p.id);
      }
    });
  }

  /// Ajoute un produit au panier (tap sur la carte).
  void _ajouterAuPanier(Produit p) {
    setState(() => _panier++);
    _montrerSnack('${p.nom} ajouté au panier');
  }

  /// Affiche le contenu du panier (tap sur le bouton central).
  void _voirPanier() {
    _montrerSnack(
      _panier == 0 ? 'Votre panier est vide' : 'Panier : $_panier article(s)',
    );
  }

  /// Change d'onglet et vide la recherche en cours.
  void _changerOnglet(int i) {
    setState(() {
      _ongletActif = i;
      _recherche = '';
      _rechercheCtrl.clear();
    });
  }

  /// Met à jour le texte de recherche (filtrage en temps réel).
  void _filtrerRecherche(String q) => setState(() => _recherche = q);

  /// Affiche un SnackBar flottant au-dessus de la barre de navigation.
  void _montrerSnack(String texte) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(texte),
          duration: const Duration(milliseconds: 1500),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 96),
        ),
      );
  }

  // ---------------- Données dérivées ----------------

  /// Liste filtrée par onglet (catégorie) + recherche, avec l'état favori à
  /// jour (via [Produit.copyWith]) pour que le cœur s'affiche correctement.
  List<Produit> get _produitsAffiches {
    final categorie =
        _ongletActif == 0 ? Categorie.articles : Categorie.cadeaux;
    final q = _recherche.toLowerCase();
    return produits
        .where((p) => p.categorie == categorie)
        .where((p) => q.isEmpty || p.nom.toLowerCase().contains(q))
        .map((p) => p.copyWith(estFavori: _favoris.contains(p.id)))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final affiches = _produitsAffiches;

    return Scaffold(
      backgroundColor: AppColors.creme,
      body: SafeArea(
        bottom: false, // la barre de navigation gère elle-même l'inset bas.
        child: Stack(
          children: [
            // --- Contenu (en-tête + filtres + zone produits) ---
            Column(
              children: [
                _buildEnTete(),
                const SizedBox(height: AppSpacing.ecartStandard),
                _buildOnglets(),
                const SizedBox(height: AppSpacing.ecartGrand),
                _buildBarreRecherche(),
                const SizedBox(height: AppSpacing.ecartStandard),
                _buildLigneFiltres(),
                const SizedBox(height: AppSpacing.ecartCourt),

                // Zone produits : liste/grille, ou message si vide.
                Expanded(
                  child: affiches.isEmpty
                      ? _etatVide()
                      : ListeProduits(
                          produits: affiches,
                          onTapFavori: _basculerFavori,
                          onTap: _ajouterAuPanier,
                        ),
                ),
              ],
            ),

            // --- Barre de navigation flottante (au-dessus de la liste) ---
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BarreNavigation(
                compteurPanier: _panier,
                onItemTapped: (i) {
                  if (i == -1) {
                    _voirPanier();
                  } else {
                    _montrerSnack('En cours de développement…');
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Blocs de présentation inlinés ----------------
  // En-tête, onglets, recherche et filtres : composants single-use, rattachés
  // directement à l'écran. Ils lisent l'état ci-dessus et appellent setState,
  // sans passer par des callbacks (contrairement aux widgets extraits).

  /// En-tête (haut de l'écran) : titre "Baby Shop" + sous-titre à gauche,
  /// cloche avec **badge rouge** + avatar nounours à droite.
  Widget _buildEnTete() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // --- Titre de la marque + sous-titre ---
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Baby Shop',
                style: TextStyle(
                  color: AppColors.textePrimaire,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Articles de Noël pour bébé',
                style: TextStyle(
                  color: AppColors.texteSecondaire,
                  fontSize: 13,
                ),
              ),
            ],
          ),

          // --- Actions à droite : cloche + avatar ---
          Row(
            mainAxisSize: MainAxisSize.min,
            children:  [
              _ClocheAvecBadge(badge: '5'),
              SizedBox(width: 12),
              _AvatarNounours(),
            ],
          ),
        ],
      ),
    );
  }

  /// Onglets "Articles / Cadeaux" : l'onglet actif est en noir gras, souligné
  /// d'un **trait doré** ; chaque onglet porte un petit badge compteur.
  Widget _buildOnglets() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _Onglet(
            libelle: 'Articles',
            badge: '5',
            actif: _ongletActif == 0,
            onTap: () => _changerOnglet(0),
          ),
          const SizedBox(width: 24),
          _Onglet(
            libelle: 'Cadeaux',
            badge: '2',
            actif: _ongletActif == 1,
            onTap: () => _changerOnglet(1),
          ),
        ],
      ),
    );
  }

  /// Barre de recherche : champ pleine largeur, fond blanc, coins très arrondis
  /// (pill), icône loupe à gauche. Le style (bordure, coins, fond) vient du
  /// `inputDecorationTheme` défini dans `AppTheme`.
  Widget _buildBarreRecherche() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.ecranH),
      child: TextField(
        controller: _rechercheCtrl,
        onChanged: _filtrerRecherche,
        decoration: const InputDecoration(
          hintText: 'Rechercher un article, un cadeau…',
          prefixIcon: Icon(Icons.search_rounded),
        ),
      ),
    );
  }

  /// Ligne de filtres / actions sous la recherche :
  /// "Filtres ▾ · Trier par ▾ ……… Scanner ⧉".
  Widget _buildLigneFiltres() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _FiltreItem(
              libelle: 'Filtres', icon: Icons.keyboard_arrow_down_rounded),
          _Separateur(),
          _FiltreItem(
              libelle: 'Trier par', icon: Icons.keyboard_arrow_down_rounded),
          Spacer(),
          _FiltreItem(
              libelle: 'Scanner', icon: Icons.document_scanner_outlined),
        ],
      ),
    );
  }

  /// Message affiché quand la recherche ne renvoie rien.
  Widget _etatVide() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded,
              size: 48, color: AppColors.texteSecondaire),
          SizedBox(height: AppSpacing.ecartStandard),
          Text(
            'Aucun article trouvé',
            style: TextStyle(
              color: AppColors.texteSecondaire,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: AppSpacing.ecartCourt),
          Text(
            'Essayez un autre mot-clé.',
            style: TextStyle(color: AppColors.texteSecondaire, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// Sous-widgets de présentation privés (file-local).
// Petits composants visuels utilisés par les _buildXxx() ci-dessus. Ils restent
// Stateless purs : aucun état, juste de la mise en page.
// ============================================================

/// Cloche de notification dans un cercle blanc, surmontée d'un badge rouge.
class _ClocheAvecBadge extends StatelessWidget {
  const _ClocheAvecBadge({required this.badge});

  final String badge;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Cercle blanc avec ombre douce.
        Container(
          width: 42,
          height: 42,
          decoration: const BoxDecoration(
            color: AppColors.blanc,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                  color: AppColors.ombre, blurRadius: 8, offset: Offset(0, 2)),
            ],
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: AppColors.textePrimaire,
            size: 22,
          ),
        ),
        // Badge rouge en haut à droite.
        Positioned(
          top: -2,
          right: -2,
          child: Container(
            constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            decoration: const BoxDecoration(
              color: AppColors.badgeNotif,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                badge,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Avatar "nounours" : emoji ours dans un cercle crème bordé de doré.
///
/// Le codepoint U+1F9F8 correspond à l'emoji  (teddy bear), écrit ici sous
/// forme d'échappement pour éviter tout problème d'encodage du fichier source.
class _AvatarNounours extends StatelessWidget {
  const _AvatarNounours();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: AppColors.creme,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.dore, width: 1.5),
      ),
      child: const Center(
        child: Text(
          '\u{1F9F8}',
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}

/// Un onglet individuel : libellé + badge compteur + soulignement doré si actif.
class _Onglet extends StatelessWidget {
  const _Onglet({
    required this.libelle,
    required this.badge,
    required this.actif,
    required this.onTap,
  });

  final String libelle;
  final String badge;
  final bool actif;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final couleur =
        actif ? AppColors.textePrimaire : AppColors.texteSecondaire;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                libelle,
                style: TextStyle(
                  color: couleur,
                  fontSize: 16,
                  fontWeight: actif ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.creme,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black12),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: AppColors.texteSecondaire,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // Soulignement doré sous l'onglet actif.
          Container(
            height: 3,
            width: 32,
            decoration: BoxDecoration(
              color: actif ? AppColors.dore : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

/// Un item de filtre : libellé + icône (chevron ou icône d'action).
class _FiltreItem extends StatelessWidget {
  const _FiltreItem({required this.libelle, required this.icon});

  final String libelle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            libelle,
            style: const TextStyle(
              color: AppColors.textePrimaire,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 4),
          Icon(icon, color: AppColors.texteSecondaire, size: 18),
        ],
      ),
    );
  }
}

/// Séparateur vertical fin entre deux items de filtre.
class _Separateur extends StatelessWidget {
  const _Separateur();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 16,
      width: 1,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      color: Colors.black12,
    );
  }
}
