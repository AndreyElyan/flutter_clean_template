import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter_clean_template/core/config/env_config.dart';
import 'package:flutter_clean_template/core/config/router_config.dart';
import 'package:flutter_clean_template/core/di/injection.dart';
import 'package:flutter_clean_template/core/theme/app_theme.dart';
import 'package:flutter_clean_template/core/theme/theme_provider.dart';
import 'package:flutter_clean_template/core/utils/logger.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Carrega variáveis de ambiente
  await dotenv.load(fileName: '.env');

  // Configura injeção de dependências
  await configureDependencies();

  AppLogger.i('App iniciado - Ambiente: ${EnvConfig.appEnv}');

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeNotifierProvider);

    return ScreenUtilInit(
      designSize: const Size(375, 812), // iPhone 13 como referência
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: EnvConfig.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: themeMode,
          routerConfig: AppRouter.router,
        );
      },
    );
  }
}
