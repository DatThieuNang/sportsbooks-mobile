import 'package:flutter/material.dart';
import '../screens/home_modern_screen.dart';
import '../screens/book_detail_screen.dart';
import '../screens/not_found_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerate(RouteSettings s) {
    switch (s.name) {
      case '/':
        return _page(const HomeModernScreen());
      case '/book':
        final bookId = s.arguments as String;
        return _page(BookDetailScreen(bookId: bookId));
      default:
        return _page(const NotFoundScreen(message: '404  Route not found'));
    }
  }

  static void goToBook(BuildContext context, String id) {
    Navigator.of(context).pushNamed('/book', arguments: id);
  }

  static MaterialPageRoute _page(Widget child) =>
      MaterialPageRoute(builder: (_) => child);
}
