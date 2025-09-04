
class TransactionItem {
  final String id;
  final String title;
  final String amount;
  final String subtitle;
  final DateTime date;
  final bool isIncoming;

  const TransactionItem({
    required this.id,
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.date,
    required this.isIncoming,
  });
}
