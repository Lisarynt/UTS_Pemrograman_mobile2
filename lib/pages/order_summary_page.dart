import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/order_cubit.dart';

class OrderSummaryPage extends StatelessWidget {
  const OrderSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ringkasan Pesanan")),
      body: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ...state.items.map(
                (i) => ListTile(
                  title: Text("${i.name} (Rp ${i.getDiscountedPrice()})"),
                  subtitle: Text("Qty: ${i.quantity}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () => context
                            .read<OrderCubit>()
                            .updateQuantity(i, i.quantity - 1),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () =>
                            context.read<OrderCubit>().addToOrder(i),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () =>
                            context.read<OrderCubit>().removeFromOrder(i),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(),
              Text("Subtotal: Rp ${state.subtotal}"),
              Text("Diskon: Rp ${state.discount}"),
              Text(
                "Total Akhir: Rp ${state.finalTotal}",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => context.read<OrderCubit>().clearOrder(),
                child: const Text("Hapus Semua Pesanan"),
              ),
            ],
          );
        },
      ),
    );
  }
}
