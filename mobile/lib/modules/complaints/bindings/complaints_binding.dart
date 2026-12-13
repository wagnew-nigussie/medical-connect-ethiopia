import 'package:get/get.dart';

import '../../../../data/repositories/complaints_repository.dart';
import '../controllers/complaints_controller.dart';

class ComplaintsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ComplaintsRepository>(() => ComplaintsRepository());
    Get.lazyPut<ComplaintsController>(
      () => ComplaintsController(Get.find<ComplaintsRepository>()),
    );
  }
}
