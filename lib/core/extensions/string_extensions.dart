/// Extension methods for String
extension StringExtensions on String {
  /// Capitalize first letter
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Capitalize each word
  String get capitalizeWords {
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  /// Check if string is email
  bool get isEmail {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(this);
  }

  /// Check if string is valid wallet address
  bool get isWalletAddress {
    return RegExp(r'^0x[a-fA-F0-9]{40}$').hasMatch(this);
  }

  /// Check if string is username format (@username)
  bool get isUsername {
    return RegExp(r'^@[a-zA-Z0-9_]+$').hasMatch(this);
  }

  /// Remove non-numeric characters
  String get numbersOnly {
    return replaceAll(RegExp(r'[^0-9.]'), '');
  }

  /// Truncate string with ellipsis
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}$suffix';
  }

  /// Format as currency
  String get formatAsCurrency {
    final double? value = double.tryParse(this);
    if (value == null) return this;
    return '\$${value.toStringAsFixed(2)}';
  }

  /// Check if string is not null and not empty
  bool get isNotNullOrEmpty => isNotEmpty;

  /// Get initials from name
  String get initials {
    final words = trim().split(' ');
    if (words.isEmpty) return '';
    if (words.length == 1) return words[0][0].toUpperCase();
    return '${words.first[0]}${words.last[0]}'.toUpperCase();
  }
}

/// Extension methods for double
extension DoubleExtensions on double {
  /// Format as currency with symbol
  String get toCurrency => '\$${toStringAsFixed(2)}';

  /// Format as USDC
  String get toUSDC => '${toStringAsFixed(2)} USDC';

  /// Format with commas for thousands
  String get toFormattedString {
    final parts = toStringAsFixed(2).split('.');
    final intPart = parts[0];
    final decPart = parts[1];

    final formattedInt = intPart.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );

    return '$formattedInt.$decPart';
  }
}

/// Extension methods for DateTime
extension DateTimeExtensions on DateTime {
  /// Format as time ago (e.g., "2 hours ago")
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inDays > 7) {
      return '${difference.inDays ~/ 7} week${difference.inDays ~/ 7 == 1 ? '' : 's'} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }

  /// Format as display date (e.g., "Jan 15, 2025")
  String get displayDate {
    final months = [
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
    return '${months[month - 1]} $day, $year';
  }

  /// Format as display time (e.g., "2:30 PM")
  String get displayTime {
    final hour12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    final period = hour < 12 ? 'AM' : 'PM';
    final minuteStr = minute.toString().padLeft(2, '0');
    return '$hour12:$minuteStr $period';
  }
}
