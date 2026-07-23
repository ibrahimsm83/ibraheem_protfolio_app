import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'shared/navigation/main_shell.dart';

class IbraheemPortfolioApp extends StatefulWidget {
  const IbraheemPortfolioApp({super.key});

  @override
  State<IbraheemPortfolioApp> createState() => _IbraheemPortfolioAppState();
}

class _IbraheemPortfolioAppState extends State<IbraheemPortfolioApp> {
  ThemeMode _mode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _mode = _mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Muhammad Ibraheem — Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _mode,
      home: MainShell(onToggleTheme: _toggleTheme, themeMode: _mode),
    );
  }
}
