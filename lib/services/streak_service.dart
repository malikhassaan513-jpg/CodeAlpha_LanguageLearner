class StreakService {
  static String _fmt(DateTime d) {
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  static bool isNewDay(String lastActiveDate) {
    return lastActiveDate != _fmt(DateTime.now());
  }

  static bool isConsecutiveDay(String lastActiveDate) {
    if (lastActiveDate.isEmpty) return false;
    final last = DateTime.parse(lastActiveDate);
    final today = DateTime.now();
    final diff = today.difference(last).inDays;
    return diff == 1;
  }

  static String get todayDate => _fmt(DateTime.now());
}
