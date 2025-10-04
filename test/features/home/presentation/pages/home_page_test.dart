import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_clean_template/features/home/presentation/pages/home_page.dart';

void main() {
  group('HomePage', () {
    testWidgets('should display welcome message', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: HomePage())),
      );

      expect(find.text('Bem-vindo ao Template'), findsOneWidget);
      expect(
        find.text('Arquitetura limpa, modular e escalável'),
        findsOneWidget,
      );
    });

    testWidgets('should display settings button', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: HomePage())),
      );

      expect(find.byIcon(Icons.settings), findsOneWidget);
    });

    testWidgets('should display floating action button', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: HomePage())),
      );

      expect(find.byType(FloatingActionButton), findsOneWidget);
    });
  });
}
