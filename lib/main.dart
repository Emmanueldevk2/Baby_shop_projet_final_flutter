import 'package:flutter/material.dart';

import 'screens/boutique_screen.dart';
import 'theme/app_theme.dart';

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
