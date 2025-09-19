import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/app_state.dart';
import '../../data/demo_books.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final byId = {for (final b in demoBooks) b.id: b};
    final items = app.cart.entries.toList();
    final total = app.cartTotalVnd(byId);

    return Scaffold(
      appBar: AppBar(title: const Text('Giỏ hàng')),
      body: items.isEmpty
          ? const Center(child: Text('Giỏ hàng trống'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (_, i) {
                final id = items[i].key;
                final qty = items[i].value;
                final b = byId[id]!;
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(b.coverUrl,
                        width: 56, height: 56, fit: BoxFit.cover),
                  ),
                  title: Text(b.titleVi ?? b.title,
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text(b.priceVndLabel),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(
                        onPressed: () => app.changeQty(id, qty - 1),
                        icon: const Icon(Icons.remove)),
                    Text('$qty'),
                    IconButton(
                        onPressed: () => app.changeQty(id, qty + 1),
                        icon: const Icon(Icons.add)),
                  ]),
                  onLongPress: () => app.removeFromCart(id),
                );
              },
            ),
      bottomNavigationBar: items.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                child: FilledButton.icon(
                  onPressed: total == 0
                      ? null
                      : () {
                          app.checkout(byId);
                          Navigator.pop(context);
                        },
                  icon: const Icon(Icons.payments_outlined),
                  label: Text('Thanh toán • ${_vnd(total)}'),
                ),
              ),
            ),
    );
  }

  String _vnd(int v) =>
      '${v.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}₫';
}
