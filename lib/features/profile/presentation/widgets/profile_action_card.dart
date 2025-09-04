import 'package:breeze/shared/widgets/breeze_button.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';

class ProfileActionCard extends StatelessWidget {
  final String balance;
  final VoidCallback onCashOutTap;
  final VoidCallback onAddCashTap;

  const ProfileActionCard({
    super.key,
    required this.onCashOutTap,
    required this.onAddCashTap,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Color(0xFF5B5B5B), width: 1.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              balance,
              style: AppTypography.balance.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
                // fontSize: 48,
              ),
            ),
          ),
          SizedBox(
            height: 45,
            child: Row(
              children: [
                Expanded(
                  child: BreezeButton(
                    text: 'Cash Out',
                    size: ButtonSize.round,
                    onPressed: onCashOutTap,
                    variant: ButtonVariant.primary,
                    fullWidth: true,
                  ),
                ),
                const SizedBox(width: 10),

                Expanded(
                  child: BreezeButton(
                    text: 'Add Cash',
                    size: ButtonSize.round,
                    onPressed: onAddCashTap,
                    variant: ButtonVariant.secondary,
                    fullWidth: true,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Disclaimer
          Center(
            child: Text(
              'Stored in Solana. Amount may fluctuate.',
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.warning,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
