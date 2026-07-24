import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../providers/auth_controller.dart';

/// Secure onboarding flow presenting zero-cost AI value proposition
/// and requesting biometric enrollment.
class OnboardingPage extends ConsumerWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading || 
        (authState.valueOrNull?.maybeWhen(
          authenticating: () => true,
          orElse: () => false,
        ) ?? false);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),
              const Icon(
                Icons.security_rounded,
                size: 64,
                color: AppColors.primary,
              ),
              const SizedBox(height: 32),
              Text(
                'Bank-grade AI\nSecurity on Device.',
                style: AppTypography.display.copyWith(
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'SentinelPay analyzes UPI transactions locally with zero network latency to block fraud in <300ms.',
                style: AppTypography.body.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.fingerprint, color: AppColors.primary),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'Secure your local vault with biometrics to continue.',
                        style: AppTypography.caption,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                text: 'Enable Biometrics',
                onPressed: () {
                  ref.read(authControllerProvider.notifier).completeOnboarding();
                },
                isLoading: isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
