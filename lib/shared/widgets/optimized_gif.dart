import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Optimized GIF animation widget with performance optimizations and modern features
class OptimizedGif extends StatefulWidget {
  const OptimizedGif({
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
    this.enableCache = true,
    this.alignment = Alignment.center,
    this.filterQuality = FilterQuality.medium,
  });

  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final bool repeat;
  final bool autoPlay;
  final VoidCallback? onLoaded;
  final Widget? placeholder;
  final Widget? errorWidget;
  final bool enableCache;
  final Alignment alignment;
  final FilterQuality filterQuality;

  @override
  State<OptimizedGif> createState() => _OptimizedGifState();
}

class _OptimizedGifState extends State<OptimizedGif>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  bool _isLoaded = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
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

  void _onImageLoaded() {
    if (!_isLoaded && mounted) {
      setState(() => _isLoaded = true);
      _fadeController.forward();
      widget.onLoaded?.call();
    }
  }

  void _onImageError() {
    if (!_hasError && mounted) {
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return _buildErrorWidget();
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        alignment: widget.alignment,
        children: [
          // Placeholder
          if (!_isLoaded) _buildPlaceholder(),

          // GIF Image with fade-in animation
          AnimatedBuilder(
            animation: _fadeController,
            builder: (context, child) {
              return Opacity(opacity: _fadeController.value, child: child);
            },
            child: Image.asset(
              widget.assetPath,
              width: widget.width,
              height: widget.height,
              fit: widget.fit,
              alignment: widget.alignment,
              filterQuality: widget.filterQuality,
              cacheWidth: widget.enableCache && widget.width != null
                  ? widget.width!.round()
                  : null,
              cacheHeight: widget.enableCache && widget.height != null
                  ? widget.height!.round()
                  : null,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (wasSynchronouslyLoaded || frame != null) {
                  // Call onLoaded when first frame is available
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _onImageLoaded();
                  });
                  return child;
                }
                return _buildPlaceholder();
              },
              errorBuilder: (context, error, stackTrace) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _onImageError();
                });
                return _buildErrorWidget();
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Predefined GIF animation presets for common use cases
class GifPresets {
  GifPresets._();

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
    return OptimizedGif(
          assetPath: assetPath,
          width: 120,
          height: 120,
          repeat: true,
          autoPlay: true,
          onLoaded: onLoaded,
          filterQuality: FilterQuality.high,
          placeholder: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.grey.withValues(alpha: 0.1),
            ),
            child: const Icon(Icons.water_drop, size: 60, color: Colors.grey),
          ),
        )
        .animate()
        .fadeIn(duration: 300.ms, curve: Curves.easeOut)
        .scale(
          begin: const Offset(0.8, 0.8),
          duration: 400.ms,
          curve: Curves.easeOutBack,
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
        // Calculate available space considering aspect ratio
        final availableHeight =
            constraints.maxHeight * 0.7; // Use 70% of available height
        final availableWidth =
            constraints.maxWidth * 0.8; // Use 80% of available width

        // Choose the smaller dimension to ensure fitting within container
        final size = math
            .min(availableHeight, availableWidth)
            .clamp(150.0, 280.0);

        return OptimizedGif(
              assetPath: assetPath,
              width: size,
              height: size,
              fit: BoxFit.contain,
              repeat: true,
              autoPlay: true,
              onLoaded: onLoaded,
              filterQuality: FilterQuality.medium,
              enableCache: true,
            )
            .animate()
            .fadeIn(duration: 300.ms, curve: Curves.easeOut)
            .scale(
              begin: const Offset(0.9, 0.9),
              duration: 500.ms,
              curve: Curves.easeOutBack,
            );
      },
    );
  }

  /// Interactive animation with manual control
  static Widget interactiveAnimation({
    required BuildContext context,
    required String assetPath,
    double? width,
    double? height,
  }) {
    return OptimizedGif(
      assetPath: assetPath,
      width: width ?? getResponsiveSize(context, factor: 0.4),
      height: height ?? getResponsiveSize(context, factor: 0.4),
      autoPlay: true,
      repeat: true,
      filterQuality: FilterQuality.high,
    );
  }

  /// Background decoration animation
  static Widget backgroundDecoration({
    required String assetPath,
    double? width,
    double? height,
  }) {
    return OptimizedGif(
      assetPath: assetPath,
      width: width ?? 200,
      height: height ?? 200,
      fit: BoxFit.cover,
      autoPlay: true,
      repeat: true,
      filterQuality: FilterQuality.low, // Lower quality for background
      alignment: Alignment.center,
    );
  }

  /// Micro interaction animation
  static Widget microInteraction({
    required String assetPath,
    double size = 32,
    VoidCallback? onLoaded,
  }) {
    return OptimizedGif(
      assetPath: assetPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      autoPlay: true,
      repeat: false, // Usually micro interactions play once
      onLoaded: onLoaded,
      filterQuality: FilterQuality.high,
    );
  }
}
