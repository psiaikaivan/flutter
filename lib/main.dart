import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'theme.dart';
import 'widgets/layout.dart';
import 'pages/splash_page.dart';
import 'pages/home_page.dart';
import 'pages/menu_page.dart';
import 'pages/recipes_page.dart';
import 'pages/chefs_page.dart';
import 'pages/contact_page.dart';

void main() => runApp(const LaCucinaApp());

final _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (c, s) => const SplashPage()),
    ShellRoute(
      builder: (context, state, child) => Layout(child: child),
      routes: [
        GoRoute(path: '/', builder: (c, s) => const HomePage()),
        GoRoute(path: '/menu', builder: (c, s) => const MenuPage()),
        GoRoute(path: '/recipes', builder: (c, s) => const RecipesPage()),
        GoRoute(path: '/chefs', builder: (c, s) => const ChefsPage()),
        GoRoute(path: '/contact', builder: (c, s) => const ContactPage()),
      ],
    ),
  ],
);

class LaCucinaApp extends StatelessWidget {
  const LaCucinaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'La Cucina',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      routerConfig: _router,
    );
  }
}
