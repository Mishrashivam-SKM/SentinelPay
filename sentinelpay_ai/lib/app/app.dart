import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/app_constants.dart';
import 'theme.dart';
import 'router.dart';

/// Root application widget
/// Configures MaterialApp.router with dark theme, go_router navigation, and Riverpod scope.
class SentinelPayApp extends ConsumerWidget {
  const SentinelPayApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,

      // Dark theme only (ADR-005)
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,

      // Navigation (go_router)
      routerConfig: router,

      // Accessibility
      showSemanticsDebugger: false,

      // Builder for global configuration
      builder: (context, child) {
        // Enforce system UI style on every route
        SystemChrome.setSystemUIOverlayStyle(
          const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            systemNavigationBarColor: Colors.black,
            systemNavigationBarIconBrightness: Brightness.light,
          ),
        );

        return MediaQuery(
          // Prevent system text scaling from breaking layouts
          // but still respect accessibility settings
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(
              MediaQuery.of(context).textScaler.scale(1.0).clamp(0.8, 1.4),
            ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
