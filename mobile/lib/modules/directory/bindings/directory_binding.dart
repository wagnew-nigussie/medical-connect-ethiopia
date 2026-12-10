import 'package:get/get.dart';
import '../../../../data/repositories/directory_repository.dart';
import '../controllers/directory_controller.dart';

class DirectoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DirectoryRepository>(() => DirectoryRepository());
    Get.lazyPut<DirectoryController>(() => DirectoryController(Get.find<DirectoryRepository>()));
  }
}