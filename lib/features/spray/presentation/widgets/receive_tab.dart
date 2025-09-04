// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../shared/widgets/breeze_button.dart';
import '../../../../shared/widgets/custom_svg_icon.dart';

class ReceiveTab extends StatelessWidget {
  final String address;

  const ReceiveTab({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // QR card
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.03),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Column(
              children: [
                // QR code
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(10),
                  child: QrImageView(
                    backgroundColor: Colors.white,
                    data: address,
                    version: QrVersions.auto,
                    size: 240,
                    gapless: false,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          Text(
            'Your Solana Address',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: 250,
            child: Text(
              address,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),

          const SizedBox(height: 24),

          SizedBox(
            height: 45,
            child: Row(
              children: [
                const SizedBox(width: 32),
                Expanded(
                  child: BreezeButton(
                    text: 'Copy',
                    size: ButtonSize.medium,
                    icon: CustomSvgIcon(
                      assetPath: 'assets/icons/svgs/copy.svg',
                      width: 17,
                      height: 18,
                    ),
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: address));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Address copied')),
                      );
                    },
                    variant: ButtonVariant.primary,
                    fullWidth: true,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: BreezeButton(
                    text: 'Share',
                    size: ButtonSize.medium,
                    icon: CustomSvgIcon(
                      assetPath: 'assets/icons/svgs/share.svg',
                      width: 18,
                      height: 18,
                    ),
                    onPressed: () {
                      try {
                        Share.share(address);
                      } catch (_) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Unable to share')),
                        );
                      }
                    },
                    variant: ButtonVariant.secondary,
                    fullWidth: true,
                  ),
                ),
                const SizedBox(width: 32),
              ],
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
