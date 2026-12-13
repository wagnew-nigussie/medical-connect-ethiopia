import 'package:get/get.dart';

import '../../../../data/repositories/appointments_repository.dart';
import '../../../../data/repositories/directory_repository.dart';
import '../../../../data/repositories/facility_admin_repository.dart';
import '../controllers/facility_admin_controller.dart';

class FacilityAdminBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FacilityAdminRepository>(() => FacilityAdminRepository());
    Get.lazyPut<AppointmentsRepository>(() => AppointmentsRepository());
    Get.lazyPut<DirectoryRepository>(() => DirectoryRepository());
    Get.lazyPut<FacilityAdminController>(
      () => FacilityAdminController(
        Get.find<FacilityAdminRepository>(),
        Get.find<AppointmentsRepository>(),
        Get.find<DirectoryRepository>(),
      ),
    );
  }
}
