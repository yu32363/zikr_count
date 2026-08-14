import 'package:intl/intl.dart';

/// Local-calendar-day helpers driving the daily count reset and the
/// summary page's date display. Deliberately time-of-day independent —
/// only the calendar day matters.
class DateService {
  DateService._();

  static final DateFormat _keyFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat _displayFormat = DateFormat('dd/MM/yyyy');

  static String todayKey() => _keyFormat.format(DateTime.now());

  static String formatDisplayDate(DateTime date) => _displayFormat.format(date);
}
