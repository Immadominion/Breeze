import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../shared/widgets/breeze_button.dart';
import '../../../../shared/widgets/breeze_background.dart';
import '../../../../core/services/animation_service.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/constants/app_colors.dart';

class OnboardingSecondPage extends StatelessWidget {
  const OnboardingSecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BreezeScaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Animation area
              Expanded(
                flex: 9,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                    child: AnimationService.getBreezeAnimation(
                      context: context,
                    ),
                  ),
                ),
              ),

              // Text content area
              Expanded(
                flex: 3,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Main heading
                      Text('Dive In With Breeze.', style: AppTypography.h1),

                      const SizedBox(height: 8),

                      // Subtitle
                      Text(
                        'Wedding? Club? Birthday bash? \nBe the legend who never runs out of money to throw. Your phone is now your money gun.',
                        softWrap: true,
                        textAlign: TextAlign.justify,
                        style: AppTypography.bodyLarge.copyWith(
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Buttons area
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Gmail login button — now goes straight to Spray screen
                    BreezeButton(
                      onPressed: () => context.go('/spray'),
                      text: 'Continue with Gmail',
                      variant: ButtonVariant.primary,
                      fullWidth: true,
                      icon: PhosphorIcon(
                        PhosphorIcons.googleLogo(),
                        color: AppColors.white,
                        size: 20,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Terms copy (replaces "Already have an account?")
                    Text(
                      'By signing in, you accept all our terms and conditions.',
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.secondaryText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
