import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../shared/widgets/breeze_card.dart';
import '../../../../shared/widgets/breeze_button.dart';
import '../../../../shared/widgets/breeze_background.dart';
import '../../../../core/constants/app_colors.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BreezeScaffold(
      appBar: AppBar(
        title: const Text('Wallet'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: PhosphorIcon(PhosphorIcons.bell()),
            onPressed: () {},
          ),
          IconButton(
            icon: PhosphorIcon(PhosphorIcons.gear()),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance Card
            const BreezeBalanceCard(
              balance: '\$1,234.56',
              currency: 'USDC',
              subtitle: 'Available to spray',
            ),
            const SizedBox(height: 24),

            // Quick Actions
            Row(
              children: [
                Expanded(
                  child: BreezeButton(
                    text: 'Send',
                    icon: PhosphorIcon(PhosphorIcons.paperPlaneTilt()),
                    onPressed: () {},
                    variant: ButtonVariant.outline,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: BreezeButton(
                    text: 'Receive',
                    icon: PhosphorIcon(PhosphorIcons.downloadSimple()),
                    onPressed: () {},
                    variant: ButtonVariant.outline,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: BreezeButton(
                    text: 'Buy',
                    icon: PhosphorIcon(PhosphorIcons.plus()),
                    onPressed: () {},
                    variant: ButtonVariant.outline,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Recent Transactions
            Text(
              'Recent Transactions',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),

            // Transaction List
            BreezeTransactionCard(
              title: 'Sprayed to @johndoe',
              amount: '25.00 USDC',
              subtitle: 'Wedding celebration',
              time: '2 hours ago',
              leading: CircleAvatar(
                backgroundColor: AppColors.gold,
                child: PhosphorIcon(
                  PhosphorIcons.paintBrush(),
                  color: AppColors.dark,
                ),
              ),
              isIncoming: false,
            ),

            BreezeTransactionCard(
              title: 'Received from @jane',
              amount: '50.00 USDC',
              subtitle: 'Birthday gift',
              time: '1 day ago',
              leading: CircleAvatar(
                backgroundColor: AppColors.emerald,
                child: PhosphorIcon(
                  PhosphorIcons.gift(),
                  color: AppColors.white,
                ),
              ),
              isIncoming: true,
            ),

            BreezeTransactionCard(
              title: 'Bought USDC',
              amount: '100.00 USDC',
              subtitle: 'Bank transfer',
              time: '3 days ago',
              leading: CircleAvatar(
                backgroundColor: AppColors.purple,
                child: PhosphorIcon(
                  PhosphorIcons.creditCard(),
                  color: AppColors.white,
                ),
              ),
              isIncoming: true,
            ),
          ],
        ),
      ),
    );
  }
}
