import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'routes/app_router.dart';
import 'theme/app_theme.dart';
import 'state/app_state.dart';

void main() => runApp(const SportBooksApp());

class SportBooksApp extends StatelessWidget {
  const SportBooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: Consumer<AppState>(
        builder: (_, app, __) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'SportBooks',
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: app.isDark ? ThemeMode.dark : ThemeMode.light,
            onGenerateRoute: AppRouter.onGenerate,
          );
        },
      ),
    );
  }
}
