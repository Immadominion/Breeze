import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';

class BreezeCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? elevation;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final bool showBorder;
  final Color? borderColor;
  final double borderWidth;

  const BreezeCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.elevation,
    this.backgroundColor,
    this.borderRadius,
    this.onTap,
    this.showBorder = false,
    this.borderColor,
    this.borderWidth = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    final cardBorderRadius = borderRadius ?? BorderRadius.circular(16);

    return Container(
          margin: margin ?? const EdgeInsets.all(8),
          child: Material(
            color: backgroundColor ?? AppColors.cardBackground,
            borderRadius: cardBorderRadius,
            elevation: elevation ?? 0,
            child: InkWell(
              onTap: onTap,
              borderRadius: cardBorderRadius,
              child: Container(
                padding: padding ?? const EdgeInsets.all(16),
                decoration: showBorder
                    ? BoxDecoration(
                        borderRadius: cardBorderRadius,
                        border: Border.all(
                          color: borderColor ?? AppColors.mediumGrey,
                          width: borderWidth,
                        ),
                      )
                    : null,
                child: child,
              ),
            ),
          ),
        )
        .animate()
        .fadeIn(duration: 300.ms)
        .slideY(begin: 0.1, end: 0, duration: 300.ms);
  }
}

// Specialized card variants
class BreezeBalanceCard extends StatelessWidget {
  final String balance;
  final String currency;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const BreezeBalanceCard({
    super.key,
    required this.balance,
    required this.currency,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BreezeCard(
      onTap: onTap,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    balance,
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: AppColors.gold,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    currency,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
              if (trailing != null) trailing!,
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 12),
            Text(
              subtitle!,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.secondaryText),
            ),
          ],
        ],
      ),
    );
  }
}

class BreezeTransactionCard extends StatelessWidget {
  final String title;
  final String amount;
  final String? subtitle;
  final String? time;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isIncoming;

  const BreezeTransactionCard({
    super.key,
    required this.title,
    required this.amount,
    this.subtitle,
    this.time,
    this.leading,
    this.trailing,
    this.onTap,
    this.isIncoming = false,
  });

  @override
  Widget build(BuildContext context) {
    return BreezeCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 12)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
                if (time != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    time!,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppColors.lightGrey),
                  ),
                ],
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isIncoming ? '+' : '-'}$amount',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: isIncoming ? AppColors.success : AppColors.error,
                ),
              ),
              if (trailing != null) ...[const SizedBox(height: 4), trailing!],
            ],
          ),
        ],
      ),
    );
  }
}
