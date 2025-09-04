import 'package:breeze/shared/widgets/custom_svg_icon.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../shared/widgets/breeze_background.dart';
import '../../../spray/presentation/widgets/receive_tab.dart';
import '../widgets/profile_action_card.dart';
import '../widgets/profile_menu_item.dart';
import 'cash_out_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _showMyWalletBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: BoxDecoration(
          color: AppColors.primaryBackground,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.mediumGrey,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'My Wallet',
                          style: AppTypography.h4.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: PhosphorIcon(
                            PhosphorIcons.x(),
                            color: AppColors.white,
                            size: 24,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Description
                    Text(
                      'Your holdings are held in cryptocurrency wallets in your custody. You can directly control your wallets using your secret phrase.',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.secondaryText,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 32),

                    // Solana Wallet Section
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.mediumGrey,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Solana Wallet',
                                style: AppTypography.h6.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              CustomSvgIcon(
                                assetPath: 'assets/icons/svgs/copy-alt.svg',
                                width: 18,
                                height: 18,
                                color: AppColors.white,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'BikC...2Cjd',
                            style: AppTypography.h5.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Advanced Section
                    SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ADVANCED',
                            style: AppTypography.labelMedium.copyWith(
                              color: AppColors.secondaryText,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: AppColors.mediumGrey,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Secret Phrase',
                                  style: AppTypography.h6.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Export',
                                      style: AppTypography.bodyMedium.copyWith(
                                        color: AppColors.secondaryText,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    PhosphorIcon(
                                      PhosphorIcons.caretRight(),
                                      color: AppColors.secondaryText,
                                      size: 16,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCashOutScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CashOutPage()),
    );
  }

  void _showReceiveBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: BoxDecoration(
          color: AppColors.primaryBackground,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.mediumGrey,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Expanded(
              child: ReceiveTab(
                address: 'Hsuyi5cyNM4Wx3CU9jDdjFeZLi2q6QUEUfKNARWsKhrX',
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BreezeBackground(
      includeTopSafeArea: true,
      dotSize: 3,
      dotOpacity: 0.5,
      showDotTexture: true,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            // Fixed Header Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 24),

                  Stack(
                    children: [
                      Center(
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: AppColors.mediumGrey,
                            shape: BoxShape.circle,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.asset(
                              'assets/images/pngs/upside-down.png',
                              colorBlendMode: BlendMode.modulate,
                              color: AppColors.mediumGrey,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        child: GestureDetector(
                          onTap: () => context.pop(),
                          child: PhosphorIcon(
                            PhosphorIcons.caretRight(),
                            size: 30,
                            color: AppColors.accentText,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Name
                  Text(
                    'John Doe',
                    style: AppTypography.h3.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Username/Tag
                  Container(
                    width: 120,
                    constraints: const BoxConstraints(
                      maxWidth: 250,
                      minWidth: 100,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.emerald.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        PhosphorIcon(
                          PhosphorIcons.linkSimple(),
                          color: AppColors.emerald,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '@heisjoel0x',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.emerald,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),

            // Scrollable Content Section
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    // Cash Out / Add Cash Card
                    ProfileActionCard(
                      balance: '\$0',
                      onCashOutTap: () => _showCashOutScreen(context),
                      onAddCashTap: () => _showReceiveBottomSheet(context),
                    ),

                    const SizedBox(height: 32),

                    // Menu Items
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Color(0xFF5B5B5B),
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        children: [
                          ProfileMenuItem(
                            icon: PhosphorIcons.wallet(),
                            title: 'My Wallet',
                            subtitle: 'BikC...2Cjd',
                            onTap: () => _showMyWalletBottomSheet(context),
                          ),
                          const Divider(
                            color: AppColors.mediumGrey,
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                          ),
                          ProfileMenuItem(
                            icon: PhosphorIcons.star(),
                            title: 'Rate Breeze',
                            onTap: () {
                              // Show rate app dialog
                            },
                          ),
                          const Divider(
                            color: AppColors.mediumGrey,
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                          ),
                          ProfileMenuItem(
                            icon: PhosphorIcons.chatCircleText(),
                            title: 'Support',
                            onTap: () {
                              // Navigate to support
                            },
                          ),
                          const Divider(
                            color: AppColors.mediumGrey,
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                          ),
                          ProfileMenuItem(
                            icon: PhosphorIcons.plugs(),
                            title: 'Sign Out',
                            hasLeading: false,
                            onTap: () {
                              // Show delete account confirmation
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // App Version
                    Text(
                      'Breeze v2025.09.02',
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.secondaryText,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 16),

                    // Footer Links
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextButton(
                          onPressed: () {
                            // Show terms
                          },
                          child: Text(
                            'Terms',
                            style: AppTypography.bodySmall.copyWith(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // Show privacy policy
                          },
                          child: Text(
                            'Privacy',
                            style: AppTypography.bodySmall.copyWith(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // Show delete account confirmation
                          },
                          child: Text(
                            'Delete Account',
                            style: AppTypography.bodySmall.copyWith(
                              color: AppColors.error,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
