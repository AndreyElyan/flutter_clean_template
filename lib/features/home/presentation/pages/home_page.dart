import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_clean_template/core/extensions/build_context_extensions.dart';

/// Home Page - Exemplo de página utilizando a estrutura do template
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Clean Template'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.flutter_dash,
              size: 100,
              color: context.colorScheme.primary,
            ),
            const SizedBox(height: 24),
            Text(
              'Bem-vindo ao Template',
              style: context.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'Arquitetura limpa, modular e escalável',
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 48),
            ElevatedButton.icon(
              onPressed: () {
                context.showSnackBar('Funcionalidade em desenvolvimento');
              },
              icon: const Icon(Icons.rocket_launch),
              label: const Text('Começar'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.showSnackBar('FAB pressionado!');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
