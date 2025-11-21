import 'package:flutter/material.dart';
import '../models/menu_model.dart';
import '../widgets/menu_card.dart';
import 'order_summary_page.dart';
import 'category_stack_page.dart';

class OrderHomePage extends StatelessWidget {
  final List<MenuModel> menuList = [
    MenuModel(id: "1", name: "spagetti", price: 20000, category: "Makanan", discount: 0.1),
    MenuModel(id: "2", name: "steak", price: 18000, category: "Makanan", discount: 0.05),
    MenuModel(id: "3", name: "ketoprak", price: 7000, category: "makanan", discount: 0.1),
    MenuModel(id: "4", name: "kopi", price: 5000, category: "Minuman", discount: 0.0),
    MenuModel(id: "5", name: "es teler", price: 7000, category: "Minuman", discount: 0.1),
    MenuModel(id: "6", name: "macha", price: 7000, category: "Minuman", discount: 0.1),
  ];

  OrderHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Order Makanan kamu")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: menuList.map((m) => MenuCard(menu: m)).toList(),
            ),
          ),
          ElevatedButton(
            child: const Text("Lihat Ringkasan Pesanan"),
            onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const OrderSummaryPage())),
          ),
          ElevatedButton(
            child: const Text("Lihat Kategori (Stack)"),
            onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const CategoryStackPage())),
          ),
        ],
      ),
    );
  }
}
