import 'package:get/get.dart';

import '../../../../data/repositories/appointments_repository.dart';
import '../../../../data/repositories/directory_repository.dart';
import '../../../../data/repositories/facility_admin_repository.dart';
import '../../../data/models/appointment.dart';

class FacilityAdminController extends GetxController {
  final FacilityAdminRepository _facilityAdminRepository;
  final AppointmentsRepository _appointmentsRepository;
  final DirectoryRepository _directoryRepository;

  FacilityAdminController(
    this._facilityAdminRepository,
    this._appointmentsRepository,
    this._directoryRepository,
  );

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxMap<String, dynamic> overview = <String, dynamic>{}.obs;
  final RxMap<String, dynamic> facility = <String, dynamic>{}.obs;
  final RxList<Map<String, dynamic>> doctors = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> departments = <Map<String, dynamic>>[].obs;
  final RxList<Appointment> appointments = <Appointment>[].obs;
  final RxList<Map<String, dynamic>> hours = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> closures = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> specialties = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    isLoading.value = true;
    errorMessage.value = '';

    final overviewRes = await _facilityAdminRepository.getOverview();
    if (overviewRes.success && overviewRes.data != null) {
      overview.assignAll(overviewRes.data!);
    }

    final facilityRes = await _facilityAdminRepository.getFacility();
    if (facilityRes.success && facilityRes.data != null) {
      facility.assignAll(facilityRes.data!);
    }

    final doctorsRes = await _facilityAdminRepository.listDoctors();
    if (doctorsRes.success && doctorsRes.data != null) {
      doctors.assignAll(doctorsRes.data!);
    }

    final deptsRes = await _facilityAdminRepository.listDepartments();
    if (deptsRes.success && deptsRes.data != null) {
      departments.assignAll(deptsRes.data!);
    }

    final apptRes = await _appointmentsRepository.getAppointmentsForFacility(limit: 50);
    if (apptRes.success && apptRes.data != null) {
      appointments.assignAll(apptRes.data!.items);
    } else {
      errorMessage.value = apptRes.message ?? 'Failed to load appointments';
    }

    final hoursRes = await _facilityAdminRepository.listHours();
    if (hoursRes.success && hoursRes.data != null) {
      hours.assignAll(hoursRes.data!);
    }

    final closuresRes = await _facilityAdminRepository.listClosures();
    if (closuresRes.success && closuresRes.data != null) {
      closures.assignAll(closuresRes.data!);
    }

    final specRes = await _directoryRepository.getSpecialties();
    if (specRes.success && specRes.data != null) {
      specialties.assignAll(specRes.data!);
    }

    isLoading.value = false;
  }

  Future<bool> updateFacility(Map<String, dynamic> payload) async {
    final res = await _facilityAdminRepository.updateFacility(payload);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Facility update failed';
    return false;
  }

  Future<bool> createDepartment(String name, String? description) async {
    final res = await _facilityAdminRepository.createDepartment(
      name: name,
      description: description,
    );
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not create department';
    return false;
  }

  Future<bool> deactivateDepartment(String id) async {
    final res = await _facilityAdminRepository.deactivateDepartment(id);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not deactivate department';
    return false;
  }

  Future<bool> addDoctor(Map<String, dynamic> payload) async {
    final res = await _facilityAdminRepository.addDoctor(
      firstName: payload['firstName'] as String,
      lastName: payload['lastName'] as String,
      phone: payload['phone'] as String?,
      email: payload['email'] as String?,
      password: payload['password'] as String?,
      specialtyId: payload['specialtyId'] as String?,
      licenseNo: payload['licenseNo'] as String?,
      bio: payload['bio'] as String?,
    );
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not add doctor';
    return false;
  }

  /// Replaces the whole week: merges one weekday edit into the current rows
  /// (defaulting untouched days to 09:00-17:00 open) and PUTs all 7 days.
  Future<bool> setWeekdayHours(
    int weekday, {
    required String openTime,
    required String closeTime,
    required bool isClosed,
  }) async {
    final byDay = <int, Map<String, dynamic>>{
      for (final h in hours)
        (h['weekday'] as num).toInt(): {
          'weekday': (h['weekday'] as num).toInt(),
          'openTime': '${h['open_time']}'.substring(0, 5),
          'closeTime': '${h['close_time']}'.substring(0, 5),
          'isClosed': h['is_closed'] as bool? ?? false,
        },
    };
    for (var day = 0; day <= 6; day++) {
      byDay.putIfAbsent(day, () => {
            'weekday': day,
            'openTime': '09:00',
            'closeTime': '17:00',
            'isClosed': false,
          });
    }
    byDay[weekday] = {
      'weekday': weekday,
      'openTime': openTime,
      'closeTime': closeTime,
      'isClosed': isClosed,
    };

    final res = await _facilityAdminRepository.setHours(
      byDay.values.toList()..sort((a, b) => a['weekday'].compareTo(b['weekday'])),
    );
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not save hours';
    return false;
  }

  Future<bool> addClosure({
    required DateTime startAt,
    required DateTime endAt,
    String? reason,
  }) async {
    final res = await _facilityAdminRepository.addClosure(
      startAt: startAt,
      endAt: endAt,
      reason: reason,
    );
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not add closure';
    return false;
  }

  Future<bool> removeClosure(String id) async {
    final res = await _facilityAdminRepository.removeClosure(id);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not remove closure';
    return false;
  }

  Future<bool> confirmAppointment(String id) async {
    final res = await _appointmentsRepository.confirmAppointment(id);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Confirmation failed';
    return false;
  }

  Future<bool> rejectAppointment(String id, String reason) async {
    final res = await _appointmentsRepository.rejectAppointment(id: id, reason: reason);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Rejection failed';
    return false;
  }

  Future<bool> completeAppointment(String id) async {
    final res = await _appointmentsRepository.completeAppointment(id);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Completion failed';
    return false;
  }

  Future<bool> markNoShow(String id) async {
    final res = await _appointmentsRepository.markNoShow(id);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Failed to mark no-show';
    return false;
  }
}
