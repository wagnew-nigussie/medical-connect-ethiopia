import 'package:get/get.dart';
import '../../../../data/repositories/directory_repository.dart';
import '../../../../data/repositories/appointments_repository.dart';
import '../../../../data/repositories/notifications_repository.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DirectoryRepository>(() => DirectoryRepository());
    Get.lazyPut<AppointmentsRepository>(() => AppointmentsRepository());
    Get.lazyPut<NotificationsRepository>(() => NotificationsRepository());
    Get.lazyPut<HomeController>(() => HomeController(
      Get.find<DirectoryRepository>(),
      Get.find<AppointmentsRepository>(),
      Get.find<NotificationsRepository>(),
    ));
  }
}