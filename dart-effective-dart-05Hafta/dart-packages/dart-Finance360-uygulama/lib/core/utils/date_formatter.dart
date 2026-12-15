import 'package:intl/intl.dart';

/// Türkçe tarih biçimlendirme ve ay anahtarı (`YYYY-MM`) yardımcıları.
abstract final class DateFormatter {
  static String monthKey(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    return '${date.year}-$m';
  }

  static DateTime monthStart(DateTime date) => DateTime(date.year, date.month);

  static DateTime previousMonth(DateTime date) =>
      DateTime(date.year, date.month - 1);

  static String formatMonthYear(DateTime date) {
    return _capitalize(DateFormat('MMMM yyyy', 'tr_TR').format(date));
  }

  static String formatShortMonth(DateTime date) {
    return _capitalize(DateFormat('MMM', 'tr_TR').format(date));
  }

  static String formatShortWeekday(DateTime date) {
    return _capitalize(DateFormat('EEE', 'tr_TR').format(date));
  }

  static String formatDayMonthYear(DateTime date) {
    return DateFormat('d MMMM yyyy', 'tr_TR').format(date);
  }

  static String formatShortDate(DateTime date) {
    return DateFormat('d MMM', 'tr_TR').format(date);
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('d MMM yyyy, HH:mm', 'tr_TR').format(date);
  }

  /// İşlem listesi grup başlığı (Bugün, Dün veya tam tarih).
  static String formatGroupHeader(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final diff = today.difference(target).inDays;

    if (diff == 0) {
      return 'Bugün · ${DateFormat('d MMM', 'tr_TR').format(date)}';
    }
    if (diff == 1) {
      return 'Dün · ${DateFormat('d MMM', 'tr_TR').format(date)}';
    }
    return DateFormat('d MMMM yyyy', 'tr_TR').format(date);
  }

  static String greetingForHour(int hour) {
    if (hour >= 5 && hour < 12) return 'Günaydın';
    if (hour >= 12 && hour < 18) return 'İyi günler';
    if (hour >= 18 && hour < 22) return 'İyi akşamlar';
    return 'İyi geceler';
  }

  static String _capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}
