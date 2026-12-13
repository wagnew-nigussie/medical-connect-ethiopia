class Doctor {
  final String id;
  final String userId;
  final String firstName;
  final String lastName;
  final String fullName;
  final String? specialtyId;
  final String? specialtyName;
  final String? licenseNumber;
  final String? bio;
  final String verificationStatus;
  final String? facilityId;
  final String? facilityName;
  final double? averageRating;
  final int? reviewCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  Doctor({
    required this.id,
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.fullName,
    this.specialtyId,
    this.specialtyName,
    this.licenseNumber,
    this.bio,
    required this.verificationStatus,
    this.facilityId,
    this.facilityName,
    this.averageRating,
    this.reviewCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      fullName: json['full_name'] ?? '${json['first_name'] ?? ''} ${json['last_name'] ?? ''}',
      specialtyId: json['specialty_id'] as String?,
      specialtyName: json['specialty_name'] ?? json['specialty']?['name'] as String?,
      licenseNumber: json['license_no'] ?? json['license_number'] as String?,
      bio: json['bio'] as String?,
      verificationStatus: json['verification_status'] as String? ?? '',
      facilityId: json['facility_id'] as String?,
      facilityName: json['facility_name'] as String?,
      averageRating: json['average_rating'] != null ? (json['average_rating'] as num).toDouble() : null,
      reviewCount: json['review_count'] as int?,
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'first_name': firstName,
      'last_name': lastName,
      'full_name': fullName,
      'specialty_id': specialtyId,
      'specialty_name': specialtyName,
      'license_no': licenseNumber,
      'bio': bio,
      'verification_status': verificationStatus,
      'facility_id': facilityId,
      'facility_name': facilityName,
      'average_rating': averageRating,
      'review_count': reviewCount,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  String get verificationStatusDisplay {
    switch (verificationStatus) {
      case 'verified':
        return 'Verified';
      case 'pending':
        return 'Pending Verification';
      case 'rejected':
        return 'Rejected';
      case 'suspended':
        return 'Suspended';
      default:
        return verificationStatus;
    }
  }

  bool get isVerified => verificationStatus == 'verified';

  int get effectiveDoctorRating => (averageRating?.round() ?? 0);
  int get effectiveFacilityRating => (averageRating?.round() ?? 0);
}