import '../models/menu_item_model.dart';

class CartItemModel {
  CartItemModel({required this.item, this.quantity = 1});

  final MenuItemModel item;
  int quantity;

  int get totalPrice => item.price * quantity;
}
