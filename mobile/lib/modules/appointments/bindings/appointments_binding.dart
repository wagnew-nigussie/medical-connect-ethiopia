import 'package:get/get.dart';
import '../../../../data/repositories/appointments_repository.dart';
import '../../../../data/repositories/directory_repository.dart';
import '../controllers/appointments_controller.dart';

class AppointmentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppointmentsRepository>(() => AppointmentsRepository());
    Get.lazyPut<DirectoryRepository>(() => DirectoryRepository());
    Get.lazyPut<AppointmentsController>(() => AppointmentsController(
      Get.find<AppointmentsRepository>(),
      Get.find<DirectoryRepository>(),
    ));
  }
}