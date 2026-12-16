import 'package:flutter/material.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'package:get/get.dart';

import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../../app/routes.dart';
import '../../../data/models/slot.dart';
import '../controllers/appointments_controller.dart';

class BookAppointmentView extends StatefulWidget {
  final String doctorId;
  final String facilityId;
  final String date;
  final String slotStart;

  const BookAppointmentView({
    super.key,
    required this.doctorId,
    required this.facilityId,
    required this.date,
    required this.slotStart,
  });

  @override
  State<BookAppointmentView> createState() => _BookAppointmentViewState();
}

class _BookAppointmentViewState extends State<BookAppointmentView> {
  late final AppointmentsController appointmentsController;

  @override
  void initState() {
    super.initState();
    appointmentsController = Get.find<AppointmentsController>();
    _loadSelectedSlots();
  }

  Future<void> _loadSelectedSlots() async {
    appointmentsController.clearBookingState();

    await appointmentsController.loadAvailableSlots(
      doctorId: widget.doctorId,
      facilityId: widget.facilityId,
      date: DateTime.parse(widget.date),
    );

    final selectedStart = DateTime.parse(widget.slotStart);

    for (final Slot slot in appointmentsController.availableSlots) {
      if (slot.isAvailable && slot.slotStart.isAtSameMomentAs(selectedStart)) {
        appointmentsController.selectedSlot.value = slot;
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.bookAppointment)),
      body: Obx(() {
        if (appointmentsController.isLoading.value &&
            appointmentsController.availableSlots.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        final selectedSlot = appointmentsController.selectedSlot.value;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Booking Details',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _InfoRow(label: 'Doctor ID', value: widget.doctorId),
                    _InfoRow(label: 'Facility ID', value: widget.facilityId),
                    if (selectedSlot != null) ...[
                      _InfoRow(
                        label: 'Date',
                        value:
                            '${selectedSlot.slotStart.day}/${selectedSlot.slotStart.month}/${selectedSlot.slotStart.year}',
                      ),
                      _InfoRow(
                        label: 'Time',
                        value:
                            '${selectedSlot.slotStart.hour.toString().padLeft(2, '0')}:${selectedSlot.slotStart.minute.toString().padLeft(2, '0')} - ${selectedSlot.slotEnd.hour.toString().padLeft(2, '0')}:${selectedSlot.slotEnd.minute.toString().padLeft(2, '0')}',
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Available Time Slots',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              if (appointmentsController.availableSlots.isEmpty)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE0E0E0)),
                  ),
                  child: const Center(
                    child: Text(
                      'No available slots. Please select another date.',
                    ),
                  ),
                )
              else
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: appointmentsController.availableSlots.map((slot) {
                    final isSelected =
                        selectedSlot?.slotStart.isAtSameMomentAs(
                          slot.slotStart,
                        ) ??
                        false;

                    return GestureDetector(
                      onTap: slot.isAvailable
                          ? () {
                              appointmentsController.selectedSlot.value = slot;
                            }
                          : null,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF006D77)
                              : (slot.isAvailable
                                    ? Colors.white
                                    : const Color(0xFFF5F5F5)),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF006D77)
                                : const Color(0xFFE0E0E0),
                          ),
                        ),
                        child: Text(
                          '${slot.slotStart.hour.toString().padLeft(2, '0')}:${slot.slotStart.minute.toString().padLeft(2, '0')} - ${slot.slotEnd.hour.toString().padLeft(2, '0')}:${slot.slotEnd.minute.toString().padLeft(2, '0')}',
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : (slot.isAvailable
                                      ? const Color(0xFF1C1B1F)
                                      : const Color(0xFF9E9E9E)),
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              const SizedBox(height: 24),
              const Text(
                'Reason for Visit (Optional)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Reason',
                hint: 'Describe your symptoms or reason for visit',
                maxLines: 4,
                onChanged: (value) {
                  appointmentsController.bookingReason.value = value;
                },
              ),
              const SizedBox(height: 32),
              Obx(
                () => PrimaryButton(
                  text: appointmentsController.selectedSlot.value == null
                      ? 'Select a time slot'
                      : 'Book Appointment',
                  isLoading: appointmentsController.isLoading.value,
                  onPressed: appointmentsController.selectedSlot.value == null
                      ? null
                      : () async {
                          final success = await appointmentsController
                              .bookAppointment();

                          if (success) {
                            Get.offAllNamed(Routes.appointments);
                            Get.snackbar(
                              'Success',
                              'Appointment booked successfully',
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.green,
                              colorText: Colors.white,
                            );
                          } else {
                            Get.snackbar(
                              'Error',
                              appointmentsController.errorMessage.value,
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                          }
                        },
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF757575),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1C1B1F),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
