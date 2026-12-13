import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/appointment.dart';

/// Appointment row with the doctor/facility-admin decision actions.
/// Buttons are shown only for the statuses the backend allows
/// (pending -> confirm/reject, approved -> complete/no-show).
class AppointmentActionCard extends StatelessWidget {
  final Appointment appointment;
  final Future<bool> Function(String id)? onConfirm;
  final Future<bool> Function(String id, String reason)? onReject;
  final Future<bool> Function(String id)? onComplete;
  final Future<bool> Function(String id)? onNoShow;

  const AppointmentActionCard({
    super.key,
    required this.appointment,
    this.onConfirm,
    this.onReject,
    this.onComplete,
    this.onNoShow,
  });

  Future<String?> _askReason(BuildContext context) async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rejection reason'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Reason (required)'),
          maxLines: 3,
        ),
        actions: [
          TextButton(onPressed: () => Get.back(result: null), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Get.back(result: controller.text.trim()),
            child: const Text('Reject'),
          ),
        ],
      ),
    );
    controller.dispose();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final a = appointment;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    a.patientName.isNotEmpty ? a.patientName : 'Patient',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                Chip(
                  label: Text(a.statusDisplay),
                  backgroundColor: a.statusColor.withValues(alpha: 0.15),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${a.slotStart.toLocal().toString().split('.').first} - '
              '${a.slotEnd.toLocal().toString().split('.').first}',
            ),
            Text(a.facilityName),
            if (a.reasonForVisit != null && a.reasonForVisit!.isNotEmpty)
              Text('Reason: ${a.reasonForVisit}'),
            if (a.status == 'rejected' && a.rejectionReason != null)
              Text('Rejection: ${a.rejectionReason}'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                if (a.canConfirm && onConfirm != null)
                  ElevatedButton(
                    onPressed: () async {
                      final ok = await onConfirm!(a.id);
                      Get.snackbar(
                        ok ? 'Confirmed' : 'Error',
                        ok ? 'Appointment confirmed' : 'Could not confirm appointment',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                    child: const Text('Confirm'),
                  ),
                if (a.canReject && onReject != null)
                  OutlinedButton(
                    onPressed: () async {
                      final reason = await _askReason(context);
                      if (reason == null || reason.isEmpty) return;
                      final ok = await onReject!(a.id, reason);
                      Get.snackbar(
                        ok ? 'Rejected' : 'Error',
                        ok ? 'Appointment rejected' : 'Could not reject appointment',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                    child: const Text('Reject'),
                  ),
                if (a.canComplete && onComplete != null)
                  ElevatedButton(
                    onPressed: () async {
                      final ok = await onComplete!(a.id);
                      Get.snackbar(
                        ok ? 'Completed' : 'Error',
                        ok ? 'Appointment marked completed' : 'Could not complete appointment',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                    child: const Text('Complete'),
                  ),
                if (a.canNoShow && onNoShow != null)
                  OutlinedButton(
                    onPressed: () async {
                      final ok = await onNoShow!(a.id);
                      Get.snackbar(
                        ok ? 'No-show' : 'Error',
                        ok ? 'Marked as no-show' : 'Could not mark no-show',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                    child: const Text('No-show'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
