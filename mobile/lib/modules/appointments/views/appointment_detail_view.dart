import 'package:flutter/material.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'package:get/get.dart';
import '../../../../data/repositories/complaints_repository.dart';
import '../../../../data/repositories/reviews_repository.dart';
import '../controllers/appointments_controller.dart';

class AppointmentDetailView extends StatelessWidget {
  final String appointmentId;

  const AppointmentDetailView({super.key, required this.appointmentId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appointmentsController = Get.find<AppointmentsController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      appointmentsController.loadAppointmentDetail(appointmentId);
    });

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(l10n.appointmentDetails),
      ),
      body: Obx(() {
        if (appointmentsController.isLoading.value && appointmentsController.selectedAppointment.value == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final appointment = appointmentsController.selectedAppointment.value;
        if (appointment == null) {
          return const Center(child: Text('Appointment not found'));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Status card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: appointment.statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: appointment.statusColor.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: appointment.statusColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.event,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            appointment.statusDisplay,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: appointment.statusColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            appointment.doctorName,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF4A4A4A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Appointment details
              _buildSectionTitle('Appointment Details'),
              const SizedBox(height: 12),
              _DetailCard(
                children: [
                  _DetailRow(
                    icon: Icons.calendar_today,
                    label: 'Date',
                    value: '${appointment.slotStart.day}/${appointment.slotStart.month}/${appointment.slotStart.year}',
                  ),
                  _DetailRow(
                    icon: Icons.access_time,
                    label: 'Time',
                    value: '${appointment.slotStart.hour.toString().padLeft(2, '0')}:${appointment.slotStart.minute.toString().padLeft(2, '0')} - ${appointment.slotEnd.hour.toString().padLeft(2, '0')}:${appointment.slotEnd.minute.toString().padLeft(2, '0')}',
                  ),
                  _DetailRow(
                    icon: Icons.local_hospital,
                    label: 'Facility',
                    value: appointment.facilityName,
                  ),
                  _DetailRow(
                    icon: Icons.person,
                    label: 'Doctor',
                    value: appointment.doctorName,
                  ),
                  if (appointment.reasonForVisit != null && appointment.reasonForVisit!.isNotEmpty)
                    _DetailRow(
                      icon: Icons.medical_services,
                      label: 'Reason for Visit',
                      value: appointment.reasonForVisit!,
                    ),
                ],
              ),
              const SizedBox(height: 24),

              // Status history
              if (appointment.decidedAt != null || appointment.completedAt != null) ...[
                _buildSectionTitle('Status History'),
                const SizedBox(height: 12),
                _DetailCard(
                  children: [
                    if (appointment.decidedAt != null)
                      _DetailRow(
                        icon: Icons.check_circle,
                        label: 'Decision Date',
                        value: '${appointment.decidedAt!.day}/${appointment.decidedAt!.month}/${appointment.decidedAt!.year} ${appointment.decidedAt!.hour.toString().padLeft(2, '0')}:${appointment.decidedAt!.minute.toString().padLeft(2, '0')}',
                      ),
                    if (appointment.completedAt != null)
                      _DetailRow(
                        icon: Icons.done_all,
                        label: 'Completed Date',
                        value: '${appointment.completedAt!.day}/${appointment.completedAt!.month}/${appointment.completedAt!.year} ${appointment.completedAt!.hour.toString().padLeft(2, '0')}:${appointment.completedAt!.minute.toString().padLeft(2, '0')}',
                      ),
                    if (appointment.rejectionReason != null && appointment.rejectionReason!.isNotEmpty)
                      _DetailRow(
                        icon: Icons.cancel,
                        label: 'Rejection Reason',
                        value: appointment.rejectionReason!,
                      ),
                    if (appointment.cancellationReason != null && appointment.cancellationReason!.isNotEmpty)
                      _DetailRow(
                        icon: Icons.cancel,
                        label: 'Cancellation Reason',
                        value: appointment.cancellationReason!,
                      ),
                  ],
                ),
                const SizedBox(height: 24),
              ],

              // Actions
              if (appointment.canCancel || appointment.canReschedule || 
                  appointment.canConfirm || appointment.canReject || 
                  appointment.canComplete || appointment.canNoShow) ...[
                _buildSectionTitle('Actions'),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    if (appointment.canConfirm)
                      ElevatedButton.icon(
                        onPressed: () async {
                          await appointmentsController.confirmAppointment(appointment.id);
                        },
                        icon: const Icon(Icons.check),
                        label: Text(l10n.confirm),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1976D2),
                        ),
                      ),
                    if (appointment.canReject)
                      OutlinedButton.icon(
                        onPressed: () => _showRejectDialog(context, appointment.id),
                        icon: const Icon(Icons.close),
                        label: Text(l10n.reject),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                        ),
                      ),
                    if (appointment.canComplete)
                      ElevatedButton.icon(
                        onPressed: () async {
                          await appointmentsController.completeAppointment(appointment.id);
                        },
                        icon: const Icon(Icons.done_all),
                        label: Text(l10n.complete),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF388E3C),
                        ),
                      ),
                    if (appointment.canNoShow)
                      OutlinedButton.icon(
                        onPressed: () async {
                          await appointmentsController.markNoShow(appointment.id);
                        },
                        icon: const Icon(Icons.person_off),
                        label: Text(l10n.noShow),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                        ),
                      ),
                    if (appointment.canCancel)
                      OutlinedButton.icon(
                        onPressed: () => _showCancelDialog(context, appointment.id),
                        icon: const Icon(Icons.cancel),
                        label: Text(l10n.cancel),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                        ),
                      ),
                    if (appointment.canReschedule)
                      ElevatedButton.icon(
                        onPressed: () {
                          // Navigate to reschedule
                        },
                        icon: const Icon(Icons.schedule),
                        label: Text(l10n.reschedule),
                      ),
                  ],
                ),
              ],

              // Patient feedback: review completed visits, report problems anytime.
              if (appointment.status == 'completed') ...[
                const SizedBox(height: 24),
                _buildSectionTitle('Feedback'),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () => _showReviewDialog(context, appointment.id),
                  icon: const Icon(Icons.star_outline),
                  label: Text(l10n.rateThisAppointment),
                ),
              ],
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _showComplaintDialog(context, appointment.id),
                icon: const Icon(Icons.report_outlined),
                label: Text(l10n.reportAProblem),
              ),
            ],
          ),
        );
      }),
    );
  }

  void _showReviewDialog(BuildContext context, String appointmentId) {
    final l10n = AppLocalizations.of(context)!;
    var rating = 5;
    final comment = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(l10n.rateThisAppointment),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  return IconButton(
                    icon: Icon(
                      i < rating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 36,
                    ),
                    onPressed: () => setState(() => rating = i + 1),
                  );
                }),
              ),
              TextField(
                controller: comment,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Comment (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () async {
                Get.back();
                final res = await ReviewsRepository().createReview(
                  appointmentId: appointmentId,
                  rating: rating,
                  comment: comment.text.trim().isEmpty ? null : comment.text.trim(),
                );
                Get.snackbar(
                  res.success ? 'Thank you' : 'Error',
                  res.success
                      ? 'Review submitted'
                      : (res.message ?? 'Could not submit review'),
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              child: Text(l10n.submit),
            ),
          ],
        ),
      ),
    );
  }

  void _showComplaintDialog(BuildContext context, String appointmentId) {
    final l10n = AppLocalizations.of(context)!;
    final subject = TextEditingController();
    final description = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.reportAProblem),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: subject,
              decoration: const InputDecoration(
                labelText: 'Subject',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: description,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              if (subject.text.trim().isEmpty || description.text.trim().isEmpty) {
                Get.snackbar('Error', 'Subject and description are required',
                    snackPosition: SnackPosition.BOTTOM);
                return;
              }
              Get.back();
              final res = await ComplaintsRepository().createComplaint(
                subject: subject.text.trim(),
                body: description.text.trim(),
                targetType: 'appointment',
                targetId: appointmentId,
              );
              Get.snackbar(
                res.success ? 'Submitted' : 'Error',
                res.success
                    ? 'Complaint submitted'
                    : (res.message ?? 'Could not submit complaint'),
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: Text(l10n.submit),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: Color(0xFF1C1B1F),
      ),
    );
  }

  void _showRejectDialog(BuildContext context, String appointmentId) {
    final l10n = AppLocalizations.of(context)!;
    final reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.rejectAppointment),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.rejectionReasonHint),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              decoration: InputDecoration(
                labelText: l10n.reason,
                hintText: l10n.rejectionReasonHint,
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
              onPressed: () async {
                if (reasonController.text.length >= 5) {
                  Get.back();
                  await Get.find<AppointmentsController>().rejectAppointment(appointmentId, reasonController.text);
                }
              },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.reject),
          ),
        ],
      ),
    );
  }

  void _showCancelDialog(BuildContext context, String appointmentId) {
    final l10n = AppLocalizations.of(context)!;
    final reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.cancelAppointment),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.cancelConfirmMessage),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              decoration: InputDecoration(
                labelText: l10n.reason,
                hintText: l10n.cancellationReasonHint,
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
                await Get.find<AppointmentsController>().cancelAppointment(appointmentId, reason: reasonController.text.trim().isNotEmpty ? reasonController.text : null);
              },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.cancelAppointment),
          ),
        ],
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final List<Widget> children;

  const _DetailCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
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
        children: children.map((child) => Padding(
          padding: const EdgeInsets.all(16),
          child: child,
        )).toList(),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF006D77)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF757575),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1C1B1F),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}