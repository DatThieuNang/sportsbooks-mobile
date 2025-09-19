import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:book_store_final/core/state/app_state.dart';
import 'package:book_store_final/data/models/book.dart';

final _f = NumberFormat.currency(locale: 'vi_VN', symbol: '');

const sampleBooks = <Book>[
  Book(id: 'b1', title: 'D? Mèn Phiêu Luu Ký', author: 'Tô Hoài', imageUrl: 'https://picsum.photos/seed/book1/400/600', price: 85000),
  Book(id: 'b2', title: 'Tu?i Tr? Ðáng Giá Bao Nhiêu', author: 'Rosie Nguy?n', imageUrl: 'https://picsum.photos/seed/book2/400/600', price: 99000),
  Book(id: 'b3', title: 'Nhà Gi? Kim', author: 'Paulo Coelho', imageUrl: 'https://picsum.photos/seed/book3/400/600', price: 120000),
  Book(id: 'b4', title: 'Think Clearly', author: 'Rolf Dobelli', imageUrl: 'https://picsum.photos/seed/book4/400/600', price: 165000),
  Book(id: 'b5', title: 'Atomic Habits', author: 'James Clear', imageUrl: 'https://picsum.photos/seed/book5/400/600', price: 180000),
];

class HomeModernScreen extends StatefulWidget {
  const HomeModernScreen({super.key});
  @override
  State<HomeModernScreen> createState() => _HomeModernScreenState();
}

class _HomeModernScreenState extends State<HomeModernScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      _HomeGrid(books: sampleBooks),
      const _Stub(title: 'Tìm ki?m', route: '/search'),
      const _Stub(title: 'Yêu thích', route: '/wishlist'),
      const _Stub(title: 'Thông báo', route: '/notifications'),
      const _Stub(title: 'Cá nhân', route: '/profile'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('C?a hàng Sách'),
        actions: [
          IconButton(onPressed: () => Navigator.pushNamed(context, '/search'), icon: const Icon(Icons.search)),
          IconButton(onPressed: () => Navigator.pushNamed(context, '/cart'), icon: const Icon(Icons.shopping_cart)),
          PopupMenuButton<String>(
            onSelected: (v) {
              switch (v) {
                case 'orders': Navigator.pushNamed(context, '/orders'); break;
                case 'admin': Navigator.pushNamed(context, '/admin'); break;
                case 'settings': Navigator.pushNamed(context, '/settings'); break;
                case 'about': Navigator.pushNamed(context, '/about'); break;
                case 'logout': context.read<AppState>().logout().then((_) {
                  Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
                }); break;
              }
            },
            itemBuilder: (ctx) => const [
              PopupMenuItem(value: 'orders', child: Text('Ðon hàng')),
              PopupMenuItem(value: 'admin', child: Text('Qu?n tr?')),
              PopupMenuItem(value: 'settings', child: Text('Cài d?t')),
              PopupMenuItem(value: 'about', child: Text('Gi?i thi?u')),
              PopupMenuDivider(),
              PopupMenuItem(value: 'logout', child: Text('Ðang xu?t')),
            ],
          ),
        ],
      ),
      body: tabs[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) {
          setState(() => _tab = i);
          if (i == 1) Navigator.pushNamed(context, '/search');
          if (i == 2) Navigator.pushNamed(context, '/wishlist');
          if (i == 3) Navigator.pushNamed(context, '/notifications');
          if (i == 4) Navigator.pushNamed(context, '/profile');
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Trang ch?'),
          NavigationDestination(icon: Icon(Icons.search_outlined), selectedIcon: Icon(Icons.search), label: 'Tìm'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Yêu thích'),
          NavigationDestination(icon: Icon(Icons.notifications_none), selectedIcon: Icon(Icons.notifications), label: 'Thông báo'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Cá nhân'),
        ],
      ),
    );
  }
}

class _HomeGrid extends StatelessWidget {
  const _HomeGrid({required this.books});
  final List<Book> books;

  @override
  Widget build(BuildContext context) {
    final wish = context.watch<AppState>().wishlistIds;
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: books.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, mainAxisExtent: 280, mainAxisSpacing: 12, crossAxisSpacing: 12),
      itemBuilder: (context, i) {
        final b = books[i];
        final liked = wish.contains(b.id);
        return Card(
          clipBehavior: Clip.antiAlias, elevation: 1, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: InkWell(
            onTap: () => Navigator.pushNamed(context, '/book', arguments: b),
            child: Column(
              children: [
                Expanded(
                  child: CachedNetworkImage(imageUrl: b.imageUrl, fit: BoxFit.cover,
                    placeholder: (_, __) => const ColoredBox(color: Colors.black12),
                    errorWidget: (_, __, ___) => const Icon(Icons.broken_image),),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12,10,12,6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(b.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text(b.author, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(_f.format(b.price), style: const TextStyle(fontWeight: FontWeight.w700)),
                          const Spacer(),
                          IconButton(
                            tooltip: liked ? 'B? yêu thích' : 'Thêm yêu thích',
                            onPressed: () => context.read<AppState>().toggleWishlist(b.id),
                            icon: Icon(liked ? Icons.favorite : Icons.favorite_border),
                          ),
                          IconButton(
                            tooltip: 'Thêm gi?',
                            onPressed: () => context.read<AppState>().addToCart(b),
                            icon: const Icon(Icons.add_shopping_cart),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Stub extends StatelessWidget {
  const _Stub({required this.title, required this.route});
  final String title;
  final String route;
  @override
  Widget build(BuildContext context) => Center(
    child: FilledButton(
      onPressed: () => Navigator.pushNamed(context, route),
      child: Text(' '),
    ),
  );
}
