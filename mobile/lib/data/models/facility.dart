class Facility {
  final String id;
  final String name;
  final String type;
  final String cityId;
  final String cityName;
  final String regionName;
  final String address;
  final double? latitude;
  final double? longitude;
  final String? phone;
  final String status;
  final String? description;
  final double? averageRating;
  final int? reviewCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  Facility({
    required this.id,
    required this.name,
    required this.type,
    required this.cityId,
    required this.cityName,
    required this.regionName,
    required this.address,
    this.latitude,
    this.longitude,
    this.phone,
    required this.status,
    this.description,
    this.averageRating,
    this.reviewCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Facility.fromJson(Map<String, dynamic> json) {
    return Facility(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      type: json['type'] as String? ?? '',
      cityId: json['city_id'] as String? ?? '',
      cityName: json['city_name'] ?? json['city']?['name'] as String? ?? '',
      regionName: json['region_name'] ?? json['city']?['region']?['name'] as String? ?? '',
      address: json['address'] as String? ?? '',
      // pg returns DECIMAL columns as strings.
      latitude: json['lat'] is num
          ? (json['lat'] as num).toDouble()
          : double.tryParse(json['lat']?.toString() ?? ''),
      longitude: json['lng'] is num
          ? (json['lng'] as num).toDouble()
          : double.tryParse(json['lng']?.toString() ?? ''),
      phone: json['phone'] as String?,
      status: json['status'] as String? ?? '',
      description: json['description'] as String?,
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
      'name': name,
      'type': type,
      'city_id': cityId,
      'city_name': cityName,
      'region_name': regionName,
      'address': address,
      'lat': latitude,
      'lng': longitude,
      'phone': phone,
      'status': status,
      'description': description,
      'average_rating': averageRating,
      'review_count': reviewCount,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  String get typeDisplay {
    switch (type) {
      case 'hospital':
        return 'Hospital';
      case 'clinic':
        return 'Clinic';
      case 'health_center':
        return 'Health Center';
      default:
        return type;
    }
  }

  String get statusDisplay {
    switch (status) {
      case 'verified':
        return 'Verified';
      case 'pending':
        return 'Pending Verification';
      case 'rejected':
        return 'Rejected';
      case 'suspended':
        return 'Suspended';
      default:
        return status;
    }
  }

  bool get isVerified => status == 'verified';
}