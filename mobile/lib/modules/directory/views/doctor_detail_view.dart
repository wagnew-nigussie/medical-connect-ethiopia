import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_theme.dart';
import '../../../../app/routes.dart';
import '../controllers/directory_controller.dart';

class DoctorDetailView extends StatelessWidget {
  final String doctorId;

  const DoctorDetailView({super.key, required this.doctorId});

  @override
  Widget build(BuildContext context) {
    final directoryController = Get.find<DirectoryController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      directoryController.loadDoctorDetail(doctorId);
    });

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Obx(() {
        if (directoryController.isLoading.value &&
            directoryController.selectedDoctor.value == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final doctor = directoryController.selectedDoctor.value;
        if (doctor == null) {
          return const Center(child: Text('Doctor not found'));
        }

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 280,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color(0xFF006D77),
                        const Color(0xFF004D52),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 40,
                                  backgroundColor: Colors.white.withOpacity(
                                    0.2,
                                  ),
                                  child: Text(
                                    doctor.fullName.isNotEmpty
                                        ? doctor.fullName[0]
                                        : 'D',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 32,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        doctor.fullName,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        doctor.specialtyName ??
                                            'General Practitioner',
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 16,
                                        ),
                                      ),
                                      if (doctor.facilityName != null) ...[
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.location_on,
                                              color: Colors.white70,
                                              size: 14,
                                            ),
                                            const SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                doctor.facilityName!,
                                                style: const TextStyle(
                                                  color: Colors.white70,
                                                  fontSize: 14,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: doctor.isVerified
                                        ? Colors.green.withOpacity(0.2)
                                        : Colors.orange.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    doctor.verificationStatusDisplay,
                                    style: TextStyle(
                                      color: doctor.isVerified
                                          ? Colors.green
                                          : Colors.orange,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Bio
                    if (doctor.bio != null && doctor.bio!.isNotEmpty) ...[
                      const Text(
                        'About',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        doctor.bio!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF4A4A4A),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // License
                    if (doctor.licenseNumber != null) ...[
                      const Text(
                        'License',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE0E0E0)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.badge, color: Color(0xFF006D77)),
                            const SizedBox(width: 12),
                            Text(
                              doctor.licenseNumber!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Availability
                    const Text(
                      'Available Slots',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _AvailabilitySelector(
                      doctorId: doctor.id,
                      facilityId: doctor.facilityId ?? '',
                      doctorName: doctor.fullName,
                    ),
                    const SizedBox(height: 24),

                    // Reviews summary
                    if (doctor.averageRating != null) ...[
                      const Text(
                        'Reviews',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE0E0E0)),
                        ),
                        child: Row(
                          children: [
                            Column(
                              children: [
                                Text(
                                  doctor.averageRating!.toStringAsFixed(1),
                                  style: const TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF006D77),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: List.generate(
                                    5,
                                    (index) => Icon(
                                      Icons.star,
                                      size: 20,
                                      color:
                                          index <
                                              (doctor.averageRating ?? 0)
                                                  .round()
                                          ? Colors.amber
                                          : Colors.amber.withOpacity(0.3),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${doctor.reviewCount ?? 0} reviews',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF757575),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _RatingBar(
                                    label: 'Doctor',
                                    rating: doctor.effectiveDoctorRating
                                        .toDouble(),
                                  ),
                                  const SizedBox(height: 8),
                                  _RatingBar(
                                    label: 'Facility',
                                    rating: doctor.effectiveFacilityRating
                                        .toDouble(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _AvailabilitySelector extends StatelessWidget {
  final String doctorId;
  final String facilityId;
  final String doctorName;

  const _AvailabilitySelector({
    required this.doctorId,
    required this.facilityId,
    required this.doctorName,
  });

  @override
  Widget build(BuildContext context) {
    final directoryController = Get.find<DirectoryController>();

    return Column(
      children: [
        // Date selector
        SizedBox(
          height: 80,
          child: Obx(() {
            final now = DateTime.now();
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 14,
              itemBuilder: (context, index) {
                final date = now.add(Duration(days: index));
                final isSelected =
                    directoryController.selectedDate.value.isNotEmpty &&
                    directoryController.selectedDate.value ==
                        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

                return GestureDetector(
                  onTap: () {
                    final dateStr =
                        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
                    directoryController.loadDoctorAvailability(
                      doctorId: doctorId,
                      facilityId: facilityId,
                      date: dateStr,
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 60,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF006D77)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF006D77)
                            : const Color(0xFFE0E0E0),
                      ),
                      boxShadow: [
                        if (!isSelected)
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _getDayName(date.weekday),
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF757575),
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          date.day.toString(),
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF1C1B1F),
                            fontWeight: FontWeight.w700,
                            fontSize: 24,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _getMonthName(date.month),
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white70
                                : const Color(0xFF757575),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }),
        ),

        // Time slots
        const SizedBox(height: 16),
        Obx(() {
          if (directoryController.doctorSlots.isEmpty) {
            return Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: const Center(
                child: Text('No available slots for selected date'),
              ),
            );
          }

          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: directoryController.doctorSlots.map((slot) {
              final startTime = slot.slotStart;
              final endTime = slot.slotEnd;
              final timeStr =
                  '${startTime.hour.toString().padLeft(2, '0')}:${startTime.minute.toString().padLeft(2, '0')} - ${endTime.hour.toString().padLeft(2, '0')}:${endTime.minute.toString().padLeft(2, '0')}';

              return GestureDetector(
                onTap: slot.isAvailable
                    ? () {
                        Get.toNamed(
                          '${Routes.bookAppointment}'
                          '?doctorId=${Uri.encodeQueryComponent(doctorId)}'
                          '&facilityId=${Uri.encodeQueryComponent(facilityId)}'
                          '&date=${Uri.encodeQueryComponent(directoryController.selectedDate.value)}'
                          '&slotStart=${Uri.encodeQueryComponent(slot.slotStart.toIso8601String())}',
                        );
                      }
                    : null,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: slot.isAvailable
                        ? Colors.white
                        : const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: slot.isAvailable
                          ? const Color(0xFFE0E0E0)
                          : const Color(0xFFE0E0E0),
                    ),
                    boxShadow: slot.isAvailable
                        ? [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 16,
                        color: Color(0xFF006D77),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        timeStr,
                        style: TextStyle(
                          color: slot.isAvailable
                              ? const Color(0xFF1C1B1F)
                              : const Color(0xFF9E9E9E),
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      if (!slot.isAvailable) ...[
                        const SizedBox(width: 8),
                        const Text(
                          'Booked',
                          style: TextStyle(
                            color: Color(0xFF9E9E9E),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        }),
      ],
    );
  }

  String _getDayName(int weekday) {
    const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return names[weekday - 1];
  }

  String _getMonthName(int month) {
    const names = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return names[month - 1];
  }
}

class _RatingBar extends StatelessWidget {
  final String label;
  final double rating;

  const _RatingBar({required this.label, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF4A4A4A),
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: List.generate(
            5,
            (index) => Icon(
              Icons.star,
              size: 16,
              color: index < rating.round()
                  ? Colors.amber
                  : Colors.amber.withOpacity(0.3),
            ),
          ),
        ),
      ],
    );
  }
}
