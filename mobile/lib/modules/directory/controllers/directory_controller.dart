import 'package:get/get.dart';
import '../../../../data/repositories/directory_repository.dart';
import '../../../data/models/facility.dart';
import '../../../data/models/doctor.dart';
import '../../../data/models/slot.dart';

class DirectoryController extends GetxController {
  final DirectoryRepository _directoryRepository;

  DirectoryController(this._directoryRepository);

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCityId = ''.obs;
  final RxString selectedRegionId = ''.obs;
  final RxString selectedType = ''.obs;
  final RxString selectedSpecialtyId = ''.obs;
  final RxInt currentPage = 1.obs;
  final RxBool hasMore = true.obs;
  final RxList<Facility> facilities = <Facility>[].obs;
  final RxList<Map<String, dynamic>> regions = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> cities = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> specialties = <Map<String, dynamic>>[].obs;
  
  // Facility detail
  final Rx<Facility?> selectedFacility = Rx<Facility?>(null);
  final RxList<Doctor> facilityDoctors = <Doctor>[].obs;
  final RxList<Map<String, dynamic>> facilityDepartments = <Map<String, dynamic>>[].obs;
  
  // Doctor detail
  final Rx<Doctor?> selectedDoctor = Rx<Doctor?>(null);
  final RxList<Slot> doctorSlots = <Slot>[].obs;
  final RxString selectedDate = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadReferenceData();
  }

  Future<void> loadReferenceData() async {
    await Future.wait([
      loadRegions(),
      loadSpecialties(),
    ]);
  }

  Future<void> loadRegions() async {
    try {
      final response = await _directoryRepository.getRegions();
      if (response.success && response.data != null) {
        regions.assignAll(response.data!);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> loadCities({String? regionId}) async {
    try {
      final response = await _directoryRepository.getCities(regionId: regionId);
      if (response.success && response.data != null) {
        cities.assignAll(response.data!);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> loadSpecialties() async {
    try {
      final response = await _directoryRepository.getSpecialties();
      if (response.success && response.data != null) {
        specialties.assignAll(response.data!);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> searchFacilities({bool loadMore = false}) async {
    if (isLoading.value) return;
    
    isLoading.value = true;
    errorMessage.value = '';

    if (!loadMore) {
      currentPage.value = 1;
      facilities.clear();
      hasMore.value = true;
    }

    try {
      final response = await _directoryRepository.searchFacilities(
        query: searchQuery.value.isNotEmpty ? searchQuery.value : null,
        cityId: selectedCityId.value.isNotEmpty ? selectedCityId.value : null,
        regionId: selectedRegionId.value.isNotEmpty ? selectedRegionId.value : null,
        type: selectedType.value.isNotEmpty ? selectedType.value : null,
        specialtyId: selectedSpecialtyId.value.isNotEmpty ? selectedSpecialtyId.value : null,
        page: currentPage.value,
        limit: 20,
      );

      if (response.success && response.data != null) {
        if (loadMore) {
          facilities.addAll(response.data!.items);
        } else {
          facilities.assignAll(response.data!.items);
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

  Future<void> loadFacilityDetail(String id) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _directoryRepository.getFacility(id);
      if (response.success && response.data != null) {
        selectedFacility.value = response.data;
        await loadFacilityDoctors(id);
        await loadFacilityDepartments(id);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadFacilityDoctors(String facilityId) async {
    try {
      final response = await _directoryRepository.getFacilityDoctors(facilityId: facilityId);
      if (response.success && response.data != null) {
        facilityDoctors.assignAll(response.data!.items);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> loadFacilityDepartments(String facilityId) async {
    try {
      final response = await _directoryRepository.getFacilityDepartments(facilityId);
      if (response.success && response.data != null) {
        facilityDepartments.assignAll(response.data!);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> loadDoctorDetail(String id) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _directoryRepository.getDoctor(id);
      if (response.success && response.data != null) {
        selectedDoctor.value = response.data;
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadDoctorAvailability({
    required String doctorId,
    required String facilityId,
    required String date,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';
    selectedDate.value = date;

    try {
      final response = await _directoryRepository.getDoctorAvailability(
        doctorId: doctorId,
        facilityId: facilityId,
        date: date,
      );
      if (response.success && response.data != null) {
        doctorSlots.assignAll(response.data!);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void clearSearch() {
    searchQuery.value = '';
    selectedCityId.value = '';
    selectedRegionId.value = '';
    selectedType.value = '';
    selectedSpecialtyId.value = '';
    currentPage.value = 1;
    facilities.clear();
    hasMore.value = true;
  }

  void clearError() {
    errorMessage.value = '';
  }
}