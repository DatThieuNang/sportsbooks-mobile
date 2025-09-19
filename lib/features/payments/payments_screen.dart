import 'package:flutter/material.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thanh toán')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
              leading: Icon(Icons.credit_card), title: Text('Thẻ tín dụng')),
          ListTile(
              leading: Icon(Icons.account_balance_wallet_outlined),
              title: Text('Ví nội địa')),
          ListTile(
              leading: Icon(Icons.account_balance_outlined),
              title: Text('Chuyển khoản')),
          SizedBox(height: 8),
          Text('Demo: chức năng thanh toán thật sẽ kết nối cổng sau.'),
        ],
      ),
    );
  }
}
