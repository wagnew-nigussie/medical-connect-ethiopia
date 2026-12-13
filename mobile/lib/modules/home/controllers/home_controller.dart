import 'package:get/get.dart';
import '../../../../data/repositories/directory_repository.dart';
import '../../../../data/repositories/appointments_repository.dart';
import '../../../../data/repositories/notifications_repository.dart';
import '../../../data/models/facility.dart';
import '../../../data/models/appointment.dart';
import '../../../data/models/notification.dart';

class HomeController extends GetxController {
  final DirectoryRepository _directoryRepository;
  final AppointmentsRepository _appointmentsRepository;
  final NotificationsRepository _notificationsRepository;

  HomeController(
    this._directoryRepository,
    this._appointmentsRepository,
    this._notificationsRepository,
  );

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  
  final RxList<Facility> featuredFacilities = <Facility>[].obs;
  final RxList<Appointment> upcomingAppointments = <Appointment>[].obs;
  final RxInt unreadNotificationsCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    isLoading.value = true;
    errorMessage.value = '';

    await Future.wait([
      loadFeaturedFacilities(),
      loadUpcomingAppointments(),
      loadUnreadNotificationsCount(),
    ]);

    isLoading.value = false;
  }

  Future<void> loadFeaturedFacilities() async {
    try {
      final response = await _directoryRepository.searchFacilities(
        limit: 5,
        type: 'hospital',
      );
      if (response.success && response.data != null) {
        featuredFacilities.assignAll(response.data!.items);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> loadUpcomingAppointments() async {
    try {
      // Backend accepts a single status value, not a comma list.
      final response = await _appointmentsRepository.getMyAppointments(
        limit: 20,
      );
      if (response.success && response.data != null) {
        upcomingAppointments.assignAll(
          response.data!.items
              .where((a) => a.status == 'pending' || a.status == 'approved')
              .take(5),
        );
      }
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> loadUnreadNotificationsCount() async {
    try {
      final response = await _notificationsRepository.getUnreadCount();
      if (response.success && response.data != null) {
        unreadNotificationsCount.value = response.data!;
      }
    } catch (e) {
      // Ignore errors for notification count
    }
  }

  void clearError() {
    errorMessage.value = '';
  }
}