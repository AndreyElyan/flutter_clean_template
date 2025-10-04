import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_clean_template/core/extensions/build_context_extensions.dart';
import 'package:flutter_clean_template/core/theme/theme_provider.dart';

/// Settings Page - Exemplo de página de configurações
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          _buildSection(
            context,
            title: 'Aparência',
            children: [
              SwitchListTile(
                title: const Text('Tema Escuro'),
                subtitle: const Text('Alterna entre tema claro e escuro'),
                secondary: Icon(
                  themeMode == ThemeMode.dark
                      ? Icons.dark_mode
                      : Icons.light_mode,
                ),
                value: themeMode == ThemeMode.dark,
                onChanged: (value) {
                  ref.read(themeModeNotifierProvider.notifier).toggleTheme();
                },
              ),
            ],
          ),
          _buildSection(
            context,
            title: 'Sobre',
            children: [
              const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('Versão'),
                subtitle: Text('1.0.0+1'),
              ),
              const ListTile(
                leading: Icon(Icons.code),
                title: Text('Template'),
                subtitle: Text('Flutter Clean Architecture'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: context.textTheme.titleMedium?.copyWith(
              color: context.colorScheme.primary,
            ),
          ),
        ),
        ...children,
        const Divider(),
      ],
    );
  }
}
