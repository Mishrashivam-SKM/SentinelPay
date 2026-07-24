import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../providers/auth_controller.dart';

/// The splash page acts as the initial routing interceptor.
/// It displays the logo while AuthController restores the session
/// and go_router automatically redirects based on state changes.
class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // We optionally listen to AuthController here if go_router's 
    // redirect needs a little help, but typically the router listens to the provider.
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Placeholder for actual SVG logo
            const Icon(
              Icons.shield_moon_rounded,
              size: 80,
              color: AppColors.primary,
            ),
            const SizedBox(height: 24),
            const Text(
              'SentinelPay',
              style: AppTypography.display,
            ),
            const SizedBox(height: 8),
            Text(
              'AI Fraud Intelligence',
              style: AppTypography.body.copyWith(
                color: AppColors.textSecondary,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 48),
            if (authState.isLoading)
              const CircularProgressIndicator(color: AppColors.primary),
            if (authState.hasError)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Error initializing app: ${authState.error}',
                  style: const TextStyle(color: AppColors.error),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
