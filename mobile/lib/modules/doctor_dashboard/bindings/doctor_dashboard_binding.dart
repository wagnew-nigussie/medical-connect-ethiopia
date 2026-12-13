import 'package:get/get.dart';

import '../../../../data/repositories/appointments_repository.dart';
import '../../../../data/repositories/doctor_repository.dart';
import '../controllers/doctor_dashboard_controller.dart';

class DoctorDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DoctorRepository>(() => DoctorRepository());
    Get.lazyPut<AppointmentsRepository>(() => AppointmentsRepository());
    Get.lazyPut<DoctorDashboardController>(
      () => DoctorDashboardController(
        Get.find<DoctorRepository>(),
        Get.find<AppointmentsRepository>(),
      ),
    );
  }
}
