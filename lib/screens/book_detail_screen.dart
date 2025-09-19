import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/models/book.dart';
import '../data/demo_books.dart';
import '../state/app_state.dart';

class BookDetailScreen extends StatelessWidget {
  const BookDetailScreen({super.key, required this.bookId});
  final String bookId;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final book = demoBooks.firstWhere((b) => b.id == bookId);
    final app = context.watch<AppState>();
    final wished = app.isWished(book.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Chi tiết sách')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AspectRatio(
            aspectRatio: 3 / 4,
            child: Hero(
              tag: 'cover-${book.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  book.coverUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: cs.surfaceContainerHighest,
                    alignment: Alignment.center,
                    child: const Icon(Icons.image_not_supported_outlined),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(book.titleVi ?? book.title,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text('Tác giả: ${book.author}',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: 12),
          Text(book.description ?? 'Chưa có mô tả',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 20),
          Row(
            children: [
              IconButton(
                onPressed: () => app.toggleWish(book.id),
                icon: Icon(wished ? Icons.favorite : Icons.favorite_border,
                    color: wished ? Colors.pink : cs.onSurfaceVariant),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: () => app.addToCart(book),
                icon: const Icon(Icons.add_shopping_cart_outlined),
                label: Text('Thêm giỏ – ${book.priceVndLabel}'),
              ),
              const SizedBox(width: 8),
              FilledButton.tonalIcon(
                onPressed: () {
                  app.addToCart(book);
                  final byId = {for (final b in demoBooks) b.id: b};
                  app.checkout(byId);
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Đã mua thành công')));
                },
                icon: const Icon(Icons.flash_on_outlined),
                label: const Text('Mua nhanh'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
