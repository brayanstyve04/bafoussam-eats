import 'package:flutter/material.dart';

import '../core/app_theme.dart';

class MobileBottomNav extends StatelessWidget {
  const MobileBottomNav({super.key, required this.onCartPressed});

  final VoidCallback onCartPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: FilledButton.icon(
          onPressed: onCartPressed,
          icon: const Icon(Icons.shopping_bag_outlined),
          label: const Text('Voir le panier'),
          style: FilledButton.styleFrom(
            backgroundColor: AppTheme.primary,
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
      ),
    );
  }
}
