import 'package:get/get.dart';

import '../../../../data/repositories/admin_repository.dart';
import '../../../../data/repositories/directory_repository.dart';

class SysadminController extends GetxController {
  final AdminRepository _adminRepository;
  final DirectoryRepository _directoryRepository;

  SysadminController(this._adminRepository, this._directoryRepository);

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxMap<String, dynamic> overview = <String, dynamic>{}.obs;
  final RxList<Map<String, dynamic>> facilities = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> doctors = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> users = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> complaints = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> auditLogs = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> regions = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    isLoading.value = true;
    errorMessage.value = '';

    final overviewRes = await _adminRepository.getOverview();
    if (overviewRes.success && overviewRes.data != null) {
      overview.assignAll(overviewRes.data!);
    }

    final facilitiesRes = await _adminRepository.listFacilities(status: 'pending');
    if (facilitiesRes.success && facilitiesRes.data != null) {
      facilities.assignAll(facilitiesRes.data!.items);
    } else {
      errorMessage.value = facilitiesRes.message ?? 'Failed to load facilities';
    }

    final doctorsRes = await _adminRepository.listDoctors(status: 'pending');
    if (doctorsRes.success && doctorsRes.data != null) {
      doctors.assignAll(doctorsRes.data!.items);
    }

    final usersRes = await _adminRepository.listUsers(limit: 50);
    if (usersRes.success && usersRes.data != null) {
      users.assignAll(usersRes.data!.items);
    }

    final complaintsRes = await _adminRepository.listComplaints(limit: 50);
    if (complaintsRes.success && complaintsRes.data != null) {
      complaints.assignAll(complaintsRes.data!.items);
    }

    final auditRes = await _adminRepository.listAuditLogs(limit: 50);
    if (auditRes.success && auditRes.data != null) {
      auditLogs.assignAll(auditRes.data!.items);
    }

    final regionsRes = await _directoryRepository.getRegions();
    if (regionsRes.success && regionsRes.data != null) {
      regions.assignAll(regionsRes.data!);
    }

    isLoading.value = false;
  }

  Future<bool> setUserStatus(String id, String status) async {
    final res = await _adminRepository.updateUserStatus(id, status: status);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'User status update failed';
    return false;
  }

  Future<bool> setComplaintStatus(String id, String status) async {
    final res = await _adminRepository.updateComplaintStatus(id, status: status);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Complaint update failed';
    return false;
  }

  Future<bool> createReference({
    required String type,
    required String name,
    String? regionId,
  }) async {
    final res = await _adminRepository.createReference(
      type: type,
      name: name,
      regionId: regionId,
    );
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not create reference data';
    return false;
  }

  Future<bool> verifyFacility(String id, String status) async {
    final res = await _adminRepository.verifyFacility(id, status: status);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Facility verification failed';
    return false;
  }

  Future<bool> verifyDoctor(String id, String status) async {
    final res = await _adminRepository.verifyDoctor(id, status: status);
    if (res.success) {
      await loadDashboard();
      return true;
    }
    errorMessage.value = res.message ?? 'Doctor verification failed';
    return false;
  }
}
