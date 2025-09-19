import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:book_store_final/core/state/app_state.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});
  @override
  Widget build(BuildContext context) {
    final email = context.watch<AppState>().userEmail ?? '(Khách)';
    return Scaffold(
      appBar: AppBar(title: const Text('Cá nhân')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Ngu?i dùng: '),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, '/orders'),
              child: const Text('Xem don hàng'),
            ),
          ],
        ),
      ),
    );
  }
}
