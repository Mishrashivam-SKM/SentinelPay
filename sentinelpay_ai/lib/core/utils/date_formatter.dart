import 'package:intl/intl.dart';

/// Date formatting utilities
/// Consistent date/time display across the application
class DateFormatter {
  DateFormatter._();

  static final _fullDate = DateFormat('dd MMM yyyy');
  static final _shortDate = DateFormat('dd MMM');
  static final _time = DateFormat('HH:mm');
  static final _dateTime = DateFormat('dd MMM yyyy, HH:mm');
  static final _relative = DateFormat('dd MMM');

  /// Full date: "24 Jul 2026"
  static String fullDate(DateTime date) => _fullDate.format(date);

  /// Short date: "24 Jul"
  static String shortDate(DateTime date) => _shortDate.format(date);

  /// Time only: "17:30"
  static String time(DateTime date) => _time.format(date);

  /// Date and time: "24 Jul 2026, 17:30"
  static String dateTime(DateTime date) => _dateTime.format(date);

  /// Relative time for recent events
  /// "Just now", "2 min ago", "1 hour ago", "Yesterday", "24 Jul"
  static String relative(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return '$minutes min${minutes == 1 ? '' : 's'} ago';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours hour${hours == 1 ? '' : 's'} ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return _relative.format(date);
    }
  }

  /// Accessible date string for screen readers
  static String accessible(DateTime date) {
    return DateFormat('EEEE, MMMM d, yyyy, h:mm a').format(date);
  }
}
