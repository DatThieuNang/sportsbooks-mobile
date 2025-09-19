import 'package:flutter/material.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final demo = List.generate(6, (i) => 'Sách rất hay (#$i) • ★★★★☆');
    return Scaffold(
      appBar: AppBar(title: const Text('Đánh giá')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: demo.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (_, i) => ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: Text(demo[i]),
          subtitle: const Text('Cảm ơn đánh giá của bạn!'),
        ),
      ),
    );
  }
}
