import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/demo_books.dart';
import '../widgets/book_card.dart';
import '../state/app_state.dart';

class HomeModernScreen extends StatelessWidget {
  const HomeModernScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SportBooks',
            style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
              onPressed: () => Navigator.pushNamed(context, '/search'),
              icon: const Icon(Icons.search)),
          IconButton(
              onPressed: () => Navigator.pushNamed(context, '/wishlist'),
              icon: const Icon(Icons.favorite_border)),
          IconButton(
              onPressed: () => Navigator.pushNamed(context, '/cart'),
              icon: const Icon(Icons.shopping_bag_outlined)),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    cs.primary.withOpacity(.15),
                    cs.primary.withOpacity(.05)
                  ]),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: const [
                    Expanded(
                      child: Text(
                        'Khám phá sách thể thao hay hôm nay!',
                        style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 20,
                            color: Colors.black87),
                      ),
                    ),
                    Icon(Icons.menu_book_rounded,
                        size: 42, color: Colors.black54),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text('Nổi bật',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800)),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 310,
              child: ListView.separated(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                scrollDirection: Axis.horizontal,
                itemBuilder: (_, i) {
                  final b = demoBooks[i % demoBooks.length];
                  return BookCard(book: b, width: 170, enableHero: true);
                },
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemCount: demoBooks.length,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text('Tất cả sách',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800)),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                mainAxisExtent: 290,
              ),
              itemBuilder: (_, i) => BookCard(
                  book: demoBooks[i % demoBooks.length],
                  width: 170,
                  enableHero: false),
              itemCount: demoBooks.length,
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined), label: 'Trang chủ'),
          NavigationDestination(
              icon: Icon(Icons.category_outlined), label: 'Danh mục'),
          NavigationDestination(
              icon: Icon(Icons.notifications_outlined), label: 'Thông báo'),
          NavigationDestination(
              icon: Icon(Icons.shopping_bag_outlined), label: 'Giỏ'),
          NavigationDestination(
              icon: Icon(Icons.settings_outlined), label: 'Cài đặt'),
        ],
        selectedIndex: 0,
        onDestinationSelected: (i) {
          switch (i) {
            case 1:
              Navigator.pushNamed(context, '/categories');
              break;
            case 2:
              Navigator.pushNamed(context, '/notifications');
              break;
            case 3:
              Navigator.pushNamed(context, '/cart');
              break;
            case 4:
              Navigator.pushNamed(context, '/settings');
              break;
            default:
              break;
          }
        },
      ),
      drawer: const _MainDrawer(),
    );
  }
}

class _MainDrawer extends StatelessWidget {
  const _MainDrawer();

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
              child: Text('SportBooks',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800))),
          ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Cá nhân'),
              onTap: () => Navigator.pushNamed(context, '/profile')),
          ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: const Text('Đơn hàng'),
              onTap: () => Navigator.pushNamed(context, '/orders')),
          ListTile(
              leading: const Icon(Icons.reviews_outlined),
              title: const Text('Đánh giá'),
              onTap: () => Navigator.pushNamed(context, '/reviews')),
          ListTile(
              leading: const Icon(Icons.help_outline),
              title: const Text('Trung tâm hỗ trợ'),
              onTap: () => Navigator.pushNamed(context, '/help')),
          const Divider(),
          SwitchListTile(
            title: const Text('Chế độ tối'),
            value: app.isDark,
            onChanged: app.toggleTheme,
          ),
        ],
      ),
    );
  }
}
