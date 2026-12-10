import 'package:intl/intl.dart';

class AppDateUtils {
  AppDateUtils._();

  static String formatIsoDateTime(String? iso) {
    if (iso == null || iso.isEmpty) return '—';
    final dt = DateTime.tryParse(iso);
    if (dt == null) return iso;
    final local = dt.toLocal();
    return DateFormat('MMM d, y • h:mm a').format(local);
  }

  static String formatIsoDate(String? iso) {
    if (iso == null || iso.isEmpty) return '—';
    final dt = DateTime.tryParse(iso);
    if (dt == null) return iso;
    return DateFormat('yyyy-MM-dd').format(dt.toLocal());
  }

  static String formatTimeRange(String? startIso, String? endIso) {
    final start = startIso == null ? null : DateTime.tryParse(startIso);
    final end = endIso == null ? null : DateTime.tryParse(endIso);
    if (start == null) return '—';
    final s = DateFormat('h:mm a').format(start.toLocal());
    if (end == null) return DateFormat('MMM d, y • h:mm a').format(start.toLocal());
    final e = DateFormat('h:mm a').format(end.toLocal());
    final day = DateFormat('MMM d, y').format(start.toLocal());
    return '$day • $s - $e';
  }

  static String relativeDay(String? iso) {
    final dt = iso == null ? null : DateTime.tryParse(iso);
    if (dt == null) return '—';
    final local = dt.toLocal();
    final now = DateTime.now();
    final a = DateTime(local.year, local.month, local.day);
    final b = DateTime(now.year, now.month, now.day);
    final diff = a.difference(b).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff == -1) return 'Yesterday';
    return DateFormat('EEE, MMM d').format(local);
  }
}
