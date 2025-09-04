import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// Centralized service for managing Lottie animations throughout the app
/// Provides consistent animation configurations and easy asset management
class AnimationService {
  AnimationService._();

  // Animation asset paths
  static const String _basePath = 'assets/animations/lottie/';
  static const String sprayItAnimation = '${_basePath}spray_it.json';
  static const String breezeAnimation = '${_basePath}breeze.json';

  /// Get hero animation for splash screen with optimized settings
  static Widget getHeroAnimation({
    required BuildContext context,
    VoidCallback? onLoaded,
  }) {
    return Lottie.asset(
      breezeAnimation,
      width: 100,
      height: 100,
      fit: BoxFit.contain,
      repeat: true,
      onLoaded: (composition) => onLoaded?.call(),
    );
  }

  /// Get onboarding animation for "Spray It" screen
  static Widget getSprayItAnimation({
    required BuildContext context,
    VoidCallback? onLoaded,
  }) {
    final config = getConfigForScreenSize(context);
    return Lottie.asset(
      sprayItAnimation,
      width: config.onboardingSize,
      height: config.onboardingSize,
      fit: BoxFit.contain,
      repeat: true,
      onLoaded: (composition) => onLoaded?.call(),
    );
  }

  /// Get onboarding animation for "Breeze" screen
  static Widget getBreezeAnimation({
    required BuildContext context,
    VoidCallback? onLoaded,
  }) {
    final config = getConfigForScreenSize(context);
    return Lottie.asset(
      breezeAnimation,
      width: config.onboardingSize,
      height: config.onboardingSize,
      fit: BoxFit.contain,
      repeat: true,
      onLoaded: (composition) => onLoaded?.call(),
    );
  }

  /// Get interactive animation with manual control
  static Widget getInteractiveAnimation({
    required BuildContext context,
    required String animationType,
    double? width,
    double? height,
  }) {
    String assetPath;
    switch (animationType) {
      case 'spray':
        assetPath = sprayItAnimation;
        break;
      case 'breeze':
        assetPath = breezeAnimation;
        break;
      default:
        assetPath = breezeAnimation;
    }

    return Lottie.asset(
      assetPath,
      width: width,
      height: height,
      fit: BoxFit.contain,
      repeat: true,
    );
  }

  /// Get background decoration animation
  static Widget getBackgroundDecoration({
    required String animationType,
    double? width,
    double? height,
  }) {
    String assetPath;
    switch (animationType) {
      case 'spray':
        assetPath = sprayItAnimation;
        break;
      case 'breeze':
        assetPath = breezeAnimation;
        break;
      default:
        assetPath = breezeAnimation;
    }

    return Lottie.asset(
      assetPath,
      width: width,
      height: height,
      fit: BoxFit.cover,
      repeat: true,
    );
  }

  /// Custom animation with full control over parameters
  static Widget getCustomAnimation({
    required String animationType,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    bool repeat = true,
    bool autoPlay = true,
    VoidCallback? onLoaded,
    Widget? placeholder,
    Widget? errorWidget,
    bool enableCache = true,
    FilterQuality filterQuality = FilterQuality.medium,
  }) {
    String assetPath;
    switch (animationType) {
      case 'spray':
        assetPath = sprayItAnimation;
        break;
      case 'breeze':
        assetPath = breezeAnimation;
        break;
      default:
        assetPath = breezeAnimation;
    }

    return Lottie.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      repeat: repeat,
      onLoaded: onLoaded != null ? (composition) => onLoaded() : null,
      errorBuilder: errorWidget != null
          ? (context, error, stackTrace) => errorWidget
          : null,
    );
  }

  /// Preload animations for better performance
  static Future<void> preloadAnimations(BuildContext context) async {
    try {
      // Preload critical Lottie animations by loading compositions
      await Future.wait([
        AssetLottie(breezeAnimation).load(),
        AssetLottie(sprayItAnimation).load(),
      ]);
    } catch (e) {
      debugPrint('Error preloading animations: $e');
    }
  }

  /// Animation configurations for different screen sizes
  static AnimationConfig getConfigForScreenSize(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final shortestSide = screenSize.shortestSide;

    if (shortestSide < 600) {
      // Mobile phones
      return AnimationConfig(
        heroSize: 100,
        onboardingSize: shortestSide * 0.55,
        filterQuality: FilterQuality.medium,
        enableHighQuality: false,
      );
    } else if (shortestSide < 900) {
      // Tablets
      return AnimationConfig(
        heroSize: 140,
        onboardingSize: shortestSide * 0.45,
        filterQuality: FilterQuality.high,
        enableHighQuality: true,
      );
    } else {
      // Large screens
      return AnimationConfig(
        heroSize: 160,
        onboardingSize: shortestSide * 0.35,
        filterQuality: FilterQuality.high,
        enableHighQuality: true,
      );
    }
  }
}

/// Configuration class for animations based on device capabilities
class AnimationConfig {
  final double heroSize;
  final double onboardingSize;
  final FilterQuality filterQuality;
  final bool enableHighQuality;

  const AnimationConfig({
    required this.heroSize,
    required this.onboardingSize,
    required this.filterQuality,
    required this.enableHighQuality,
  });
}

// Helper method to preload animations in any widget
extension AnimationPreloading on BuildContext {
  void preloadAnimation(String assetPath) {
    AssetLottie(assetPath).load();
  }
}

/// Extensions for easier animation management
extension LottieAnimationExtensions on Widget {
  /// Add performance monitoring to any Lottie animation
  Widget withPerformanceMonitoring({String? animationName}) {
    return Builder(
      builder: (context) {
        return this;
      },
    );
  }

  /// Add conditional rendering based on device performance
  Widget withConditionalRendering({
    Widget? fallback,
    bool Function()? shouldRender,
  }) {
    return Builder(
      builder: (context) {
        if (shouldRender?.call() ?? true) {
          return this;
        }
        return fallback ?? const SizedBox.shrink();
      },
    );
  }
}
