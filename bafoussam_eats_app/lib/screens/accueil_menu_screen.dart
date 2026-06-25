import 'package:flutter/material.dart';
import '../services/phone_auth_service.dart';
import '../theme.dart';
import 'connexion_otp_screen.dart';

class AccueilMenuScreen extends StatefulWidget {
  const AccueilMenuScreen({super.key});

  @override
  State<AccueilMenuScreen> createState() => _AccueilMenuScreenState();
}

class _AccueilMenuScreenState extends State<AccueilMenuScreen> {
  final List<MenuItem> menuItems = [
    MenuItem('Poulet Rôti', 'Poulet fermier, épices locales', 8500),
    MenuItem('Ndolé', 'Sauce ndolé avec boeuf', 6000),
    MenuItem('Aloco', 'Banane frite croustillante', 2000),
    MenuItem('Poisson Fumé', 'Poisson fumé, riz blanc', 10000),
    MenuItem('Attiéké', 'Semoule fermentée de manioc', 3000),
    MenuItem('Soupe Oxtail', 'Soupe oxtail traditionnelle', 9000),
  ];

  void _logout() async {
    final phoneService = PhoneAuthService();
    await phoneService.signOut();
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const ConnexionOtpScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: BafoussAmTheme.background,
        elevation: 1,
        title: const Text(
          'Bafoussam Eats',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: BafoussAmTheme.onSurface,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: BafoussAmTheme.primary),
            onPressed: _logout,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              color: BafoussAmTheme.background,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Menu du Jour',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: BafoussAmTheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Nos spécialités camerounaises',
                    style: TextStyle(
                      fontSize: 15,
                      color: BafoussAmTheme.outline,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                itemCount: menuItems.length,
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  return MenuItemCard(item: item);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuItem {
  final String name;
  final String description;
  final int price;

  MenuItem(this.name, this.description, this.price);
}

class MenuItemCard extends StatelessWidget {
  final MenuItem item;

  const MenuItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: BafoussAmTheme.outlineVariant, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 100,
            decoration: BoxDecoration(
              color: BafoussAmTheme.secondaryContainer,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: const Center(
              child: Icon(Icons.restaurant, size: 40, color: Colors.white),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: BafoussAmTheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    item.description,
                    style: const TextStyle(
                      fontSize: 11,
                      color: BafoussAmTheme.outline,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${item.price} FCFA',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: BafoussAmTheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
