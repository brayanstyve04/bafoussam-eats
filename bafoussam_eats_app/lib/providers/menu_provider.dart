import 'package:flutter/material.dart';

import '../data/menu_seed.dart';
import '../models/menu_item_model.dart';

class MenuProvider extends ChangeNotifier {
  final List<MenuItemModel> _items = List<MenuItemModel>.from(MenuSeed.items);

  List<MenuItemModel> get items => List.unmodifiable(_items);
}
