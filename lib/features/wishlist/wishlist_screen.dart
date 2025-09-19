import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/app_state.dart';
import '../../data/demo_books.dart';
import '../../widgets/book_card.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final items = demoBooks.where((b) => app.isWished(b.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Yêu thích')),
      body: items.isEmpty
          ? const Center(child: Text('Chưa có sản phẩm yêu thích'))
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  mainAxisExtent: 290),
              itemCount: items.length,
              itemBuilder: (_, i) => BookCard(book: items[i], width: 170),
            ),
    );
  }
}
