import 'package:get/get.dart';

import '../../../../data/repositories/complaints_repository.dart';

class ComplaintsController extends GetxController {
  final ComplaintsRepository _complaintsRepository;

  ComplaintsController(this._complaintsRepository);

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxList<Complaint> complaints = <Complaint>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadComplaints();
  }

  Future<void> loadComplaints() async {
    isLoading.value = true;
    errorMessage.value = '';
    final res = await _complaintsRepository.getMyComplaints(limit: 50);
    if (res.success && res.data != null) {
      complaints.assignAll(res.data!.items);
    } else {
      errorMessage.value = res.message ?? 'Failed to load complaints';
    }
    isLoading.value = false;
  }

  Future<bool> fileComplaint(String subject, String description) async {
    final res = await _complaintsRepository.createComplaint(
      subject: subject,
      body: description,
    );
    if (res.success) {
      await loadComplaints();
      return true;
    }
    errorMessage.value = res.message ?? 'Could not submit complaint';
    return false;
  }
}
