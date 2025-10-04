import 'package:flutter/material.dart';

import 'package:flutter_clean_template/core/constants/app_constants.dart';

/// Enum para tipos de dispositivos
enum DeviceType { mobile, tablet, desktop }

/// Classe utilitária para responsividade
class Responsive {
  Responsive._();

  /// Retorna o tipo de dispositivo baseado na largura da tela
  static DeviceType getDeviceType(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < BreakpointConstants.mobile) {
      return DeviceType.mobile;
    } else if (width < BreakpointConstants.tablet) {
      return DeviceType.tablet;
    } else {
      return DeviceType.desktop;
    }
  }

  /// Verifica se é mobile
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < BreakpointConstants.mobile;
  }

  /// Verifica se é tablet
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= BreakpointConstants.mobile &&
        width < BreakpointConstants.tablet;
  }

  /// Verifica se é desktop
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= BreakpointConstants.tablet;
  }

  /// Retorna um valor baseado no tipo de dispositivo
  static T valueWhen<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    final deviceType = getDeviceType(context);
    switch (deviceType) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet ?? mobile;
      case DeviceType.desktop:
        return desktop ?? tablet ?? mobile;
    }
  }
}

/// Widget que renderiza conteúdo diferente baseado no tamanho da tela
class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    required this.mobile,
    this.tablet,
    this.desktop,
    super.key,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= BreakpointConstants.tablet) {
          return desktop ?? tablet ?? mobile;
        } else if (constraints.maxWidth >= BreakpointConstants.mobile) {
          return tablet ?? mobile;
        } else {
          return mobile;
        }
      },
    );
  }
}
