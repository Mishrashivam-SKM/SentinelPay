import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/app_durations.dart';
import '../features/auth/presentation/providers/auth_controller.dart';
import '../features/auth/presentation/providers/auth_state.dart';
import '../features/auth/presentation/pages/splash_page.dart';
import '../features/auth/presentation/pages/onboarding_page.dart';
import '../features/auth/presentation/pages/auth_page.dart';
import '../features/scanner/presentation/pages/qr_scanner_page.dart';
import '../features/analysis/presentation/pages/analysis_page.dart';
import '../features/analysis/domain/entities/risk_analysis_entity.dart';

class AppRouter {
  AppRouter._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String auth = '/auth';
  static const String dashboard = '/dashboard';
  static const String scanner = '/scanner';
  static const String analysis = '/analysis';
  static const String history = '/history';
  static const String settings = '/settings';

  // --- Transition Builders ---

  static CustomTransitionPage<void> _fadeRoute(Widget page, LocalKey key) {
    return CustomTransitionPage<void>(
      key: key,
      child: page,
      transitionDuration: AppDurations.fast,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: AppCurves.standard,
          ),
          child: child,
        );
      },
    );
  }

  static CustomTransitionPage<void> _slideFromBottomRoute(Widget page, LocalKey key) {
    return CustomTransitionPage<void>(
      key: key,
      child: page,
      transitionDuration: AppDurations.normal,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;

        final tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: AppCurves.standard),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final listenable = ValueNotifier<bool>(false);

  // Trigger go_router refresh when auth state changes
  ref.listen<AsyncValue<AuthState>>(authControllerProvider, (_, __) {
    listenable.value = !listenable.value;
  });

  return GoRouter(
    initialLocation: AppRouter.splash,
    debugLogDiagnostics: true,
    refreshListenable: listenable,
    errorBuilder: (context, state) => const _ErrorRoutePage(),
    
    redirect: (context, state) {
      final authAsync = ref.read(authControllerProvider);
      
      // If we are loading, we stay on splash
      if (authAsync.isLoading) return null;

      final authState = authAsync.valueOrNull ?? const AuthState.initial();
      
      final isAuth = authState.maybeWhen(authenticated: () => true, orElse: () => false);
      final isFirstLaunch = authState.maybeWhen(unauthenticated: (f) => f, orElse: () => false);
      final isUnauth = authState.maybeWhen(unauthenticated: (_) => true, orElse: () => false);
      final isInitial = authState.maybeWhen(initial: () => true, orElse: () => false);

      final goingToSplash = state.matchedLocation == AppRouter.splash;
      final goingToOnboarding = state.matchedLocation == AppRouter.onboarding;
      final goingToAuth = state.matchedLocation == AppRouter.auth;

      if (isInitial) return AppRouter.splash;

      if (isFirstLaunch && !goingToOnboarding) {
        return AppRouter.onboarding;
      }
      
      if (isUnauth && !isFirstLaunch && !goingToAuth) {
        return AppRouter.auth;
      }

      if (isAuth && (goingToSplash || goingToOnboarding || goingToAuth)) {
        return AppRouter.dashboard;
      }

      return null;
    },

    routes: [
      GoRoute(
        path: AppRouter.splash,
        pageBuilder: (context, state) => AppRouter._fadeRoute(
          const SplashPage(),
          state.pageKey,
        ),
      ),
      GoRoute(
        path: AppRouter.onboarding,
        pageBuilder: (context, state) => AppRouter._fadeRoute(
          const OnboardingPage(),
          state.pageKey,
        ),
      ),
      GoRoute(
        path: AppRouter.auth,
        pageBuilder: (context, state) => AppRouter._slideFromBottomRoute(
          const AuthPage(),
          state.pageKey,
        ),
      ),
      GoRoute(
        path: AppRouter.dashboard,
        pageBuilder: (context, state) => AppRouter._fadeRoute(
          const _PlaceholderPage(title: 'Dashboard'),
          state.pageKey,
        ),
      ),
      GoRoute(
        path: AppRouter.scanner,
        pageBuilder: (context, state) => AppRouter._slideFromBottomRoute(
          const QRScannerPage(),
          state.pageKey,
        ),
      ),
      GoRoute(
        path: AppRouter.analysis,
        pageBuilder: (context, state) {
          final analysis = state.extra as RiskAnalysisEntity?;
          if (analysis == null) {
            return AppRouter._fadeRoute(const _ErrorRoutePage(), state.pageKey);
          }
          return AppRouter._fadeRoute(
            AnalysisPage(analysis: analysis),
            state.pageKey,
          );
        },
      ),
      GoRoute(
        path: AppRouter.history,
        pageBuilder: (context, state) => MaterialPage<void>(
          key: state.pageKey,
          child: const _PlaceholderPage(title: 'Transaction History'),
        ),
      ),
      GoRoute(
        path: AppRouter.settings,
        pageBuilder: (context, state) => MaterialPage<void>(
          key: state.pageKey,
          child: const _PlaceholderPage(title: 'Settings'),
        ),
      ),
    ],
  );
});

class _PlaceholderPage extends StatelessWidget {
  final String title;

  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Semantics(
          label: '$title page',
          child: Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
    );
  }
}

class _ErrorRoutePage extends StatelessWidget {
  const _ErrorRoutePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Semantics(
          label: 'Page not found',
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 48,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Page not found',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
