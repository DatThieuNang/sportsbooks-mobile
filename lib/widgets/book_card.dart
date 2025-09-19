import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/models/book.dart';
import '../routes/app_router.dart';
import '../state/app_state.dart';

class BookCard extends StatelessWidget {
  const BookCard({
    super.key,
    required this.book,
    this.width = 160,
    this.enableHero = false,
    this.heroTag,
  });

  final Book book;
  final double width;
  final bool enableHero;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final app = context.watch<AppState>();
    final wished = app.isWished(book.id);

    Widget cover = ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        book.coverUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          color: cs.surfaceContainerHighest,
          alignment: Alignment.center,
          child: const Icon(Icons.image_not_supported_outlined),
        ),
      ),
    );

    if (enableHero) {
      cover = Hero(tag: heroTag ?? 'cover-${book.id}', child: cover);
    }

    return SizedBox(
      width: width,
      child: InkWell(
        onTap: () => AppRouter.goToBook(context, book.id),
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(
                          child: AspectRatio(aspectRatio: 3 / 4, child: cover)),
                      Positioned(
                        right: 6,
                        top: 6,
                        child: InkResponse(
                          onTap: () => app.toggleWish(book.id),
                          child: Icon(
                            wished ? Icons.favorite : Icons.favorite_border,
                            color: wished ? Colors.pink : cs.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Flexible(
                  child: Text(
                    book.titleVi ?? book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      book.priceVndLabel,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: cs.primary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const Spacer(),
                    Icon(Icons.arrow_forward_rounded,
                        size: 18, color: cs.primary),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
