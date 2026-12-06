import 'package:flutter/material.dart';

import 'screens/boutique_screen.dart';
import 'theme/app_theme.dart';

/// Point d'entrée de l'application Baby Shop.
///
/// Projet final — Formation Flutter & Dart (Qavaa Innovate).
/// Boutique e-commerce d'articles de Noël pour bébé.
void main() {
  runApp(const BabyShopApp());
}

class BabyShopApp extends StatelessWidget {
  const BabyShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Baby Shop',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const BoutiqueScreen(),
    );
  }
}
