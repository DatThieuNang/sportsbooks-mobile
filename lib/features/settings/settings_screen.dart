import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Chế độ tối'),
            value: app.isDark,
            onChanged: app.toggleTheme,
          ),
          const ListTile(
              leading: Icon(Icons.language),
              title: Text('Ngôn ngữ: Tiếng Việt')),
          ListTile(
            leading: const Icon(Icons.payments_outlined),
            title: const Text('Phương thức thanh toán'),
            onTap: () => Navigator.pushNamed(context, '/payments'),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Giới thiệu'),
            subtitle: const Text('SportBooks v1.0'),
          ),
        ],
      ),
    );
  }
}
