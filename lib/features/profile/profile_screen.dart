import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cá nhân')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
              leading: CircleAvatar(child: Icon(Icons.person)),
              title: Text('Khách SportBooks')),
          Divider(),
          ListTile(
              leading: Icon(Icons.location_on_outlined),
              title: Text('Địa chỉ giao hàng')),
          ListTile(
              leading: Icon(Icons.security_outlined),
              title: Text('Bảo mật & Quyền riêng tư')),
        ],
      ),
    );
  }
}
