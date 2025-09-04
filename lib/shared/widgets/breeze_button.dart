// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math' as math;
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';

enum ButtonVariant { primary, secondary, outline, text }

enum ButtonSize { small, medium, large, round }

class BreezeButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final ButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final Widget? icon;
  final bool fullWidth;
  final EdgeInsetsGeometry? padding;

  const BreezeButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.fullWidth = false,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
          width: fullWidth ? double.infinity : null,
          height: size == ButtonSize.small
              ? 40
              : size == ButtonSize.medium
              ? 52
              : 60,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            child: _buildButton(),
          ),
        )
        .animate()
        .fadeIn(duration: 200.ms)
        .slideY(begin: 0.1, end: 0, duration: 200.ms);
  }

  Widget _buildButton() {
    final isEnabled = !isDisabled && !isLoading && onPressed != null;

    switch (variant) {
      case ButtonVariant.primary:
        return ElevatedButton(
          onPressed: isEnabled ? onPressed : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: isEnabled
                ? AppColors.primaryButtonGold
                : AppColors.mediumGrey,
            foregroundColor: AppColors.dark,
            elevation: 0,
            shadowColor: Colors.transparent,
            textStyle: _getTextStyle(),
            padding: _getPadding(),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(_getBorderRadius()),
            ),
          ),
          child: _buildButtonContent(),
        );

      case ButtonVariant.secondary:
        return ElevatedButton(
          onPressed: isEnabled ? onPressed : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: isEnabled
                ? AppColors.secondaryButtonDark
                : AppColors.mediumGrey,
            foregroundColor: AppColors.white,
            elevation: 0,
            shadowColor: Colors.transparent,
            textStyle: _getTextStyle(),
            padding: _getPadding(),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(_getBorderRadius()),
            ),
          ),
          child: _buildButtonContent(),
        );

      case ButtonVariant.outline:
        return OutlinedButton(
          onPressed: isEnabled ? onPressed : null,
          style: OutlinedButton.styleFrom(
            foregroundColor: isEnabled ? AppColors.white : AppColors.mediumGrey,
            textStyle: _getTextStyle(),
            padding: _getPadding(),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(_getBorderRadius()),
            ),
            side: BorderSide(
              color: isEnabled
                  ? AppColors.primaryButtonGold
                  : AppColors.mediumGrey,
              width: 1.5,
            ),
          ),
          child: _buildButtonContent(),
        );

      case ButtonVariant.text:
        return TextButton(
          onPressed: isEnabled ? onPressed : null,
          style: TextButton.styleFrom(
            foregroundColor: isEnabled ? AppColors.gold : AppColors.mediumGrey,
            textStyle: _getTextStyle(),
            padding: _getPadding(),
          ),
          child: _buildButtonContent(),
        );
    }
  }

  Widget _buildButtonContent() {
    if (isLoading) {
      return SizedBox(
        height: _getIconSize(),
        width: _getIconSize(),
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            variant == ButtonVariant.primary ? AppColors.dark : AppColors.gold,
          ),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [icon!, const SizedBox(width: 8), Text(text)],
      );
    }

    return Text(text);
  }

  TextStyle _getTextStyle() {
    switch (size) {
      case ButtonSize.small:
        return AppTypography.buttonSmall;
      case ButtonSize.medium:
        return AppTypography.buttonMedium;
      case ButtonSize.large:
        return AppTypography.buttonLarge;
      case ButtonSize.round:
        return AppTypography.buttonLarge;
    }
  }

  EdgeInsetsGeometry _getPadding() {
    // Figma specs: padding-top: 15px; padding-right: 10px; padding-bottom: 15px; padding-left: 10px;
    const figmaPadding = EdgeInsets.symmetric(horizontal: 10, vertical: 15);

    if (padding != null) return padding!;

    switch (size) {
      case ButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 8);
      case ButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 12);
      case ButtonSize.large:
        return figmaPadding; // Use Figma specs for large buttons
      case ButtonSize.round:
        return const EdgeInsets.all(0);
    }
  }

  double _getBorderRadius() {
    // Figma specs: border-radius: 18px
    switch (size) {
      case ButtonSize.small:
        return 12;
      case ButtonSize.medium:
        return 14;
      case ButtonSize.large:
        return 18; // Match Figma specs
      case ButtonSize.round:
        return 30;
    }
  }

  double _getIconSize() {
    switch (size) {
      case ButtonSize.small:
        return 16;
      case ButtonSize.medium:
        return 20;
      case ButtonSize.large:
        return 24;
      case ButtonSize.round:
        return 24;
    }
  }
}

// Specialized button variants for common use cases
class BreezePrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool fullWidth;
  final Widget? icon;

  const BreezePrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return BreezeButton(
      text: text,
      onPressed: onPressed,
      variant: ButtonVariant.primary,
      size: ButtonSize.large,
      isLoading: isLoading,
      fullWidth: fullWidth,
      icon: icon,
    );
  }
}

class BreezeSecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool fullWidth;
  final Widget? icon;

  const BreezeSecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return BreezeButton(
      text: text,
      onPressed: onPressed,
      variant: ButtonVariant.secondary,
      size: ButtonSize.large,
      isLoading: isLoading,
      fullWidth: fullWidth,
      icon: icon,
    );
  }
}

class BreezeOutlineButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool fullWidth;
  final Widget? icon;

  const BreezeOutlineButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return BreezeButton(
      text: text,
      onPressed: onPressed,
      variant: ButtonVariant.outline,
      size: ButtonSize.large,
      isLoading: isLoading,
      fullWidth: fullWidth,
      icon: icon,
    );
  }
}

/// Circular glass button with backdrop blur effect
/// Based on Figma specs (adjusted): larger 95.9044px diameter, thin half-circle arc on the right
class BreezeGlassButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final Widget icon;
  final bool isLoading;
  final double size;
  final Color? backgroundColor;
  final Color arcColor;
  final double arcStrokeWidth;
  final double arcPadding; // distance between glass circle and arc radius
  final double arcRotationDegrees; // rotation angle for the arc (degrees)

  const BreezeGlassButton({
    super.key,
    this.onPressed,
    required this.icon,
    this.isLoading = false,
    this.size = 95.90441344577022, // updated default size per spec
    this.backgroundColor,
    this.arcColor = AppColors.orangeAccent,
    this.arcStrokeWidth = 6, // thinner arc
    this.arcPadding = 8,
    this.arcRotationDegrees = 0.0, // revert: arc sits on the right by default
  });

  @override
  _BreezeGlassButtonState createState() => _BreezeGlassButtonState();
}

class _BreezeGlassButtonState extends State<BreezeGlassButton>
    with TickerProviderStateMixin {
  late final AnimationController _arcController;
  late final Animation<double> _sweepAnim; // sweep angle in radians
  late final Animation<double> _radiusAnim; // multiplier for arc radius
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    // Arc animation controller (expands then contracts)
    _arcController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );

    // sweep animates from a half-circle (π) to a full circle (2π) when animating,
    // so the static (idle) state shows 270°→90° and the tap animation draws the full circumference.
    _sweepAnim = Tween<double>(begin: math.pi, end: math.pi * 2).animate(
      CurvedAnimation(parent: _arcController, curve: Curves.easeOutBack),
    );

    // radius multiplier: arc comes slightly closer on tap (1.0 -> 0.88)
    _radiusAnim = Tween<double>(begin: 1.0, end: 0.88).animate(
      CurvedAnimation(parent: _arcController, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _arcController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.onPressed == null || widget.isLoading || _isAnimating) return;

    _isAnimating = true;

    // Start arc animation (forward -> reverse).
    // Call onPressed after the arc finishes its expand->contract cycle.
    _arcController.forward().then((_) {
      _arcController.reverse().whenComplete(() {
        _isAnimating = false;
        widget.onPressed?.call();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final double size = widget.size;

    return AnimatedBuilder(
          animation: _arcController,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                // Painted floating half-arc (right side). Canvas made larger so arc can extend.
                CustomPaint(
                  size: Size(size * 1.82, size * 1),
                  painter: _ArcPainter(
                    color: widget.arcColor,
                    strokeWidth: widget.arcStrokeWidth,
                    sweep: _sweepAnim.value,
                    radiusMultiplier: _radiusAnim.value,
                    padding: widget.arcPadding,
                    rotationDegrees: widget.arcRotationDegrees,
                  ),
                ),

                // Glass button (Ellipse 1 from Figma) — no rotation
                Container(
                  width: size * .85,
                  height: size * .85,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.backgroundColor ?? AppColors.glassButtonBg,
                  ),
                  child: ClipOval(
                    child: InkWell(
                      onTap: _handleTap,
                      borderRadius: BorderRadius.circular(size / 2),
                      child: Container(
                        width: size,
                        height: size,
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                        child: Center(
                          child: widget.isLoading
                              ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.dark,
                                    ),
                                  ),
                                )
                              : widget.icon,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        )
        .animate()
        .fadeIn(duration: 300.ms)
        .scale(begin: const Offset(0.8, 0.8), duration: 300.ms);
  }
}

/// Custom painter that draws the floating arc to the right of the button.
class _ArcPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double sweep;
  final double radiusMultiplier;
  final double padding;
  final double rotationDegrees;

  _ArcPainter({
    required this.color,
    required this.strokeWidth,
    required this.sweep,
    required this.radiusMultiplier,
    required this.padding,
    required this.rotationDegrees,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color =
          color // full opacity per request
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // center of the canvas
    final center = Offset(size.width / 2, size.height / 2);

    // compute buttonDiameter relative to canvas (canvas constructed as size * 2.2)
    final buttonDiameter = size.width / 2.2;
    // base radius so arc sits outside the glass circle, add padding + half stroke
    final baseRadius = (buttonDiameter / 2) + padding + (strokeWidth / 10);
    final radius = baseRadius * radiusMultiplier;

    // rotation offset from degrees to radians (rotate the arc to match design)
    final rotationRadians = rotationDegrees * (math.pi / 180);

    // Make the arc start at 270° (3π/2) and sweep π radians to end at 90°.
    // Apply any small rotationDegrees offset on top of the 270° base.
    final startAngle = (3 * math.pi / 2) + rotationRadians;

    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(rect, startAngle, sweep, false, paint);
  }

  @override
  bool shouldRepaint(covariant _ArcPainter old) {
    return old.sweep != sweep ||
        old.radiusMultiplier != old.radiusMultiplier ||
        old.color != color ||
        old.strokeWidth != strokeWidth ||
        old.rotationDegrees != rotationDegrees;
  }
}
