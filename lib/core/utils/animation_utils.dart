import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Animation utilities for consistent app animations
class AnimationUtils {
  AnimationUtils._();

  /// Slide in from bottom animation
  static List<Effect> slideInFromBottom() => [
    SlideEffect(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
      duration: 300.ms,
      curve: Curves.easeOutCubic,
    ),
    FadeEffect(begin: 0, end: 1, duration: 300.ms),
  ];

  /// Slide in from right animation
  static List<Effect> slideInFromRight() => [
    SlideEffect(
      begin: const Offset(0.3, 0),
      end: Offset.zero,
      duration: 300.ms,
      curve: Curves.easeOutCubic,
    ),
    FadeEffect(begin: 0, end: 1, duration: 300.ms),
  ];

  /// Scale in animation
  static List<Effect> scaleIn() => [
    ScaleEffect(
      begin: const Offset(0.8, 0.8),
      end: const Offset(1.0, 1.0),
      duration: 300.ms,
      curve: Curves.easeOutBack,
    ),
    FadeEffect(begin: 0, end: 1, duration: 200.ms),
  ];

  /// Shimmer loading animation
  static List<Effect> shimmer() => [
    ShimmerEffect(
      duration: 1500.ms,
      colors: [
        Colors.grey.withValues(alpha: 0.1),
        Colors.grey.withValues(alpha: 0.3),
        Colors.grey.withValues(alpha: 0.1),
      ],
    ),
  ];

  /// Bounce animation for buttons
  static List<Effect> buttonBounce() => [
    ScaleEffect(
      begin: const Offset(1.0, 1.0),
      end: const Offset(0.95, 0.95),
      duration: 100.ms,
      curve: Curves.easeInOut,
    ),
    ScaleEffect(
      begin: const Offset(0.95, 0.95),
      end: const Offset(1.0, 1.0),
      duration: 100.ms,
      curve: Curves.easeInOut,
      delay: 100.ms,
    ),
  ];

  /// Staggered list animation
  static List<Effect> staggeredListItem(int index) => [
    SlideEffect(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
      duration: 300.ms,
      delay: Duration(milliseconds: index * 50),
      curve: Curves.easeOutCubic,
    ),
    FadeEffect(
      begin: 0,
      end: 1,
      duration: 300.ms,
      delay: Duration(milliseconds: index * 50),
    ),
  ];
}

/// Widget wrapper for easy animations
class AnimatedWrapper extends StatelessWidget {
  final Widget child;
  final List<Effect>? effects;
  final Duration? delay;

  const AnimatedWrapper({
    super.key,
    required this.child,
    this.effects,
    this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return child.animate(
      delay: delay,
      effects: effects ?? AnimationUtils.slideInFromBottom(),
    );
  }
}

/// Fade transition page route
class FadePageRoute<T> extends PageRouteBuilder<T> {
  final Widget child;
  final Duration duration;

  FadePageRoute({
    required this.child,
    this.duration = const Duration(milliseconds: 300),
  }) : super(
         pageBuilder: (context, animation, secondaryAnimation) => child,
         transitionDuration: duration,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           return FadeTransition(opacity: animation, child: child);
         },
       );
}

/// Slide transition page route
class SlidePageRoute<T> extends PageRouteBuilder<T> {
  final Widget child;
  final Duration duration;
  final Offset begin;

  SlidePageRoute({
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.begin = const Offset(1.0, 0.0),
  }) : super(
         pageBuilder: (context, animation, secondaryAnimation) => child,
         transitionDuration: duration,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           return SlideTransition(
             position: Tween<Offset>(begin: begin, end: Offset.zero).animate(
               CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
             ),
             child: child,
           );
         },
       );
}
