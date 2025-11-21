import 'package:equatable/equatable.dart';

class MenuModel extends Equatable {
  final String id;
  final String name;
  final int price;
  final String category; 
  final double discount; 
  final int quantity;

  const MenuModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.discount,
    this.quantity = 1,
  });

  int getDiscountedPrice() {
    return (price - (price * discount)).toInt();
  }

  MenuModel copyWith({
    int? quantity,
  }) {
    return MenuModel(
      id: id,
      name: name,
      price: price,
      category: category,
      discount: discount,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props =>
      [id, name, price, category, discount, quantity];
}
