import 'package:intl/intl.dart';

/// Formats times for display in East Africa Time (UTC+3).
///
/// Stored timestamps are UTC (ISO-8601). For a user-facing Ethiopian context we
/// display EAT explicitly when needed.
class EatFormatter {
  EatFormatter._();

  static const Duration _eatOffset = Duration(hours: 3);

  static DateTime toEat(DateTime utc) => utc.toUtc().add(_eatOffset);

  static String format(String? iso, {String pattern = 'MMM d, y • h:mm a'}) {
    if (iso == null || iso.isEmpty) return '—';
    final dt = DateTime.tryParse(iso);
    if (dt == null) return iso;
    final eat = toEat(dt);
    return '${DateFormat(pattern).format(eat)} EAT';
  }
}
