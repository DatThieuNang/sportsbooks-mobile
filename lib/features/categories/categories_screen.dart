import 'package:flutter/material.dart';
import '../../data/demo_books.dart';
import '../../widgets/book_card.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});
  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String? cat;
  @override
  Widget build(BuildContext context) {
    final cats = {for (final b in demoBooks) b.category}.toList()..sort();
    final list = cat == null
        ? demoBooks
        : demoBooks.where((b) => b.category == cat).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Danh mục')),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, i) {
                final c = cats[i];
                final selected = c == cat;
                return ChoiceChip(
                  label: Text(c),
                  selected: selected,
                  onSelected: (_) => setState(() => cat = selected ? null : c),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemCount: cats.length,
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  mainAxisExtent: 290),
              itemCount: list.length,
              itemBuilder: (_, i) => BookCard(book: list[i]),
            ),
          ),
        ],
      ),
    );
  }
}
