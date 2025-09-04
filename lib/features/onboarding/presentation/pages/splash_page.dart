// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../shared/widgets/breeze_background.dart';
import '../../../../core/services/animation_service.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late AnimationController _fadeInController;
  late AnimationController _fadeOutController;
  late Animation<double> _fadeIn;
  late Animation<double> _fadeOut;

  @override
  void initState() {
    super.initState();

    // Initialize animation controller for fade-in effect
    _fadeInController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    // Initialize animation controller for fade-out effect
    _fadeOutController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(_fadeInController);
    _fadeOut = Tween<double>(begin: 1.0, end: 0.0).animate(_fadeOutController);

    // Start the fade-in animation after a brief delay
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _fadeInController.forward();
      }
    });

    _navigateToOnboarding();
  }

  @override
  void dispose() {
    _fadeInController.dispose();
    _fadeOutController.dispose();
    super.dispose();
  }

  void _navigateToOnboarding() async {
    // Wait to show splash content
    await Future.delayed(const Duration(milliseconds: 2000));

    // Start fade out animation before navigation
    if (mounted) {
      await _fadeOutController.forward();
      // Navigate after fade completes using Go Router
      if (mounted) {
        context.go('/onboarding');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive sizing
    final screenSize = MediaQuery.of(context).size;
    final isSmallDevice = screenSize.height < 700;

    return BreezeScaffold(
      body: SafeArea(
        child: AnimatedBuilder(
          animation: Listenable.merge([_fadeInController, _fadeOutController]),
          builder: (context, child) {
            // Calculate the current opacity based on both animations
            double opacity = _fadeIn.value * (1 - _fadeOutController.value);

            return Opacity(opacity: opacity, child: child);
          },
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animation with appropriate size for device
                  SizedBox(
                    height: isSmallDevice
                        ? screenSize.height * 0.15
                        : screenSize.height * 0.20,
                    child: AnimationService.getHeroAnimation(
                      context: context,
                      onLoaded: () {
                        // Animation loaded callback
                      },
                    ),
                  ),

                  // App name with shimmer effect
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [
                        AppColors.gold,
                        Color(0xFFFFA500),
                        AppColors.gold,
                      ],
                      stops: [0.0, 0.5, 1.0],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      tileMode: TileMode.mirror,
                    ).createShader(bounds),
                    child: Text(
                      'Breeze',
                      style: AppTypography.h1.copyWith(
                        fontSize: isSmallDevice ? 30 : 36,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  // Tagline with improved styling
                  Text(
                    'Spray Money With Style',
                    style: AppTypography.bodyLarge.copyWith(
                      color: AppColors.secondaryText,
                      fontSize: isSmallDevice ? 14 : 20,
                      letterSpacing: 0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
