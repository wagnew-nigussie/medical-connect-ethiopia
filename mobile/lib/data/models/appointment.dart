import 'package:flutter/material.dart';

class Appointment {
  final String id;
  final String patientId;
  final String patientName;
  final String doctorId;
  final String doctorName;
  final String facilityId;
  final String facilityName;
  final DateTime slotStart;
  final DateTime slotEnd;
  final String status;
  final String? reasonForVisit;
  final String? rejectionReason;
  final String? cancellationReason;
  final String? rescheduleOf;
  final int rescheduleCount;
  final DateTime? decidedAt;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  Appointment({
    required this.id,
    required this.patientId,
    required this.patientName,
    required this.doctorId,
    required this.doctorName,
    required this.facilityId,
    required this.facilityName,
    required this.slotStart,
    required this.slotEnd,
    required this.status,
    this.reasonForVisit,
    this.rejectionReason,
    this.cancellationReason,
    this.rescheduleOf,
    required this.rescheduleCount,
    this.decidedAt,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    final doctorName = json['doctor_name'] as String? ??
        json['doctor']?['full_name'] as String? ??
        '${json['doctor_first_name'] ?? ''} ${json['doctor_last_name'] ?? ''}'.trim();
    final patientName = json['patient_name'] as String? ??
        json['patient']?['full_name'] as String? ??
        '${json['patient_first_name'] ?? ''} ${json['patient_last_name'] ?? ''}'.trim();
    return Appointment(
      id: json['id'] as String? ?? '',
      patientId: json['patient_id'] as String? ?? '',
      patientName: patientName,
      doctorId: json['doctor_id'] as String? ?? '',
      doctorName: doctorName,
      facilityId: json['facility_id'] as String? ?? '',
      facilityName: json['facility_name'] ?? json['facility']?['name'] as String? ?? '',
      slotStart: DateTime.tryParse(json['slot_start'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      slotEnd: DateTime.tryParse(json['slot_end'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      status: json['status'] as String? ?? '',
      reasonForVisit: json['reason_for_visit'] as String?,
      rejectionReason: json['rejection_reason'] as String?,
      cancellationReason: json['cancellation_reason'] as String?,
      rescheduleOf: json['reschedule_of'] as String?,
      rescheduleCount: json['reschedule_count'] as int? ?? 0,
      decidedAt: json['decided_at'] != null ? DateTime.tryParse(json['decided_at'] as String) : null,
      completedAt: json['completed_at'] != null ? DateTime.tryParse(json['completed_at'] as String) : null,
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patient_id': patientId,
      'patient_name': patientName,
      'doctor_id': doctorId,
      'doctor_name': doctorName,
      'facility_id': facilityId,
      'facility_name': facilityName,
      'slot_start': slotStart.toIso8601String(),
      'slot_end': slotEnd.toIso8601String(),
      'status': status,
      'reason_for_visit': reasonForVisit,
      'rejection_reason': rejectionReason,
      'cancellation_reason': cancellationReason,
      'reschedule_of': rescheduleOf,
      'reschedule_count': rescheduleCount,
      'decided_at': decidedAt?.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  String get statusDisplay {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'approved':
        return 'Approved';
      case 'rejected':
        return 'Rejected';
      case 'cancelled':
        return 'Cancelled';
      case 'completed':
        return 'Completed';
      case 'no_show':
        return 'No Show';
      case 'expired':
        return 'Expired';
      default:
        return status;
    }
  }

  Color get statusColor {
    switch (status) {
      case 'pending':
        return const Color(0xFFF57C00);
      case 'approved':
        return const Color(0xFF1976D2);
      case 'rejected':
        return const Color(0xFFD32F2F);
      case 'cancelled':
        return const Color(0xFF757575);
      case 'completed':
        return const Color(0xFF388E3C);
      case 'no_show':
        return const Color(0xFFD32F2F);
      case 'expired':
        return const Color(0xFF757575);
      default:
        return const Color(0xFF757575);
    }
  }

  bool get isActive => status == 'pending' || status == 'approved';
  bool get canCancel => status == 'pending' || status == 'approved';
  bool get canReschedule => status == 'pending' || status == 'approved';
  bool get canConfirm => status == 'pending';
  bool get canReject => status == 'pending';
  bool get canComplete => status == 'approved';
  bool get canNoShow => status == 'approved';
}