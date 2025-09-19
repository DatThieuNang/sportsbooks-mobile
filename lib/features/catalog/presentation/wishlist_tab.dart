import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:book_store_final/core/state/app_state.dart';
import 'package:book_store_final/features/catalog/presentation/home_modern_screen.dart';

class WishlistTab extends StatelessWidget {
  const WishlistTab({super.key});
  @override
  Widget build(BuildContext context) {
    final ids = context.watch<AppState>().wishlistIds;
    final items = sampleBooks.where((b) => ids.contains(b.id)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Yêu thích')),
      body: items.isEmpty
        ? const Center(child: Text('Chua có m?c yêu thích'))
        : ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) => ListTile(
              title: Text(items[i].title),
              subtitle: Text(items[i].author),
            ),
          ),
    );
  }
}
