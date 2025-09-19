import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:book_store_final/core/state/app_state.dart';

final _f = NumberFormat.currency(locale: 'vi_VN', symbol: '');

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<AppState>().cart;
    final total = cart.fold<int>(0, (p, e) => p + e.price);
    return Scaffold(
      appBar: AppBar(title: const Text('Gi? hàng')),
      body: cart.isEmpty
        ? const Center(child: Text('Gi? hàng tr?ng'))
        : ListView.builder(
            itemCount: cart.length,
            itemBuilder: (_, i) => ListTile(
              title: Text(cart[i].title),
              subtitle: Text(_f.format(cart[i].price)),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => context.read<AppState>().removeFromCart(cart[i]),
              ),
            ),
          ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: cart.isEmpty ? null : () => Navigator.pushNamed(context, '/checkout'),
            child: Text('Thanh toán  '),
          ),
        ),
      ),
    );
  }
}
