import 'package:get/get.dart';

import '../../../../data/repositories/appointments_repository.dart';
import '../../../../data/repositories/doctor_repository.dart';
import '../../../data/models/appointment.dart';

class DoctorDashboardController extends GetxController {
  final DoctorRepository _doctorRepository;
  final AppointmentsRepository _appointmentsRepository;

  DoctorDashboardController(
    this._doctorRepository,
    this._appointmentsRepository,
  );

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxMap<String, dynamic> overview = <String, dynamic>{}.obs;
  final RxMap<String, dynamic> profile = <String, dynamic>{}.obs;
  final RxList<Appointment> appointments = <Appointment>[].obs;
  final RxList<Map<String, dynamic>> availability = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> timeOff = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get facilities {
    final raw = profile['facilities'];
    if (raw is List) {
      return raw.map((e) => Map<String, dynamic>.from(e as Map)).toList();
    }
    return [];
  }

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    isLoading.value = true;
    errorMessage.value = '';

    final overviewRes = await _doctorRepository.getOverview();
    if (overviewRes.success && overviewRes.data != null) {
      overview.assignAll(overviewRes.data!);
    }

    final apptRes = await _appointmentsRepository.getAppointmentsForDoctor(limit: 50);
    if (apptRes.success && apptRes.data != null) {
      appointments.assignAll(apptRes.data!.items);
    } else {
      errorMessage.value = apptRes.message ?? 'Failed to load appointments';
    }

    final availRes = await _doctorRepository.listAvailability();
    if (availRes.success && availRes.data != null) {
      availability.assignAll(availRes.data!);
    }

    final profileRes = await _doctorRepository.getProfile();
    if (profileRes.success && profileRes.data != null) {
      profile.assignAll(profileRes.data!);
    }

    final timeOffRes = await _doctorRepository.listTimeOff();
    if (timeOffRes.success && timeOffRes.data != null) {
      timeOff.assignAll(timeOffRes.data!);
    }

    isLoading.value = false;
  }

  Future<bool> updateProfile(Map<String, dynamic> payload) async {
    final res = await _doctorRepository.updateProfile(
      firstName: payload['firstName'] as String?,
      lastName: payload['lastName'] as String?,
      licenseNo: payload['licenseNo'] as String?,
      bio: payload['bio'] as String?,
      email: payload['email'] as String?,
      phone: payload['phone'] as String?,
    );
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Profile update failed';
    return false;
  }

  Future<bool> addAvailability({
    required String facilityId,
    required int weekday,
    required String startTime,
    required String endTime,
  }) async {
    final res = await _doctorRepository.addAvailability(
      facilityId: facilityId,
      weekday: weekday,
      startTime: startTime,
      endTime: endTime,
    );
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not add availability';
    return false;
  }

  Future<bool> deleteAvailability(String id) async {
    final res = await _doctorRepository.deleteAvailability(id);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not delete availability';
    return false;
  }

  Future<bool> addTimeOff({
    required DateTime startAt,
    required DateTime endAt,
    String? reason,
  }) async {
    final res = await _doctorRepository.addTimeOff(
      startAt: startAt,
      endAt: endAt,
      reason: reason,
    );
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not add time off';
    return false;
  }

  Future<bool> deleteTimeOff(String id) async {
    final res = await _doctorRepository.deleteTimeOff(id);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not delete time off';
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
