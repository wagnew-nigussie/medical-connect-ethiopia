class Notification {
  final String id;
  final String userId;
  final String type;
  final Map<String, dynamic> payload;
  final DateTime? readAt;
  final DateTime? sentAt;
  final DateTime createdAt;

  Notification({
    required this.id,
    required this.userId,
    required this.type,
    required this.payload,
    this.readAt,
    this.sentAt,
    required this.createdAt,
  });

  factory Notification.fromJson(Map<String, dynamic> json) {
    return Notification(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      type: json['type'] as String,
      payload: json['payload'] as Map<String, dynamic>? ?? {},
      readAt: json['read_at'] != null ? DateTime.parse(json['read_at'] as String) : null,
      sentAt: json['sent_at'] != null ? DateTime.parse(json['sent_at'] as String) : null,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'type': type,
      'payload': payload,
      'read_at': readAt?.toIso8601String(),
      'sent_at': sentAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  bool get isRead => readAt != null;

  String get title {
    switch (type) {
      case 'appointment_requested':
        return 'Appointment Requested';
      case 'appointment_approved':
        return 'Appointment Approved';
      case 'appointment_rejected':
        return 'Appointment Rejected';
      case 'appointment_cancelled':
        return 'Appointment Cancelled';
      case 'appointment_rescheduled':
        return 'Appointment Rescheduled';
      case 'appointment_completed':
        return 'Appointment Completed';
      case 'appointment_no_show':
        return 'No Show Recorded';
      case 'appointment_reminder':
        return 'Appointment Reminder';
      case 'review_received':
        return 'New Review Received';
      case 'complaint_filed':
        return 'Complaint Filed';
      case 'complaint_resolved':
        return 'Complaint Resolved';
      case 'verification_status_changed':
        return 'Verification Status Updated';
      default:
        return 'Notification';
    }
  }

  String get body {
    switch (type) {
      case 'appointment_requested':
        return 'You have a new appointment request from ${payload['patient_name'] ?? 'a patient'}';
      case 'appointment_approved':
        return 'Your appointment with Dr. ${payload['doctor_name'] ?? 'your doctor'} has been approved';
      case 'appointment_rejected':
        return 'Your appointment with Dr. ${payload['doctor_name'] ?? 'your doctor'} has been rejected';
      case 'appointment_cancelled':
        return 'Your appointment has been cancelled';
      case 'appointment_rescheduled':
        return 'Your appointment has been rescheduled';
      case 'appointment_completed':
        return 'Your appointment has been completed';
      case 'appointment_no_show':
        return 'No show recorded for your appointment';
      case 'appointment_reminder':
        return 'Reminder: You have an appointment in ${payload['hours'] ?? '24'} hours';
      case 'review_received':
        return 'You received a ${payload['rating'] ?? ''}-star review';
      case 'complaint_filed':
        return 'A new complaint has been filed';
      case 'complaint_resolved':
        return 'Your complaint has been resolved';
      case 'verification_status_changed':
        return 'Your verification status has been updated to ${payload['status'] ?? 'unknown'}';
      default:
        return payload['message'] ?? 'You have a new notification';
    }
  }
}