import 'package:flutter/material.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trung tâm hỗ trợ')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
              leading: Icon(Icons.help_outline),
              title: Text('Câu hỏi thường gặp')),
          ListTile(
              leading: Icon(Icons.chat_bubble_outline),
              title: Text('Liên hệ hỗ trợ')),
          ListTile(
              leading: Icon(Icons.policy_outlined),
              title: Text('Chính sách & Điều khoản')),
        ],
      ),
    );
  }
}
