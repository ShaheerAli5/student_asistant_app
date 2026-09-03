class DateFormatter {
  DateFormatter._();

  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  static const List<String> _weekdays = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
  ];

  static String formatShortDate(DateTime date) {
    return '${date.day} ${_months[date.month - 1]}';
  }

  static String formatDateWithYear(DateTime date) {
    return '${date.day} ${_months[date.month - 1]} ${date.year}';
  }

  static String formatTime(DateTime date) {
    final hour = date.hour == 0 ? 12 : (date.hour > 12 ? date.hour - 12 : date.hour);
    final period = date.hour >= 12 ? 'PM' : 'AM';
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute $period';
  }

  static String formatDateTime(DateTime date) {
    return '${formatShortDate(date)}, ${formatTime(date)}';
  }

  static String formatRelative(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now);

    if (difference.isNegative) {
      if (difference.inDays.abs() == 0) return 'Overdue today';
      return '${difference.inDays.abs()} days overdue';
    }

    if (difference.inHours < 24 && date.day == now.day) {
      return 'Due today at ${formatTime(date)}';
    } else if (date.day == now.add(const Duration(days: 1)).day) {
      return 'Due tomorrow at ${formatTime(date)}';
    } else if (difference.inDays < 7) {
      return 'Due in ${difference.inDays} days';
    } else {
      return 'Due ${formatShortDate(date)}';
    }
  }

  static String getWeekdayName(DateTime date) {
    return _weekdays[date.weekday - 1];
  }
}
