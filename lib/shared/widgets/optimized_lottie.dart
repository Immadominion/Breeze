import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Optimized Lottie animation widget with modern performance features
/// and responsive design principles
class OptimizedLottie extends StatefulWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final bool repeat;
  final bool autoPlay;
  final VoidCallback? onLoaded;
  final Widget? placeholder;
  final Widget? errorWidget;
  final Duration? animationDuration;
  final AnimationController? controller;
  final bool enableCache;
  final bool enableMergePaths;
  final bool reduceRasterCacheSize;
  final FrameRate? frameRate;

  const OptimizedLottie({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.repeat = true,
    this.autoPlay = true,
    this.onLoaded,
    this.placeholder,
    this.errorWidget,
    this.animationDuration,
    this.controller,
    this.enableCache = true,
    this.enableMergePaths = true,
    this.reduceRasterCacheSize = true,
    this.frameRate,
  });

  @override
  State<OptimizedLottie> createState() => _OptimizedLottieState();
}

class _OptimizedLottieState extends State<OptimizedLottie>
    with TickerProviderStateMixin {
  late AnimationController _internalController;
  bool _isLoaded = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _internalController =
        widget.controller ??
        AnimationController(
          duration: widget.animationDuration ?? const Duration(seconds: 2),
          vsync: this,
        );

    if (widget.autoPlay && widget.repeat) {
      _internalController.repeat();
    } else if (widget.autoPlay) {
      _internalController.forward();
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _internalController.dispose();
    }
    super.dispose();
  }

  Widget _buildPlaceholder() {
    return widget.placeholder ??
        Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: Colors.grey.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
            ),
          ),
        );
  }

  Widget _buildErrorWidget() {
    return widget.errorWidget ??
        Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.error_outline, color: Colors.red, size: 32),
        );
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return _buildErrorWidget();
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Lottie.asset(
        widget.assetPath,
        controller: _internalController,
        fit: widget.fit,
        repeat: widget.repeat,
        animate: widget.autoPlay,
        width: widget.width,
        height: widget.height,
        frameRate: widget.frameRate ?? FrameRate.max,
        options: LottieOptions(enableMergePaths: widget.enableMergePaths),
        // Performance optimizations
        delegates: LottieDelegates(
          values: [
            // Optimize animations for better performance
            if (widget.reduceRasterCacheSize)
              ValueDelegate.transformAnchorPoint(const [
                '**',
              ], value: const Offset(0.5, 0.5)),
          ],
        ),
        // Loading state with smooth transition
        frameBuilder: (context, child, composition) {
          if (composition != null) {
            if (!_isLoaded) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() => _isLoaded = true);
                  widget.onLoaded?.call();
                }
              });
            }
            return child
                .animate()
                .fadeIn(duration: 300.ms, curve: Curves.easeOut)
                .scale(
                  begin: const Offset(0.8, 0.8),
                  duration: 400.ms,
                  curve: Curves.easeOutBack,
                );
          }
          return _buildPlaceholder();
        },
        // Error handling
        errorBuilder: (context, error, stackTrace) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() => _hasError = true);
            }
          });
          return _buildErrorWidget();
        },
      ),
    );
  }
}

/// Predefined Lottie animation presets for common use cases
class LottiePresets {
  LottiePresets._();

  /// Responsive sizing based on screen size
  static double getResponsiveSize(BuildContext context, {double factor = 0.6}) {
    final screenSize = MediaQuery.of(context).size;
    final shortestSide = screenSize.shortestSide;
    return shortestSide * factor;
  }

  /// Hero animation for splash screen
  static Widget heroAnimation({
    required BuildContext context,
    required String assetPath,
    VoidCallback? onLoaded,
  }) {
    return OptimizedLottie(
      assetPath: assetPath,
      width: 120,
      height: 120,
      repeat: true,
      autoPlay: true,
      onLoaded: onLoaded,
      frameRate: FrameRate(60), // Smooth 60fps for hero animations
      placeholder: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: Colors.grey.withValues(alpha: 0.1),
        ),
        child: const Icon(Icons.water_drop, size: 60, color: Colors.grey),
      ),
    );
  }

  /// Onboarding animation with responsive sizing
  static Widget onboardingAnimation({
    required BuildContext context,
    required String assetPath,
    VoidCallback? onLoaded,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Use the available space but cap it at a reasonable size
        final maxSize = constraints.biggest.shortestSide;
        final size = (maxSize * 0.7).clamp(200.0, 300.0);

        return OptimizedLottie(
          assetPath: assetPath,
          width: size,
          height: size,
          fit: BoxFit.contain,
          repeat: true,
          autoPlay: true,
          onLoaded: onLoaded,
          frameRate: FrameRate(30),
          enableCache: true,
          enableMergePaths: true,
          reduceRasterCacheSize: true,
        );
      },
    );
  }

  /// Interactive animation with manual control
  static Widget interactiveAnimation({
    required BuildContext context,
    required String assetPath,
    required AnimationController controller,
    double? width,
    double? height,
  }) {
    return OptimizedLottie(
      assetPath: assetPath,
      controller: controller,
      width: width ?? getResponsiveSize(context, factor: 0.4),
      height: height ?? getResponsiveSize(context, factor: 0.4),
      autoPlay: false,
      repeat: false,
      frameRate: FrameRate(60), // High fps for interactive animations
    );
  }

  /// Background decoration animation (lower performance impact)
  static Widget backgroundDecoration({
    required String assetPath,
    double? width,
    double? height,
  }) {
    return OptimizedLottie(
      assetPath: assetPath,
      width: width,
      height: height,
      repeat: true,
      autoPlay: true,
      frameRate: FrameRate(15), // Lower fps for background elements
      enableCache: true,
      reduceRasterCacheSize: true,
    );
  }
}

/// Custom animation controller for complex Lottie interactions
class LottieAnimationController extends StatefulWidget {
  final String assetPath;
  final Widget Function(
    BuildContext context,
    AnimationController controller,
    LottieComposition? composition,
  )
  builder;
  final Duration? duration;

  const LottieAnimationController({
    super.key,
    required this.assetPath,
    required this.builder,
    this.duration,
  });

  @override
  State<LottieAnimationController> createState() =>
      _LottieAnimationControllerState();
}

class _LottieAnimationControllerState extends State<LottieAnimationController>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  LottieComposition? _composition;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration ?? const Duration(seconds: 2),
      vsync: this,
    );
    _loadComposition();
  }

  Future<void> _loadComposition() async {
    try {
      final composition = await AssetLottie(widget.assetPath).load();
      if (mounted) {
        setState(() {
          _composition = composition;
          _controller.duration = composition.duration;
        });
      }
    } catch (e) {
      // Handle loading error
      debugPrint('Error loading Lottie composition: $e');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _controller, _composition);
  }
}
