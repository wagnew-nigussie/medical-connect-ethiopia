import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/appointment_action_card.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/doctor_dashboard_controller.dart';

const _weekdayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

String _fmtTime(TimeOfDay t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

Future<TimeOfDay?> _pickTime(BuildContext context, TimeOfDay initial) =>
    showTimePicker(context: context, initialTime: initial);

Future<DateTime?> _pickDateTime(BuildContext context) async {
  final date = await showDatePicker(
    context: context,
    initialDate: DateTime.now().add(const Duration(days: 1)),
    firstDate: DateTime.now(),
    lastDate: DateTime.now().add(const Duration(days: 365)),
  );
  if (date == null || !context.mounted) return null;
  final time = await showTimePicker(
    context: context,
    initialTime: const TimeOfDay(hour: 9, minute: 0),
  );
  if (time == null) return null;
  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}

class DoctorDashboardView extends StatelessWidget {
  const DoctorDashboardView({super.key});

  Future<void> _editProfile(BuildContext context, DoctorDashboardController c) async {
    final p = c.profile;
    final first = TextEditingController(text: '${p['first_name'] ?? ''}');
    final last = TextEditingController(text: '${p['last_name'] ?? ''}');
    final license = TextEditingController(text: '${p['license_no'] ?? ''}');
    final bio = TextEditingController(text: '${p['bio'] ?? ''}');
    final email = TextEditingController(text: '${p['email'] ?? ''}');
    final phone = TextEditingController(text: '${p['phone'] ?? ''}');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(_l10n(context).editDoctorProfile),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _field(first, 'First name'),
              _field(last, 'Last name'),
              _field(license, 'License number'),
              _field(bio, 'Bio', maxLines: 3),
              _field(email, 'Email'),
              _field(phone, 'Phone'),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text(_l10n(context).cancel)),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              final ok = await c.updateProfile({
                'firstName': first.text.trim(),
                'lastName': last.text.trim(),
                'licenseNo': license.text.trim(),
                'bio': bio.text.trim(),
                if (email.text.trim().isNotEmpty) 'email': email.text.trim(),
                if (phone.text.trim().isNotEmpty) 'phone': phone.text.trim(),
              });
              Get.snackbar(
                ok ? 'Saved' : 'Error',
                ok ? 'Profile updated' : c.errorMessage.value,
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: Text(_l10n(context).save),
          ),
        ],
      ),
    );
  }

  Future<void> _addAvailability(
    BuildContext context,
    DoctorDashboardController c,
  ) async {
    final facilities = c.facilities;
    if (facilities.isEmpty) {
      Get.snackbar('Error', 'No assigned facility to add availability for',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    String? facilityId = '${facilities.first['id']}';
    var weekday = 1;
    var start = const TimeOfDay(hour: 9, minute: 0);
    var end = const TimeOfDay(hour: 17, minute: 0);

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(_l10n(context).addAvailability),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: facilityId,
                decoration: const InputDecoration(labelText: 'Facility'),
                items: facilities
                    .map((f) => DropdownMenuItem(
                          value: '${f['id']}',
                          child: Text('${f['name'] ?? 'Facility'}'),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => facilityId = v),
              ),
              DropdownButtonFormField<int>(
                initialValue: weekday,
                decoration: const InputDecoration(labelText: 'Day'),
                items: List.generate(
                  7,
                  (i) => DropdownMenuItem(value: i, child: Text(_weekdayNames[i])),
                ),
                onChanged: (v) => setState(() => weekday = v ?? weekday),
              ),
              ListTile(
                title: Text('Start: ${_fmtTime(start)}'),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final t = await _pickTime(ctx, start);
                  if (t != null) setState(() => start = t);
                },
              ),
              ListTile(
                title: Text('End: ${_fmtTime(end)}'),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final t = await _pickTime(ctx, end);
                  if (t != null) setState(() => end = t);
                },
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: Text(_l10n(context).cancel)),
            ElevatedButton(
              onPressed: () async {
                Get.back();
                final ok = await c.addAvailability(
                  facilityId: facilityId!,
                  weekday: weekday,
                  startTime: _fmtTime(start),
                  endTime: _fmtTime(end),
                );
                Get.snackbar(
                  ok ? 'Saved' : 'Error',
                  ok ? 'Availability added' : c.errorMessage.value,
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              child: Text(_l10n(context).add),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addTimeOff(BuildContext context, DoctorDashboardController c) async {
    DateTime? start;
    DateTime? end;
    final reason = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(_l10n(context).addTimeOff),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(start == null ? 'Start' : 'Start: $start'),
                trailing: const Icon(Icons.calendar_month),
                onTap: () async {
                  final d = await _pickDateTime(ctx);
                  if (d != null) setState(() => start = d);
                },
              ),
              ListTile(
                title: Text(end == null ? 'End' : 'End: $end'),
                trailing: const Icon(Icons.calendar_month),
                onTap: () async {
                  final d = await _pickDateTime(ctx);
                  if (d != null) setState(() => end = d);
                },
              ),
              _field(reason, 'Reason (optional)'),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: Text(_l10n(context).cancel)),
            ElevatedButton(
              onPressed: () async {
                if (start == null || end == null || !end!.isAfter(start!)) {
                  Get.snackbar('Error', 'Pick a valid start and end',
                      snackPosition: SnackPosition.BOTTOM);
                  return;
                }
                Get.back();
                final ok = await c.addTimeOff(
                  startAt: start!,
                  endAt: end!,
                  reason: reason.text.trim(),
                );
                Get.snackbar(
                  ok ? 'Saved' : 'Error',
                  ok ? 'Time off added' : c.errorMessage.value,
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              child: Text(_l10n(context).add),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController controller, String label, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title, {VoidCallback? onAdd}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          if (onAdd != null)
            ElevatedButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add, size: 18),
              label: Text(_l10n(context).add),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DoctorDashboardController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.doctorDashboard),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () => Get.find<AuthController>().logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.appointments.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        final p = controller.profile;
        return RefreshIndicator(
          onRefresh: controller.loadDashboard,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (controller.errorMessage.value.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    controller.errorMessage.value,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(
                    'Dr. ${p['first_name'] ?? ''} ${p['last_name'] ?? ''}'.trim(),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${p['specialty_name'] ?? ''} · ${p['license_no'] ?? ''} · ${p['verification_status'] ?? ''}',
                  ),
                  trailing: IconButton(
                    tooltip: 'Edit profile',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => _editProfile(context, controller),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _StatCard('Pending requests', controller.overview['pendingRequests'] ?? 0),
                  _StatCard('Today', controller.overview['todayAppointments'] ?? 0),
                  _StatCard('Completed', controller.overview['completedAppointments'] ?? 0),
                ],
              ),
              const SizedBox(height: 24),
              _sectionTitle(context, 'My facilities'),
              if (controller.facilities.isEmpty)
                Text(_l10n(context).noFacilities),
              ...controller.facilities.map(
                (f) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.local_hospital_outlined),
                    title: Text('${f['name'] ?? 'Facility'}'),
                    subtitle: Text('${f['city_name'] ?? ''} ${f['address'] ?? ''}'),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _sectionTitle(context, 'Appointments'),
              if (controller.appointments.isEmpty)
                Text(_l10n(context).noAppointments),
              ...controller.appointments.map(
                (a) => AppointmentActionCard(
                  appointment: a,
                  onConfirm: controller.confirmAppointment,
                  onReject: controller.rejectAppointment,
                  onComplete: controller.completeAppointment,
                  onNoShow: controller.markNoShow,
                ),
              ),
              const SizedBox(height: 12),
              _sectionTitle(context, 'Weekly availability',
                onAdd: () => _addAvailability(context, controller),
              ),
              if (controller.availability.isEmpty)
                Text(_l10n(context).noAvailability),
              ...controller.availability.map((slot) {
                final weekday = (slot['weekday'] as num?)?.toInt() ?? 0;
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.schedule),
                    title: Text(_weekdayNames[weekday.clamp(0, 6)]),
                    subtitle: Text(
                      '${slot['start_time'] ?? ''} - ${slot['end_time'] ?? ''} · '
                      '${slot['slot_minutes'] ?? 30} min slots',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => controller.deleteAvailability('${slot['id']}'),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              _sectionTitle(context, 'Time off',
                onAdd: () => _addTimeOff(context, controller),
              ),
              if (controller.timeOff.isEmpty) Text(_l10n(context).noTimeOff),
              ...controller.timeOff.map((t) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.beach_access_outlined),
                    title: Text('${t['start_at'] ?? ''} → ${t['end_at'] ?? ''}'),
                    subtitle: t['reason'] != null ? Text('${t['reason']}') : null,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => controller.deleteTimeOff('${t['id']}'),
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      }),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final Object value;

  const _StatCard(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            Text(
              '$value',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
            ),
            Text(label, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}

/// Helper to resolve localized strings from a BuildContext.
AppLocalizations _l10n(BuildContext context) => AppLocalizations.of(context)!;
