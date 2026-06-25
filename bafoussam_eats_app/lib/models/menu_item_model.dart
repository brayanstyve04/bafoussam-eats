import 'package:flutter/material.dart';

class MenuItemModel {
  const MenuItemModel({
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.icon,
  });

  final String name;
  final String description;
  final int price;
  final String category;
  final IconData icon;

  String get formattedPrice => '$price FCFA';
}
