import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../controllers/appointments_controller.dart';

class AppointmentsView extends StatelessWidget {
  const AppointmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appointmentsController = Get.find<AppointmentsController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(l10n.myAppointments),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              appointmentsController.setFilterStatus(value);
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: '', child: Text(l10n.all)),
              PopupMenuItem(value: 'pending', child: Text(l10n.pending)),
              PopupMenuItem(value: 'approved', child: Text(l10n.approved)),
              PopupMenuItem(value: 'completed', child: Text(l10n.completed)),
              PopupMenuItem(value: 'cancelled', child: Text(l10n.cancelled)),
              PopupMenuItem(value: 'rejected', child: Text(l10n.rejected)),
            ],
            child: const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(Icons.filter_list),
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (appointmentsController.isLoading.value && appointmentsController.appointments.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (appointmentsController.appointments.isEmpty) {
          return RefreshIndicator(
            onRefresh: () => appointmentsController.loadAppointments(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calendar_today, size: 64, color: Color(0xFF9E9E9E)),
                      SizedBox(height: 16),
                      Text(
                        l10n.noAppointmentsYet,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 8),
                      Text(
                        l10n.bookFirstAppointment,
                        style: TextStyle(color: Color(0xFF757575)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => appointmentsController.loadAppointments(),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: appointmentsController.appointments.length +
                (appointmentsController.hasMore.value ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == appointmentsController.appointments.length) {
                if (appointmentsController.hasMore.value) {
                  appointmentsController.loadAppointments(loadMore: true);
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                return const SizedBox.shrink();
              }
              final appointment = appointmentsController.appointments[index];
              return _AppointmentCard(appointment: appointment, controller: appointmentsController);
            },
          ),
        );
      }),
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  final dynamic appointment;
  final AppointmentsController controller;

  const _AppointmentCard({required this.appointment, required this.controller});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
        onTap: () => Get.toNamed('/appointment-detail', arguments: {'id': appointment.id}),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 60,
                    decoration: BoxDecoration(
                      color: appointment.statusColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appointment.doctorName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1C1B1F),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          appointment.facilityName,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF757575),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_today,
                              size: 14,
                              color: Color(0xFF757575),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${appointment.slotStart.day}/${appointment.slotStart.month}/${appointment.slotStart.year}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF757575),
                              ),
                            ),
                            const SizedBox(width: 16),
                            const Icon(
                              Icons.access_time,
                              size: 14,
                              color: Color(0xFF757575),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${appointment.slotStart.hour.toString().padLeft(2, '0')}:${appointment.slotStart.minute.toString().padLeft(2, '0')} - ${appointment.slotEnd.hour.toString().padLeft(2, '0')}:${appointment.slotEnd.minute.toString().padLeft(2, '0')}',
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
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: appointment.statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      appointment.statusDisplay,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: appointment.statusColor,
                      ),
                    ),
                  ),
                ],
              ),
              if (appointment.statusDisplay == l10n.pending ||
                  appointment.statusDisplay == l10n.approved) ...[
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (appointment.canCancel)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _showCancelDialog(context),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            side: const BorderSide(color: Colors.red),
                          ),
                          child: Text(l10n.cancel),
                        ),
                      ),
                    if (appointment.canCancel && appointment.canReschedule)
                      const SizedBox(width: 12),
                    if (appointment.canReschedule)
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            // Navigate to reschedule
                          },
                          child: Text(l10n.reschedule),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _showCancelDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.cancelAppointment),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.areYouSureCancel),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(
                labelText: 'Reason (optional)',
                hintText: 'Enter cancellation reason',
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(l10n.keepAppointment),
          ),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              await controller.cancelAppointment(appointment.id, reason: reasonController.text.trim().isNotEmpty ? reasonController.text : null);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.cancelAppointment),
          ),
        ],
      ),
    );
  }
}
