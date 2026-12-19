class AppointmentFormatter {

  static const List<String> _monthsAr = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  static const List<String> _monthsEn = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static bool _isArabic(String languageCode) => languageCode == 'ar';

  static String _two(int value) => value.toString().padLeft(2, '0');

  static String time(int hour, int minute, String languageCode) {
    final bool isPm = hour >= 12;
    final int hour12 = hour % 12 == 0 ? 12 : hour % 12;
    final String suffix = _isArabic(languageCode)
        ? (isPm ? 'م' : 'ص')
        : (isPm ? 'PM' : 'AM');

    return '${_two(hour12)}:${_two(minute)} $suffix';
  }

  static String timeOf(DateTime date, String languageCode) {
    final local = date.toLocal();

    return time(local.hour, local.minute, languageCode);
  }


  static String timeRange(DateTime start, DateTime end, String languageCode) {
    return '${timeOf(start, languageCode)} - ${timeOf(end, languageCode)}';
  }

  static String date(DateTime date, String languageCode) {
    final local = date.toLocal();
    final months = _isArabic(languageCode) ? _monthsAr : _monthsEn;
    final String text = '${local.day} ${months[local.month - 1]}';

    return local.year == DateTime.now().year ? text : '$text ${local.year}';
  }

  static String dateTime(DateTime value, String languageCode) {
    return '${timeOf(value, languageCode)} - ${date(value, languageCode)}';
  }
}
