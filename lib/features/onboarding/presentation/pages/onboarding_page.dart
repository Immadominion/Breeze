import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../shared/widgets/breeze_button.dart';
import '../../../../shared/widgets/breeze_background.dart';
import '../../../../core/services/animation_service.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/constants/app_colors.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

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
                flex: 5,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                    child: AnimationService.getSprayItAnimation(
                      context: context,
                    ),
                  ),
                ),
              ),

              // Text content area
              Expanded(
                flex: 2,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Main heading
                      Text(
                        'Make It Rain With Solana.',
                        style: AppTypography.h1,
                      ),

                      const SizedBox(height: 16),

                      // Subtitle
                      Text(
                        'No cash at the party? No problem. Spray real money from your phone like the OG you are',
                        style: AppTypography.bodyLarge.copyWith(
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Circular next button
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Center(
                  child: BreezeGlassButton(
                    onPressed: () => context.go('/onboarding/second'),
                    icon: PhosphorIcon(
                      PhosphorIcons.arrowRight(),
                      color: AppColors.dark,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
