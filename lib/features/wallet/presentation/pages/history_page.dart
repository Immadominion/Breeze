import 'package:breeze/core/constants/app_colors.dart';
import 'package:breeze/core/constants/app_typography.dart';
import 'package:flutter/material.dart';
import '../../../../shared/widgets/breeze_background.dart';
import '../../../../shared/widgets/breeze_app_bar.dart';
import '../../data/models/transaction_item.dart';
import '../widgets/transaction_list.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  List<TransactionItem> _sampleData() {
    final now = DateTime.now();
    return [
      TransactionItem(
        id: '1',
        title: 'Sprayed to @johndoe',
        amount: '25.00 USDC',
        subtitle: 'Wedding celebration',
        date: now.subtract(const Duration(hours: 2, minutes: 30)),
        isIncoming: false,
      ),
      TransactionItem(
        id: '2',
        title: 'Received from @sarah_k',
        amount: '15.00 USDC',
        subtitle: 'Birthday gift',
        date: now.subtract(const Duration(hours: 8, minutes: 45)),
        isIncoming: true,
      ),
      TransactionItem(
        id: '3',
        title: 'Sprayed to @mike_w',
        amount: '50.00 USDC',
        subtitle: 'Concert event',
        date: now.subtract(const Duration(days: 1, hours: 3, minutes: 40)),
        isIncoming: false,
      ),
      TransactionItem(
        id: '4',
        title: 'Bought USDC',
        amount: '200.00 USDC',
        subtitle: 'Bank transfer',
        date: now.subtract(const Duration(days: 1, hours: 10, minutes: 5)),
        isIncoming: true,
      ),
      TransactionItem(
        id: '5',
        title: 'Received from @alex_t',
        amount: '75.00 USDC',
        subtitle: 'Graduation party',
        date: now.subtract(const Duration(days: 3)),
        isIncoming: true,
      ),
      TransactionItem(
        id: '6',
        title: 'Sprayed to @lisa_m',
        amount: '30.00 USDC',
        subtitle: 'Anniversary celebration',
        date: now.subtract(const Duration(days: 4)),
        isIncoming: false,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final items = _sampleData();

    return BreezeBackground(
      includeTopSafeArea: false,
      dotSize: 3,
      dotOpacity: 0.5,
      showDotTexture: true,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const BreezeAppBar(
          showCopyIcon: true,
          showSearchIcon: true,
          showTabs: false,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 34, bottom: 10),
                child: Text(
                  'Recent Activities',
                  style: AppTypography.h4.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TransactionList(items: items),
            ],
          ),
        ),
      ),
    );
  }
}
