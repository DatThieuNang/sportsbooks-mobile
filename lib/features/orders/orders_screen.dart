import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/app_state.dart';
import '../../data/demo_books.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final byId = {for (final b in demoBooks) b.id: b};
    return Scaffold(
      appBar: AppBar(title: const Text('Đơn hàng')),
      body: app.orders.isEmpty
          ? const Center(child: Text('Chưa có đơn hàng'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: app.orders.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (_, i) {
                final o = app.orders[app.orders.length - 1 - i];
                final total = o.items.entries.fold<int>(
                    0, (sum, e) => sum + (byId[e.key]!.priceVnd * e.value));
                return ListTile(
                  title: Text(
                      'Đơn #${app.orders.length - i} • ${_fmt(o.createdAt)}'),
                  subtitle: Text('${o.items.length} sản phẩm • ${_vnd(total)}'),
                );
              },
            ),
    );
  }

  String _fmt(DateTime d) =>
      '${d.day}/${d.month}/${d.year} ${d.hour}:${d.minute.toString().padLeft(2, '0')}';
  String _vnd(int v) =>
      '${v.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}₫';
}
