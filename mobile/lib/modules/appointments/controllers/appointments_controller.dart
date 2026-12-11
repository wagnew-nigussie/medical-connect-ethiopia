import 'package:get/get.dart';

import '../../../../data/repositories/appointments_repository.dart';
import '../../../../data/repositories/directory_repository.dart';
import '../../../data/models/appointment.dart';
import '../../../data/models/slot.dart';

class AppointmentsController extends GetxController {
  final AppointmentsRepository _appointmentsRepository;
  final DirectoryRepository _directoryRepository;

  AppointmentsController(
    this._appointmentsRepository,
    this._directoryRepository,
  );

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString filterStatus = ''.obs;
  final RxInt currentPage = 1.obs;
  final RxBool hasMore = true.obs;
  final RxList<Appointment> appointments = <Appointment>[].obs;

  // Booking flow
  final RxString bookingDoctorId = ''.obs;
  final RxString bookingFacilityId = ''.obs;
  final RxList<Slot> availableSlots = <Slot>[].obs;
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  final Rx<Slot?> selectedSlot = Rx<Slot?>(null);
  final RxString bookingReason = ''.obs;

  // Appointment detail
  final Rx<Appointment?> selectedAppointment = Rx<Appointment?>(null);

  @override
  void onInit() {
    super.onInit();
    loadAppointments();
  }

  Future<void> loadAppointments({bool loadMore = false}) async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = '';

    if (!loadMore) {
      currentPage.value = 1;
      appointments.clear();
      hasMore.value = true;
    }

    try {
      final response = await _appointmentsRepository.getMyAppointments(
        status: filterStatus.value.isNotEmpty ? filterStatus.value : null,
        page: currentPage.value,
        limit: 20,
      );

      if (response.success && response.data != null) {
        if (loadMore) {
          appointments.addAll(response.data!.items);
        } else {
          appointments.assignAll(response.data!.items);
        }
        hasMore.value = response.data!.hasNextPage;
        currentPage.value++;
      } else {
        hasMore.value = false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      hasMore.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadAppointmentDetail(String id) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _appointmentsRepository.getAppointment(id);
      if (response.success && response.data != null) {
        selectedAppointment.value = response.data;
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadAvailableSlots({
    required String doctorId,
    required String facilityId,
    required DateTime date,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';
    bookingDoctorId.value = doctorId;
    bookingFacilityId.value = facilityId;
    selectedDate.value = date;
    selectedSlot.value = null;

    try {
      final dateStr =
          '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      final response = await _appointmentsRepository.getAvailableSlots(
        doctorId: doctorId,
        facilityId: facilityId,
        date: dateStr,
      );
      if (response.success && response.data != null) {
        availableSlots.assignAll(response.data!);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> bookAppointment() async {
    if (selectedSlot.value == null) {
      errorMessage.value = 'Please select a time slot';
      return false;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _appointmentsRepository.createAppointment(
        doctorId: bookingDoctorId.value,
        facilityId: bookingFacilityId.value,
        slotStart: selectedSlot.value!.slotStart,
        slotEnd: selectedSlot.value!.slotEnd,
        reasonForVisit: bookingReason.value.isNotEmpty
            ? bookingReason.value
            : null,
      );

      if (response.success && response.data != null) {
        selectedAppointment.value = response.data;
        isLoading.value = false;
        await loadAppointments();
        return true;
      } else {
        errorMessage.value = response.message ?? 'Booking failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> cancelAppointment(String id, {String? reason}) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _appointmentsRepository.cancelAppointment(
        id: id,
        reason: reason,
      );
      if (response.success) {
        await loadAppointments();
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Cancellation failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> rescheduleAppointment({
    required String id,
    required DateTime slotStart,
    required DateTime slotEnd,
    String? reason,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _appointmentsRepository.rescheduleAppointment(
        id: id,
        slotStart: slotStart,
        slotEnd: slotEnd,
        reason: reason,
      );
      if (response.success) {
        await loadAppointments();
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Rescheduling failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  // Doctor/Facility Admin actions
  Future<bool> confirmAppointment(String id) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _appointmentsRepository.confirmAppointment(id);
      if (response.success) {
        await loadAppointments();
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Confirmation failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> rejectAppointment(String id, String reason) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _appointmentsRepository.rejectAppointment(
        id: id,
        reason: reason,
      );
      if (response.success) {
        await loadAppointments();
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Rejection failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> completeAppointment(String id) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _appointmentsRepository.completeAppointment(id);
      if (response.success) {
        await loadAppointments();
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Completion failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> markNoShow(String id) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _appointmentsRepository.markNoShow(id);
      if (response.success) {
        await loadAppointments();
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Failed to mark no-show';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<void> loadDoctorAppointments({bool loadMore = false}) async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = '';

    if (!loadMore) {
      currentPage.value = 1;
      appointments.clear();
      hasMore.value = true;
    }

    try {
      final response = await _appointmentsRepository.getAppointmentsForDoctor(
        status: filterStatus.value.isNotEmpty ? filterStatus.value : null,
        page: currentPage.value,
        limit: 20,
      );

      if (response.success && response.data != null) {
        if (loadMore) {
          appointments.addAll(response.data!.items);
        } else {
          appointments.assignAll(response.data!.items);
        }
        hasMore.value = response.data!.hasNextPage;
        currentPage.value++;
      } else {
        hasMore.value = false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      hasMore.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadFacilityAppointments({bool loadMore = false}) async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = '';

    if (!loadMore) {
      currentPage.value = 1;
      appointments.clear();
      hasMore.value = true;
    }

    try {
      final response = await _appointmentsRepository.getAppointmentsForFacility(
        status: filterStatus.value.isNotEmpty ? filterStatus.value : null,
        page: currentPage.value,
        limit: 20,
      );

      if (response.success && response.data != null) {
        if (loadMore) {
          appointments.addAll(response.data!.items);
        } else {
          appointments.assignAll(response.data!.items);
        }
        hasMore.value = response.data!.hasNextPage;
        currentPage.value++;
      } else {
        hasMore.value = false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      hasMore.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  void setFilterStatus(String status) {
    filterStatus.value = status;
    loadAppointments();
  }

  void clearBookingState() {
    bookingDoctorId.value = '';
    bookingFacilityId.value = '';
    availableSlots.clear();
    selectedDate.value = null;
    selectedSlot.value = null;
    bookingReason.value = '';
  }

  void clearError() {
    errorMessage.value = '';
  }
}
