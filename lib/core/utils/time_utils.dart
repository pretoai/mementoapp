class TimeUtils {
  static String getTimeOfDay(DateTime time) {
    final hour = time.hour;
    if (hour >= 5 && hour < 12) return 'morning';
    if (hour >= 12 && hour < 17) return 'afternoon';
    if (hour >= 17 && hour < 20) return 'evening';
    return 'night';
  }

  static String getRelativeTimeDescription(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else {
      return 'just now';
    }
  }

  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
           date1.month == date2.month &&
           date1.day == date2.day;
  }

  static String getLightCondition(DateTime time) {
    final hour = time.hour;
    if (hour >= 5 && hour < 7) return 'dawn';
    if (hour >= 7 && hour < 17) return 'daylight';
    if (hour >= 17 && hour < 19) return 'dusk';
    return 'night';
  }

  static String getPhotographyCondition(DateTime time) {
    final hour = time.hour;
    if (hour >= 5 && hour < 7) return 'golden hour (sunrise)';
    if (hour >= 7 && hour < 10) return 'morning light';
    if (hour >= 10 && hour < 16) return 'midday light';
    if (hour >= 16 && hour < 19) return 'golden hour (sunset)';
    if (hour >= 19 && hour < 21) return 'blue hour';
    return 'night';
  }

  static bool isGoldenHour(DateTime time) {
    final hour = time.hour;
    return (hour >= 5 && hour < 7) || (hour >= 17 && hour < 19);
  }

  static bool isBlueHour(DateTime time) {
    final hour = time.hour;
    return (hour >= 19 && hour < 21) || (hour >= 4 && hour < 5);
  }
} 