import 'package:get/get.dart';

import '../../../../data/repositories/admin_repository.dart';
import '../../../../data/repositories/directory_repository.dart';
import '../controllers/sysadmin_controller.dart';

class SysadminBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminRepository>(() => AdminRepository());
    Get.lazyPut<DirectoryRepository>(() => DirectoryRepository());
    Get.lazyPut<SysadminController>(
      () => SysadminController(
        Get.find<AdminRepository>(),
        Get.find<DirectoryRepository>(),
      ),
    );
  }
}
