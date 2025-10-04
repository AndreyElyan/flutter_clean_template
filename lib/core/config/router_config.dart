import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_clean_template/features/home/presentation/pages/home_page.dart';
import 'package:flutter_clean_template/features/settings/presentation/pages/settings_page.dart';

/// Configuração de rotas da aplicação
class AppRouter {
  AppRouter._();

  static const String home = '/';
  static const String settings = '/settings';

  static final GoRouter router = GoRouter(
    initialLocation: home,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: home,
        name: 'home',
        pageBuilder: (context, state) =>
            MaterialPage(key: state.pageKey, child: const HomePage()),
      ),
      GoRoute(
        path: settings,
        name: 'settings',
        pageBuilder: (context, state) =>
            MaterialPage(key: state.pageKey, child: const SettingsPage()),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Página não encontrada: ${state.uri.path}')),
    ),
  );
}
