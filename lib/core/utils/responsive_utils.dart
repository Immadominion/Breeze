import 'package:flutter/material.dart';

/// Responsive design utilities for consistent layout across different screen sizes
/// Follows Material Design breakpoints and accessibility guidelines
class ResponsiveUtils {
  ResponsiveUtils._();

  // Breakpoints based on Material Design guidelines
  static const double mobileMaxWidth = 600;
  static const double tabletMaxWidth = 1200;
  static const double desktopMinWidth = 1200;

  // Screen size categories
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobileMaxWidth;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileMaxWidth && width < tabletMaxWidth;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= desktopMinWidth;

  // Responsive values
  static T responsive<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context) && desktop != null) return desktop;
    if (isTablet(context) && tablet != null) return tablet;
    return mobile;
  }

  // Common responsive measurements
  static double getHorizontalPadding(BuildContext context) {
    return responsive(context, mobile: 16.0, tablet: 24.0, desktop: 32.0);
  }

  static double getVerticalPadding(BuildContext context) {
    return responsive(context, mobile: 16.0, tablet: 20.0, desktop: 24.0);
  }

  static double getMaxContentWidth(BuildContext context) {
    return responsive(
      context,
      mobile: double.infinity,
      tablet: 800.0,
      desktop: 1200.0,
    );
  }

  // Animation size calculations
  static double getAnimationSize(BuildContext context, {double factor = 0.6}) {
    final screenSize = MediaQuery.of(context).size;
    final shortestSide = screenSize.shortestSide;

    return responsive(
      context,
      mobile: shortestSide * (factor * 0.9), // Slightly smaller on mobile
      tablet: shortestSide * (factor * 0.8),
      desktop: shortestSide * (factor * 0.6),
    );
  }

  // Font scaling
  static double getScaledFontSize(BuildContext context, double baseSize) {
    final scale = responsive(context, mobile: 1.0, tablet: 1.1, desktop: 1.2);
    return baseSize * scale;
  }

  // Button sizing
  static double getButtonHeight(BuildContext context) {
    return responsive(
      context,
      mobile: 55.0, // Figma specs
      tablet: 60.0,
      desktop: 65.0,
    );
  }

  static EdgeInsets getButtonPadding(BuildContext context) {
    return responsive(
      context,
      mobile: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      tablet: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      desktop: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
    );
  }

  // Card and container sizing
  static double getBorderRadius(
    BuildContext context, {
    double baseRadius = 12,
  }) {
    return responsive(
      context,
      mobile: baseRadius,
      tablet: baseRadius * 1.2,
      desktop: baseRadius * 1.4,
    );
  }

  static EdgeInsets getCardPadding(BuildContext context) {
    return responsive(
      context,
      mobile: const EdgeInsets.all(16),
      tablet: const EdgeInsets.all(20),
      desktop: const EdgeInsets.all(24),
    );
  }

  // Performance settings based on device capabilities
  static bool shouldUseHighQualityAnimations(BuildContext context) {
    return responsive(context, mobile: false, tablet: true, desktop: true);
  }

  static int getAnimationFrameRate(BuildContext context) {
    return responsive(context, mobile: 30, tablet: 45, desktop: 60);
  }
}

/// Mixin for widgets that need responsive behavior
mixin ResponsiveMixin<T extends StatefulWidget> on State<T> {
  late MediaQueryData _mediaQuery;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _mediaQuery = MediaQuery.of(context);
  }

  bool get isMobile => ResponsiveUtils.isMobile(context);
  bool get isTablet => ResponsiveUtils.isTablet(context);
  bool get isDesktop => ResponsiveUtils.isDesktop(context);

  double get screenWidth => _mediaQuery.size.width;
  double get screenHeight => _mediaQuery.size.height;
  double get shortestSide => _mediaQuery.size.shortestSide;
  double get longestSide => _mediaQuery.size.longestSide;

  // Quick access to responsive utilities
  R responsive<R>({required R mobile, R? tablet, R? desktop}) {
    return ResponsiveUtils.responsive(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  // Common measurements
  double get horizontalPadding => ResponsiveUtils.getHorizontalPadding(context);
  double get verticalPadding => ResponsiveUtils.getVerticalPadding(context);
  double get maxContentWidth => ResponsiveUtils.getMaxContentWidth(context);
  double get buttonHeight => ResponsiveUtils.getButtonHeight(context);

  // Animation helpers
  double getAnimationSize({double factor = 0.6}) =>
      ResponsiveUtils.getAnimationSize(context, factor: factor);

  bool get shouldUseHighQualityAnimations =>
      ResponsiveUtils.shouldUseHighQualityAnimations(context);

  int get animationFrameRate => ResponsiveUtils.getAnimationFrameRate(context);

  // Safe area helpers
  EdgeInsets get safeAreaPadding => _mediaQuery.padding;
  double get statusBarHeight => _mediaQuery.padding.top;
  double get bottomBarHeight => _mediaQuery.padding.bottom;
}

/// Responsive builder widget for declarative responsive layouts
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, DeviceType deviceType) builder;

  const ResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    DeviceType deviceType;
    if (ResponsiveUtils.isMobile(context)) {
      deviceType = DeviceType.mobile;
    } else if (ResponsiveUtils.isTablet(context)) {
      deviceType = DeviceType.tablet;
    } else {
      deviceType = DeviceType.desktop;
    }

    return builder(context, deviceType);
  }
}

enum DeviceType { mobile, tablet, desktop }

/// Extension on BuildContext for easy access to responsive utilities
extension ResponsiveExtension on BuildContext {
  bool get isMobile => ResponsiveUtils.isMobile(this);
  bool get isTablet => ResponsiveUtils.isTablet(this);
  bool get isDesktop => ResponsiveUtils.isDesktop(this);

  double get horizontalPadding => ResponsiveUtils.getHorizontalPadding(this);
  double get verticalPadding => ResponsiveUtils.getVerticalPadding(this);
  double get maxContentWidth => ResponsiveUtils.getMaxContentWidth(this);

  T responsive<T>({required T mobile, T? tablet, T? desktop}) {
    return ResponsiveUtils.responsive(
      this,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }
}
