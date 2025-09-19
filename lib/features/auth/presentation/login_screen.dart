import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:book_store_final/core/state/app_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailC = TextEditingController(text: 'demo@example.com');
  final passC = TextEditingController(text: '123456');

  @override
  void dispose() {
    emailC.dispose();
    passC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = const SizedBox(height: 12);
    return Scaffold(
      appBar: AppBar(title: const Text('Ðang nh?p')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: emailC, decoration: const InputDecoration(labelText: 'Email')),
                spacing,
                TextField(controller: passC, decoration: const InputDecoration(labelText: 'M?t kh?u'), obscureText: true),
                spacing,
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () async {
                      await context.read<AppState>().login(emailC.text.trim());
                      if (context.mounted) {
                        Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
                      }
                    },
                    child: const Text('Ðang nh?p'),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/register'),
                  child: const Text('Chua có tài kho?n? Ðang ký'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
