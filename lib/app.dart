import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookStoreRoot extends StatelessWidget {
  final SharedPreferences prefs;
  const BookStoreRoot({super.key, required this.prefs});

  bool get _isLoggedIn => prefs.getString('user_email') != null;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cửa hàng Sách',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),

      // Việt hoá
      locale: const Locale('vi'),
      supportedLocales: const [Locale('vi')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,

      // Điều hướng cơ bản
      initialRoute: _isLoggedIn ? '/home' : '/login',
      routes: {
        '/login': (_) => const _LoginScreen(),
        '/home': (_) => const _HomeScreen(),
        '/cart': (_) => const _CartScreen(),
      },

      // Route sai
      onUnknownRoute: (_) => MaterialPageRoute(
        builder: (_) => const _BadRouteScreen(message: 'Route không tồn tại'),
      ),
    );
  }
}

// ==== Các màn hình mẫu để đảm bảo compile được ====

class _LoginScreen extends StatelessWidget {
  const _LoginScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đăng nhập')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
          child: const Text('Giả lập đăng nhập → Trang chủ'),
        ),
      ),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trang chủ')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/cart'),
          child: const Text('Đi tới giỏ hàng'),
        ),
      ),
    );
  }
}

class _CartScreen extends StatelessWidget {
  const _CartScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Giỏ hàng')),
      body: const Center(child: Text('Giỏ hàng trống')),
    );
  }
}

class _BadRouteScreen extends StatelessWidget {
  final String message;
  const _BadRouteScreen({required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lỗi điều hướng')),
      body: Center(child: Text(message)),
    );
  }
}
