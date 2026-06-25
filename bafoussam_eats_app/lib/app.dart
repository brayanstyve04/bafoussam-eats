import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_theme.dart';
import 'providers/cart_provider.dart';
import 'providers/menu_provider.dart';
import 'screens/public_home_screen.dart';

class BafoussamApp extends StatelessWidget {
  const BafoussamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MenuProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'Bafoussam Eats',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.buildTheme(),
        home: const PublicHomeScreen(),
      ),
    );
  }
}
