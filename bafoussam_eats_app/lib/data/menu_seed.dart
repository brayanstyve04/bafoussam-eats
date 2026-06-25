import 'package:flutter/material.dart';

import '../models/menu_item_model.dart';

class MenuSeed {
  static const List<MenuItemModel> items = [
    MenuItemModel(
      name: 'Poulet Rôti',
      description:
          'Poulet fermier mariné aux épices locales, servi avec légumes grillés.',
      price: 8500,
      category: 'Grillades',
      icon: Icons.outdoor_grill,
    ),
    MenuItemModel(
      name: 'Ndolé',
      description:
          'Plat traditionnel à la sauce riche, accompagné de viande tendre.',
      price: 6000,
      category: 'Traditionnel',
      icon: Icons.rice_bowl,
    ),
    MenuItemModel(
      name: 'Aloco',
      description:
          'Banane plantain frite servie avec une sauce maison savoureuse.',
      price: 2000,
      category: 'Accompagnement',
      icon: Icons.tapas,
    ),
    MenuItemModel(
      name: 'Poisson Fumé',
      description: 'Poisson fumé accompagné de riz blanc et de légumes frais.',
      price: 10000,
      category: 'Poissons',
      icon: Icons.set_meal,
    ),
    MenuItemModel(
      name: 'Attiéké',
      description: 'Semoule fermentée de manioc, garnie et servie avec goût.',
      price: 3000,
      category: 'Classiques',
      icon: Icons.dinner_dining,
    ),
    MenuItemModel(
      name: 'Soupe Oxtail',
      description: 'Soupe traditionnelle riche, parfumée et généreuse.',
      price: 9000,
      category: 'Soupes',
      icon: Icons.soup_kitchen,
    ),
    MenuItemModel(
      name: 'Jus de Gingembre',
      description: 'Boisson fraîche et parfumée, préparée maison.',
      price: 1500,
      category: 'Boissons',
      icon: Icons.local_drink,
    ),
  ];
}
