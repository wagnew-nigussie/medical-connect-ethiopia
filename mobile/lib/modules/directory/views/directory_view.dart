import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/directory_controller.dart';

class DirectoryView extends StatelessWidget {
  const DirectoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final directoryController = Get.find<DirectoryController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Find Healthcare'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterSheet(context, directoryController),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: AppTextField(
              label: 'Search',
              hint: 'Search facilities, doctors, specialties...',
              prefixIcon: Icons.search,
              onChanged: (value) {
                directoryController.searchQuery.value = value;
                directoryController.searchFacilities();
              },
            ),
          ),
          
          // Filter chips
          Obx(() => _buildFilterChips(directoryController)),
          
          // Results
          Expanded(
            child: Obx(() {
              if (directoryController.isLoading.value && directoryController.facilities.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              
              if (directoryController.facilities.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off, size: 64, color: Color(0xFF9E9E9E)),
                      SizedBox(height: 16),
                      Text(
                        'No facilities found',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Try adjusting your filters',
                        style: TextStyle(color: Color(0xFF757575)),
                      ),
                    ],
                  ),
                );
              }
              
              return RefreshIndicator(
                onRefresh: () => directoryController.searchFacilities(),
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: directoryController.facilities.length + 
                      (directoryController.hasMore.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == directoryController.facilities.length) {
                      if (directoryController.hasMore.value) {
                        directoryController.searchFacilities(loadMore: true);
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      return const SizedBox.shrink();
                    }
                    final facility = directoryController.facilities[index];
                    return _FacilityListItem(facility: facility);
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips(DirectoryController controller) {
    return Container(
      height: 50,
      color: Colors.white,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          _FilterChip(
            label: 'All Types',
            selected: controller.selectedType.isEmpty,
            onTap: () {
              controller.selectedType.value = '';
              controller.searchFacilities();
            },
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'Hospitals',
            selected: controller.selectedType == 'hospital',
            onTap: () {
              controller.selectedType.value = 'hospital';
              controller.searchFacilities();
            },
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'Clinics',
            selected: controller.selectedType == 'clinic',
            onTap: () {
              controller.selectedType.value = 'clinic';
              controller.searchFacilities();
            },
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'Health Centers',
            selected: controller.selectedType == 'health_center',
            onTap: () {
              controller.selectedType.value = 'health_center';
              controller.searchFacilities();
            },
          ),
        ],
      ),
    );
  }

  void _showFilterSheet(BuildContext context, DirectoryController controller) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
    final l10n = AppLocalizations.of(context)!;
    return DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        expand: false,
        builder: (context, scrollController) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Filters',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                  TextButton(
                    onPressed: () {
                      controller.clearSearch();
                      Get.back();
                    },
                    child: Text(l10n.clearAll),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(l10n.facilityType, style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _TypeChip(type: '', label: l10n.all),
                  _TypeChip(type: 'hospital', label: l10n.facilityHospital),
                  _TypeChip(type: 'clinic', label: l10n.facilityClinic),
                  _TypeChip(type: 'health_center', label: l10n.facilityHealthCenter),
                ],
              ),
              const SizedBox(height: 24),
              Text(l10n.region, style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              Obx(() => DropdownButtonFormField<String>(
                value: controller.selectedRegionId.value.isEmpty ? null : controller.selectedRegionId.value,
                decoration: InputDecoration(
                  hintText: l10n.selectRegion,
                  border: OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(value: '', child: Text(l10n.allRegions)),
                  ...controller.regions.map((r) => DropdownMenuItem(
                    value: r['id'],
                    child: Text(r['name']),
                  )),
                ],
                onChanged: (value) {
                  controller.selectedRegionId.value = value ?? '';
                  controller.loadCities(regionId: value);
                  controller.searchFacilities();
                },
              )),
              const SizedBox(height: 16),
              Text(l10n.city, style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              Obx(() => DropdownButtonFormField<String>(
                value: controller.selectedCityId.value.isEmpty ? null : controller.selectedCityId.value,
                decoration: InputDecoration(
                  hintText: l10n.selectCity,
                  border: OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(value: '', child: Text(l10n.allCities)),
                  ...controller.cities.map((c) => DropdownMenuItem(
                    value: c['id'],
                    child: Text(c['name']),
                  )),
                ],
                onChanged: (value) {
                  controller.selectedCityId.value = value ?? '';
                  controller.searchFacilities();
                },
              )),
              const SizedBox(height: 16),
              Text(l10n.specialtyFilter, style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              Obx(() => DropdownButtonFormField<String>(
                value: controller.selectedSpecialtyId.value.isEmpty ? null : controller.selectedSpecialtyId.value,
                decoration: InputDecoration(
                  hintText: l10n.selectSpecialty,
                  border: OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(value: '', child: Text(l10n.allSpecialties)),
                  ...controller.specialties.map((s) => DropdownMenuItem(
                    value: s['id'],
                    child: Text(s['name']),
                  )),
                ],
                onChanged: (value) {
                  controller.selectedSpecialtyId.value = value ?? '';
                  controller.searchFacilities();
                },
              )),
            ],
          ),
        ),
      );
    }
  );
}
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF006D77) : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? const Color(0xFF006D77) : const Color(0xFFE0E0E0),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF1C1B1F),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  final String type;
  final String label;

  const _TypeChip({required this.type, required this.label});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DirectoryController>();
    final selected = controller.selectedType.value == type;
    
    return GestureDetector(
      onTap: () {
        controller.selectedType.value = type;
        controller.searchFacilities();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF006D77) : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? const Color(0xFF006D77) : const Color(0xFFE0E0E0),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF1C1B1F),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _FacilityListItem extends StatelessWidget {
  final dynamic facility;

  const _FacilityListItem({required this.facility});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => Get.toNamed('/facility-detail', arguments: {'id': facility.id}),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF006D77).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  facility.type == 'hospital' 
                      ? Icons.local_hospital 
                      : facility.type == 'clinic' 
                          ? Icons.medical_services 
                          : Icons.health_and_safety,
                  color: const Color(0xFF006D77),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            facility.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1C1B1F),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: facility.isVerified 
                                ? const Color(0xFF388E3C).withOpacity(0.1)
                                : const Color(0xFFF57C00).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            facility.typeDisplay,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: facility.isVerified 
                                  ? const Color(0xFF388E3C)
                                  : const Color(0xFFF57C00),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 14,
                          color: Color(0xFF757575),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${facility.cityName}, ${facility.regionName}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF757575),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    if (facility.averageRating != null)
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            size: 14,
                            color: Colors.amber,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${facility.averageRating!.toStringAsFixed(1)} • ${facility.reviewCount ?? 0} reviews',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF757575),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Color(0xFF9E9E9E),
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}