import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/app_state.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Thông báo')),
      body: app.notifications.isEmpty
          ? const Center(child: Text('Chưa có thông báo'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: app.notifications.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (_, i) => ListTile(
                leading: const Icon(Icons.notifications),
                title: Text(app.notifications[i]),
              ),
            ),
    );
  }
}
