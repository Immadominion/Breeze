import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../data/models/transaction_item.dart';

class TransactionList extends StatelessWidget {
  final List<TransactionItem> items;

  const TransactionList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    // Group by day
    final Map<String, List<TransactionItem>> grouped = {};
    for (final tx in items) {
      final key = DateUtils.dateOnly(tx.date).toIso8601String();
      grouped.putIfAbsent(key, () => []).add(tx);
    }

    final sortedKeys = grouped.keys.toList()
      ..sort((a, b) => DateTime.parse(b).compareTo(DateTime.parse(a)));

    return Column(
      children: sortedKeys.map((key) {
        final date = DateTime.parse(key);
        final section = grouped[key]!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 12, top: 8),
              child: Text(
                _formatSectionTitle(date),
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.secondaryText,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            ...section.map(
              (tx) => Container(
                width: 370,
                height: 72,
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Color(0xFF5B5B5B), width: 1.0),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      padding: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        color: tx.isIncoming
                            ? AppColors.emerald
                            : AppColors.gold,
                        shape: BoxShape.circle,
                      ),
                      child: CircleAvatar(
                        backgroundColor: Color(0xFFE6E6E6),
                        child: Image.asset(
                          'assets/images/pngs/solana.png',
                          width: 28,
                          height: 28,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            tx.title,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: AppTypography.bodyMedium.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatTime(tx.date),
                            style: AppTypography.labelSmall.copyWith(
                              color: AppColors.secondaryText,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          '${tx.isIncoming ? '+' : '-'}${tx.amount}',
                          style: AppTypography.buttonSmall.copyWith(
                            color: tx.isIncoming
                                ? AppColors.emerald
                                : AppColors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  String _formatSectionTitle(DateTime date) {
    final now = DateTime.now();
    final diff = DateUtils.dateOnly(
      now,
    ).difference(DateUtils.dateOnly(date)).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '${_monthShort(date.month)} ${date.day}, ${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    final ampm = date.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $ampm';
  }

  String _monthShort(int m) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[m - 1];
  }
}
