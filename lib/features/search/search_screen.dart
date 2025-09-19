import 'package:flutter/material.dart';
import '../../data/demo_books.dart';
import '../../widgets/book_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String q = '';
  @override
  Widget build(BuildContext context) {
    final items = demoBooks.where((b) {
      final s = '${b.title} ${b.titleVi ?? ''} ${b.author} ${b.category}'
          .toLowerCase();
      return s.contains(q.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Tìm kiếm')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search), hintText: 'Từ khóa...'),
              onChanged: (v) => setState(() => q = v),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  mainAxisExtent: 290),
              itemCount: items.length,
              itemBuilder: (_, i) => BookCard(book: items[i], width: 170),
            ),
          ),
        ],
      ),
    );
  }
}
