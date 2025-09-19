import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thanh toán')),
      body: Center(
        child: FilledButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ð?t hàng thành công (demo)')));
            Navigator.popUntil(context, ModalRoute.withName('/home'));
          },
          child: const Text('Xác nh?n thanh toán'),
        ),
      ),
    );
  }
}
