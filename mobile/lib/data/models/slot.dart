class Slot {
  final String doctorId;
  final String facilityId;
  final DateTime slotStart;
  final DateTime slotEnd;
  final bool isAvailable;

  Slot({
    required this.doctorId,
    required this.facilityId,
    required this.slotStart,
    required this.slotEnd,
    required this.isAvailable,
  });

  factory Slot.fromJson(Map<String, dynamic> json) {
    return Slot(
      doctorId: json['doctor_id'] as String,
      facilityId: json['facility_id'] as String,
      slotStart: DateTime.parse(json['slot_start'] as String),
      slotEnd: DateTime.parse(json['slot_end'] as String),
      isAvailable: json['is_available'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'doctor_id': doctorId,
      'facility_id': facilityId,
      'slot_start': slotStart.toIso8601String(),
      'slot_end': slotEnd.toIso8601String(),
      'is_available': isAvailable,
    };
  }

  String get timeRange {
    final start = TimeOfDay.fromDateTime(slotStart.toLocal());
    final end = TimeOfDay.fromDateTime(slotEnd.toLocal());
    return '${start.format(DateTime.now())} - ${end.format(DateTime.now())}';
  }

  String get dateString {
    return '${slotStart.day}/${slotStart.month}/${slotStart.year}';
  }

  Duration get duration => slotEnd.difference(slotStart);
}

class TimeOfDay {
  final int hour;
  final int minute;

  TimeOfDay({required this.hour, required this.minute});

  static TimeOfDay fromDateTime(DateTime dateTime) {
    return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
  }

  String format(DateTime dateTime) {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    return '$displayHour:${minute.toString().padLeft(2, '0')} $period';
  }
}