import 'package:flutter_test/flutter_test.dart';
import 'package:medical_connect_ethiopia/data/models/appointment.dart';
import 'package:medical_connect_ethiopia/data/models/doctor.dart';
import 'package:medical_connect_ethiopia/data/models/facility.dart';
import 'package:medical_connect_ethiopia/data/models/review.dart';
import 'package:medical_connect_ethiopia/data/repositories/complaints_repository.dart';

// Backend directory list endpoints select a subset of columns (no
// user_id/created_at for doctors, no timestamps for facilities), and the
// appointment list aliases names as doctor_first_name/patient_first_name.
// Models must parse those payloads without throwing.
void main() {
  group('Directory list payloads', () {
    test('Facility parses list item without timestamps', () {
      final facility = Facility.fromJson({
        'id': 'f1',
        'name': 'Gondar Referral Hospital',
        'type': 'hospital',
        'city_id': 'c1',
        'city_name': 'Gondar',
        'region_id': 'r1',
        'region_name': 'Amhara',
        'address': 'Piazza, Gondar',
        'lat': '12.600000',
        'lng': '37.466667',
        'phone': '+251581110001',
        'status': 'verified',
      });

      expect(facility.name, 'Gondar Referral Hospital');
      expect(facility.cityName, 'Gondar');
      expect(facility.regionName, 'Amhara');
      expect(facility.isVerified, isTrue);
    });

    test('Doctor parses list item without user_id or timestamps', () {
      final doctor = Doctor.fromJson({
        'id': 'd1',
        'first_name': 'Abebe',
        'last_name': 'Tadesse',
        'specialty_id': 's1',
        'specialty_name': 'Internal Medicine',
        'license_no': 'ETH-MED-1001',
        'bio': 'Senior physician',
        'verification_status': 'verified',
      });

      expect(doctor.fullName, 'Abebe Tadesse');
      expect(doctor.specialtyName, 'Internal Medicine');
      expect(doctor.licenseNumber, 'ETH-MED-1001');
      expect(doctor.isVerified, isTrue);
    });

    test('Appointment derives names from first/last aliases', () {
      final appointment = Appointment.fromJson({
        'id': 'a1',
        'patient_id': 'p1',
        'patient_first_name': 'Hanna',
        'patient_last_name': 'Girma',
        'doctor_id': 'd1',
        'doctor_first_name': 'Abebe',
        'doctor_last_name': 'Tadesse',
        'facility_id': 'f1',
        'facility_name': 'Gondar Referral Hospital',
        'slot_start': '2026-12-20T09:00:00.000Z',
        'slot_end': '2026-12-20T09:30:00.000Z',
        'status': 'pending',
        'reschedule_count': 0,
        'created_at': '2026-12-12T00:00:00.000Z',
        'updated_at': '2026-12-12T00:00:00.000Z',
      });

      expect(appointment.patientName, 'Hanna Girma');
      expect(appointment.doctorName, 'Abebe Tadesse');
      expect(appointment.facilityName, 'Gondar Referral Hospital');
      expect(appointment.canConfirm, isTrue);
    });

    test('Review and Complaint parse backend list payloads', () {
      final review = Review.fromJson({
        'id': 'r1',
        'appointment_id': 'a1',
        'patient_id': 'p1',
        'rating': 5,
        'comment': 'Great care',
        'editable_until': '2026-12-19T00:00:00.000Z',
        'created_at': '2026-12-12T00:00:00.000Z',
        'updated_at': '2026-12-12T00:00:00.000Z',
      });
      expect(review.rating, 5);
      expect(review.isEditable, isTrue);

      final complaint = Complaint.fromJson({
        'id': 'c1',
        'user_id': 'p1',
        'subject': 'Long wait',
        'body': 'Waited two hours',
        'status': 'in_review',
        'target_type': 'appointment',
        'target_id': 'a1',
        'created_at': '2026-12-12T00:00:00.000Z',
        'updated_at': '2026-12-12T00:00:00.000Z',
      });
      expect(complaint.statusDisplay, 'In Review');
      expect(complaint.targetId, 'a1');
    });
  });
}
