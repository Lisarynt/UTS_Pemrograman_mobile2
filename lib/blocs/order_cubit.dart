import 'package:bloc/bloc.dart';
import '../models/menu_model.dart';

class OrderState {
  final List<MenuModel> items;
  final int subtotal;
  final int discount;
  final int finalTotal;

  OrderState({
    required this.items,
    required this.subtotal,
    required this.discount,
    required this.finalTotal,
  });

  OrderState copyWith({
    List<MenuModel>? items,
    int? subtotal,
    int? discount,
    int? finalTotal,
  }) {
    return OrderState(
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      discount: discount ?? this.discount,
      finalTotal: finalTotal ?? this.finalTotal,
    );
  }
}

class OrderCubit extends Cubit<OrderState> {
  OrderCubit()
      : super(
          OrderState(items: [], subtotal: 0, discount: 0, finalTotal: 0),
        );

  void addToOrder(MenuModel menu) {
    final updated = [...state.items];
    int index = updated.indexWhere((e) => e.id == menu.id);

    if (index == -1) {
      updated.add(menu);
    } else {
      updated[index] =
          updated[index].copyWith(quantity: updated[index].quantity + 1);
    }

    _updateTotal(updated);
  }

  void updateQuantity(MenuModel menu, int qty) {
    final updated = [...state.items];
    int index = updated.indexWhere((e) => e.id == menu.id);

    if (index != -1) {
      if (qty <= 0) {
        updated.removeAt(index);
      } else {
        updated[index] = updated[index].copyWith(quantity: qty);
      }
    }
    _updateTotal(updated);
  }

  void removeFromOrder(MenuModel menu) {
    final updated = [...state.items]..removeWhere((e) => e.id == menu.id);
    _updateTotal(updated);
  }

  void clearOrder() {
    emit(OrderState(items: [], subtotal: 0, discount: 0, finalTotal: 0));
  }

  void _updateTotal(List<MenuModel> updated) {
    int subtotal = 0;
    int discountTotal = 0;

    for (var item in updated) {
      subtotal += item.price * item.quantity;
      discountTotal +=
          (item.price - item.getDiscountedPrice()) * item.quantity;
    }

    int afterItemDiscount = subtotal - discountTotal;

    // Diskon tambahan jika subtotal setelah diskon > 100k
    if (afterItemDiscount > 100000) {
      discountTotal += (afterItemDiscount * 0.1).toInt();
    }

    emit(
      state.copyWith(
        items: updated,
        subtotal: subtotal,
        discount: discountTotal,
        finalTotal: subtotal - discountTotal,
      ),
    );
  }
}

// Category Cubit
class CategoryCubit extends Cubit<String> {
  CategoryCubit() : super("Makanan");
  void setCategory(String category) => emit(category);
}
