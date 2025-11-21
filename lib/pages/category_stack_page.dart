import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/order_cubit.dart';
import '../models/menu_model.dart';
import '../widgets/menu_card.dart';

class CategoryStackPage extends StatelessWidget {
  const CategoryStackPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MenuModel> allMenu = [
      MenuModel(id: "1", name: "Nasi Goreng", price: 20000, category: "Makanan", discount: 0.1),
      MenuModel(id: "2", name: "Ayam Geprek", price: 18000, category: "Makanan", discount: 0.05),
      MenuModel(id: "3", name: "Es Teh", price: 5000, category: "Minuman", discount: 0.0),
      MenuModel(id: "4", name: "Es Jeruk", price: 7000, category: "Minuman", discount: 0.1),
    ];

    return BlocProvider(
      create: (_) => CategoryCubit(),
      child: Scaffold(
        appBar: AppBar(title: const Text("Kategori Menu")),
        body: BlocBuilder<CategoryCubit, String>(
          builder: (context, selected) {
            final filtered =
                allMenu.where((m) => m.category == selected).toList();

            return Stack(
              children: [
                Positioned(
                  left: 40,
                  top: 80,
                  child: GestureDetector(
                    onTap: () =>
                        context.read<CategoryCubit>().setCategory("Makanan"),
                    child: _categoryBox("Makanan", selected == "Makanan", Colors.orange),
                  ),
                ),
                Positioned(
                  right: 40,
                  top: 80,
                  child: GestureDetector(
                    onTap: () =>
                        context.read<CategoryCubit>().setCategory("Minuman"),
                    child: _categoryBox("Minuman", selected == "Minuman", Colors.blue),
                  ),
                ),
                Positioned.fill(
                  top: 180,
                  child: ListView(
                    children: filtered.map((m) => MenuCard(menu: m)).toList(),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _categoryBox(String label, bool isActive, Color activeColor) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isActive ? activeColor : Colors.grey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label,
          style: const TextStyle(fontSize: 20, color: Colors.white)),
    );
  }
}
