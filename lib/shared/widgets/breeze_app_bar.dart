import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../shared/widgets/custom_svg_icon.dart';

class BreezeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showCopyIcon;
  final bool showSearchIcon;
  final bool showTabs;
  final String? selectedTab;
  final VoidCallback? onSprayTabTap;
  final VoidCallback? onReceiveTabTap;
  final VoidCallback? onProfileTap;

  const BreezeAppBar({
    super.key,
    this.showCopyIcon = false,
    this.showSearchIcon = true,
    this.showTabs = false,
    this.selectedTab,
    this.onSprayTabTap,
    this.onReceiveTabTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: MediaQuery.of(context).viewPadding.top + 16,
        bottom: showTabs ? 0 : 24,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(29),
          bottomRight: Radius.circular(29),
        ),
      ),
      child: Column(
        children: [
          // Header row
          Row(
            children: [
              // User avatar and info
              GestureDetector(
                onTap:
                    onProfileTap ??
                    () {
                      context.push('/profile');
                    },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.mediumGrey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/pngs/upside-down.png',
                      opacity: AlwaysStoppedAnimation(0.7),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '@John Doe',
                      style: AppTypography.bodyLarge.copyWith(
                        fontWeight: FontWeight.w900,
                        color: AppColors.white,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'Hauy...WsK',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.secondaryText,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (showCopyIcon) ...[
                          const SizedBox(width: 8),
                          CustomSvgIcon(
                            assetPath: 'assets/icons/svgs/copy-alt.svg',
                            width: 12,
                            height: 12,
                            color: AppColors.white,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              // Search icon
              if (showSearchIcon)
                IconButton(
                  onPressed: () {},
                  icon: PhosphorIcon(
                    PhosphorIcons.magnifyingGlass(),
                    color: AppColors.white,
                    size: 24,
                  ),
                ),
            ],
          ),

          // Tabs (if enabled)
          if (showTabs) ...[
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: onSprayTabTap,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: selectedTab == 'spray'
                                ? AppColors.primaryButtonGold
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Text(
                        'Spray',
                        textAlign: TextAlign.center,
                        style: AppTypography.h6.copyWith(
                          fontWeight: FontWeight.w700,
                          color: selectedTab == 'spray'
                              ? AppColors.white
                              : AppColors.secondaryText,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: onReceiveTabTap,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: selectedTab == 'receive'
                                ? AppColors.primaryButtonGold
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Text(
                        'Receive',
                        textAlign: TextAlign.center,
                        style: AppTypography.h6.copyWith(
                          fontWeight: FontWeight.w700,
                          color: selectedTab == 'receive'
                              ? AppColors.white
                              : AppColors.secondaryText,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  @override
  Size get preferredSize {
    double height = kToolbarHeight + 16 + 24; // Base height
    if (showTabs) {
      height += 32 + 16 + 16; // Tab height + spacing + padding
    }
    return Size.fromHeight(height);
  }
}
