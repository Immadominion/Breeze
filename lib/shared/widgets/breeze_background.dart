import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:math' as math;

/// Reusable background that matches the app's design with blurred circles
class BreezeBackground extends StatelessWidget {
  final Widget child;
  final bool includeTopSafeArea;
  final bool includeBottomSafeArea;
  final bool showDotTexture;
  final double dotSize;
  final double dotSpacing;
  final double dotOpacity;

  const BreezeBackground({
    super.key,
    required this.child,
    this.includeTopSafeArea = true,
    this.includeBottomSafeArea = true,
    this.showDotTexture = true,
    this.dotSize = 1.0,
    this.dotSpacing = 20.0,
    this.dotOpacity = 0.03,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF121212), // Base dark background
      child: Stack(
        children: [
          // Dot texture overlay
          if (showDotTexture)
            Positioned.fill(
              child: CustomPaint(
                painter: DotTexturePainter(
                  dotSize: dotSize,
                  spacing: dotSpacing,
                  opacity: dotOpacity,
                ),
              ),
            ),
          
          // Ellipse 2 - Top purple circle (larger, positioned top-center-right)
          Positioned(
            top: -104,
            left: 74,
            child: Container(
              width: 422,
              height: 422,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0x5C6B46C1), // #6B46C15C (opacity 0.36 from SVG)
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 138,
                  sigmaY: 138,
                ), // 276px/2 = 138
                child: const SizedBox(),
              ),
            ),
          ),

          // Ellipse 4 - Bottom left purple circle
          Positioned(
            top: 678,
            left: -155,
            child: Container(
              width: 361,
              height: 361,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xE86B46C1), // #6B46C1E8 (opacity 0.91 from SVG)
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 138, sigmaY: 138),
                child: const SizedBox(),
              ),
            ),
          ),

          // Ellipse 6 - Bottom left gold circle
          Positioned(
            top: 569,
            left: -211,
            child: Container(
              width: 361,
              height: 361,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromARGB(
                  81,
                  255,
                  217,
                  0,
                ), // #FFD70066 (opacity 0.4 from SVG)
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 138, sigmaY: 138),
                child: const SizedBox(),
              ),
            ),
          ),

          // Content layer
          includeTopSafeArea || includeBottomSafeArea
              ? SafeArea(
                  top: includeTopSafeArea,
                  bottom: includeBottomSafeArea,
                  child: child,
                )
              : child,
        ],
      ),
    );
  }
}

/// A scaffold with the Breeze gradient background applied
class BreezeScaffold extends StatelessWidget {
  final Widget? body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? drawer;
  final Widget? endDrawer;
  final bool extendBodyBehindAppBar;
  final bool extendBody;
  final Color? backgroundColor;
  final bool resizeToAvoidBottomInset;

  const BreezeScaffold({
    super.key,
    this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.drawer,
    this.endDrawer,
    this.extendBodyBehindAppBar = false,
    this.extendBody = false,
    this.backgroundColor,
    this.resizeToAvoidBottomInset = true,
  });

  @override
  Widget build(BuildContext context) {
    return BreezeBackground(
      includeTopSafeArea: false,
      includeBottomSafeArea: false,
      child: Scaffold(
        backgroundColor: backgroundColor ?? Colors.transparent,
        appBar: appBar,
        body: body,
        bottomNavigationBar: bottomNavigationBar,
        floatingActionButton: floatingActionButton,
        floatingActionButtonLocation: floatingActionButtonLocation,
        drawer: drawer,
        endDrawer: endDrawer,
        extendBodyBehindAppBar: extendBodyBehindAppBar,
        extendBody: extendBody,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      ),
    );
  }
}

/// Background design constants for reuse
class BreezeGradients {
  BreezeGradients._();

  /// Base dark background color
  static const Color baseBackground = Color(0xFF121212);

  /// Top purple circle color and properties
  static const Color topPurpleCircle = Color(0x5C6B46C1); // #6B46C15C
  static const double topCircleSize = 422;
  static const Offset topCirclePosition = Offset(74, -104);

  /// Bottom left purple circle color and properties
  static const Color bottomPurpleCircle = Color(0xE86B46C1); // #6B46C1E8
  static const double bottomPurpleCircleSize = 361;
  static const Offset bottomPurplePosition = Offset(-155, 678);

  /// Bottom left gold circle color and properties
  static const Color bottomGoldCircle = Color(0x66FFD700); // #FFD70066
  static const double bottomGoldCircleSize = 361;
  static const Offset bottomGoldPosition = Offset(-211, 569);

  /// Blur amount for all circles (converted from 276px backdrop-filter)
  static const double blurAmount = 138; // 276px / 2

  /// Dot texture configuration
  static const double defaultDotSize = 1.0;
  static const double defaultDotSpacing = 20.0;
  static const double defaultDotOpacity = 0.03;
  static const double denseDotSpacing = 15.0;
  static const double sparseDotSpacing = 30.0;
  static const double subtleDotOpacity = 0.02;
  static const double visibleDotOpacity = 0.05;

  /// Subtle overlay gradient for cards (can still be used for UI elements)
  static const LinearGradient cardOverlay = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 1.0],
    colors: [
      Color(0x20FFFFFF), // Subtle white overlay
      Color(0x05FFFFFF), // Very subtle white
    ],
  );

  /// Button gradient variant that complements the background
  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF6B46C1), // Purple from circles
      Color(0xFFFFD700), // Gold from circles
    ],
  );
}

/// Custom painter for creating a subtle dot texture overlay
class DotTexturePainter extends CustomPainter {
  final double dotSize;
  final double spacing;
  final Color dotColor;
  final double opacity;

  DotTexturePainter({
    this.dotSize = 1.0,
    this.spacing = 20.0,
    this.dotColor = Colors.white,
    this.opacity = 0.03,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = dotColor.withValues(alpha: opacity)
      ..style = PaintingStyle.fill;

    // Create a subtle dot pattern
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        // Add some randomness to make it look more organic
        final offsetX = x + (math.sin(y * 0.1) * 2);
        final offsetY = y + (math.cos(x * 0.1) * 2);
        
        canvas.drawCircle(
          Offset(offsetX, offsetY),
          dotSize,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
