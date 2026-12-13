class Review {
  final String id;
  final String appointmentId;
  final String patientId;
  final String patientName;
  final int rating;
  final int? doctorRating;
  final int? facilityRating;
  final String? comment;
  final DateTime editableUntil;
  final DateTime createdAt;
  final DateTime updatedAt;

  Review({
    required this.id,
    required this.appointmentId,
    required this.patientId,
    required this.patientName,
    required this.rating,
    this.doctorRating,
    this.facilityRating,
    this.comment,
    required this.editableUntil,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] as String? ?? '',
      appointmentId: json['appointment_id'] as String? ?? '',
      patientId: json['patient_id'] as String? ?? '',
      patientName: json['patient_name'] ?? json['patient']?['full_name'] as String? ?? '',
      rating: (json['rating'] as num?)?.toInt() ?? 0,
      doctorRating: (json['doctor_rating'] as num?)?.toInt(),
      facilityRating: (json['facility_rating'] as num?)?.toInt(),
      comment: json['comment'] as String?,
      editableUntil: DateTime.tryParse(json['editable_until'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'appointment_id': appointmentId,
      'patient_id': patientId,
      'patient_name': patientName,
      'rating': rating,
      'doctor_rating': doctorRating,
      'facility_rating': facilityRating,
      'comment': comment,
      'editable_until': editableUntil.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  bool get isEditable => DateTime.now().isBefore(editableUntil);
  int get effectiveDoctorRating => doctorRating ?? rating;
  int get effectiveFacilityRating => facilityRating ?? rating;
}