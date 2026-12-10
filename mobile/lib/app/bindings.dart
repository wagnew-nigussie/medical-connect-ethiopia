import 'package:get/get.dart';

/// Global dependency bindings.
///
/// The app currently uses lightweight static services (DioClient/SecureStorage).
/// This binding exists as the standard extension point for future GetX
/// controllers/services.
class AppBindings extends Bindings {
  @override
  void dependencies() {
    // Add shared controllers/services here as modules grow.
  }
}
