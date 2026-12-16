import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/appointment_action_card.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/facility_admin_controller.dart';

const _weekdayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

String _fmtTime(TimeOfDay t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

TimeOfDay _parseTime(String value) {
  final parts = value.split(':');
  return TimeOfDay(
    hour: int.tryParse(parts.elementAtOrNull(0) ?? '9') ?? 9,
    minute: int.tryParse(parts.elementAtOrNull(1) ?? '0') ?? 0,
  );
}

class FacilityAdminView extends StatelessWidget {
  const FacilityAdminView({super.key});

  Widget _field(TextEditingController c, String label, {int maxLines = 1, bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        maxLines: maxLines,
        obscureText: obscure,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      ),
    );
  }

  Future<void> _editFacility(BuildContext context, FacilityAdminController c) async {
    final f = c.facility;
    final name = TextEditingController(text: '${f['name'] ?? ''}');
    final address = TextEditingController(text: '${f['address'] ?? ''}');
    final phone = TextEditingController(text: '${f['phone'] ?? ''}');
    final description = TextEditingController(text: '${f['description'] ?? ''}');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(_l10n(context).editFacility),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _field(name, 'Name'),
              _field(address, 'Address'),
              _field(phone, 'Phone'),
              _field(description, 'Description', maxLines: 3),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text(_l10n(context).cancel)),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              final ok = await c.updateFacility({
                'name': name.text.trim(),
                'address': address.text.trim(),
                'phone': phone.text.trim(),
                'description': description.text.trim(),
              });
              Get.snackbar(ok ? 'Saved' : 'Error',
                  ok ? 'Facility updated' : c.errorMessage.value,
                  snackPosition: SnackPosition.BOTTOM);
            },
            child: Text(_l10n(context).save),
          ),
        ],
      ),
    );
  }

  Future<void> _addDepartment(BuildContext context, FacilityAdminController c) async {
    final name = TextEditingController();
    final description = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(_l10n(context).addDepartment),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [_field(name, 'Name'), _field(description, 'Description')],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text(_l10n(context).cancel)),
          ElevatedButton(
            onPressed: () async {
              if (name.text.trim().isEmpty) return;
              Get.back();
              final ok = await c.createDepartment(name.text.trim(), description.text.trim());
              Get.snackbar(ok ? 'Saved' : 'Error',
                  ok ? 'Department added' : c.errorMessage.value,
                  snackPosition: SnackPosition.BOTTOM);
            },
            child: Text(_l10n(context).add),
          ),
        ],
      ),
    );
  }

  Future<void> _addDoctor(BuildContext context, FacilityAdminController c) async {
    final first = TextEditingController();
    final last = TextEditingController();
    final phone = TextEditingController();
    final email = TextEditingController();
    final password = TextEditingController();
    final license = TextEditingController();
    String? specialtyId = c.specialties.isEmpty ? null : '${c.specialties.first['id']}';

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(_l10n(context).addDoctor),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _field(first, 'First name'),
                _field(last, 'Last name'),
                _field(phone, 'Phone'),
                _field(email, 'Email'),
                _field(password, 'Password (blank = invite flow)', obscure: true),
                _field(license, 'License number'),
                if (c.specialties.isNotEmpty)
                  DropdownButtonFormField<String>(
                    initialValue: specialtyId,
                    decoration: const InputDecoration(labelText: 'Specialty'),
                    items: c.specialties
                        .map((s) => DropdownMenuItem(
                              value: '${s['id']}',
                              child: Text('${s['name'] ?? 'Specialty'}'),
                            ))
                        .toList(),
                    onChanged: (v) => setState(() => specialtyId = v),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: Text(_l10n(context).cancel)),
            ElevatedButton(
              onPressed: () async {
                if (first.text.trim().isEmpty || last.text.trim().isEmpty) return;
                Get.back();
                final ok = await c.addDoctor({
                  'firstName': first.text.trim(),
                  'lastName': last.text.trim(),
                  'phone': phone.text.trim(),
                  'email': email.text.trim(),
                  'password': password.text.trim(),
                  'specialtyId': specialtyId,
                  'licenseNo': license.text.trim(),
                });
                Get.snackbar(ok ? 'Saved' : 'Error',
                    ok ? 'Doctor added' : c.errorMessage.value,
                    snackPosition: SnackPosition.BOTTOM);
              },
              child: Text(_l10n(context).add),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _editHours(
    BuildContext context,
    FacilityAdminController c,
    int weekday,
  ) async {
    final existing = c.hours.where((h) => (h['weekday'] as num).toInt() == weekday);
    var open = const TimeOfDay(hour: 9, minute: 0);
    var close = const TimeOfDay(hour: 17, minute: 0);
    var isClosed = false;
    if (existing.isNotEmpty) {
      final h = existing.first;
      open = _parseTime('${h['open_time'] ?? '09:00'}');
      close = _parseTime('${h['close_time'] ?? '17:00'}');
      isClosed = h['is_closed'] as bool? ?? false;
    }

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text('Hours — ${_weekdayNames[weekday]}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: Text(_l10n(context).closed),
                value: isClosed,
                onChanged: (v) => setState(() => isClosed = v),
              ),
              ListTile(
                title: Text('Opens: ${_fmtTime(open)}'),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final t = await showTimePicker(context: ctx, initialTime: open);
                  if (t != null) setState(() => open = t);
                },
              ),
              ListTile(
                title: Text('Closes: ${_fmtTime(close)}'),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final t = await showTimePicker(context: ctx, initialTime: close);
                  if (t != null) setState(() => close = t);
                },
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: Text(_l10n(context).cancel)),
            ElevatedButton(
              onPressed: () async {
                Get.back();
                final ok = await c.setWeekdayHours(
                  weekday,
                  openTime: _fmtTime(open),
                  closeTime: _fmtTime(close),
                  isClosed: isClosed,
                );
                Get.snackbar(ok ? 'Saved' : 'Error',
                    ok ? 'Hours updated' : c.errorMessage.value,
                    snackPosition: SnackPosition.BOTTOM);
              },
              child: Text(_l10n(context).save),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addClosure(BuildContext context, FacilityAdminController c) async {
    final reason = TextEditingController();
    DateTime? start;
    DateTime? end;

    Future<DateTime?> pick() async {
      final date = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 365)),
      );
      if (date == null) return null;
      final time = await showTimePicker(
        context: context,
        initialTime: const TimeOfDay(hour: 0, minute: 0),
      );
      if (time == null) return null;
      return DateTime(date.year, date.month, date.day, time.hour, time.minute);
    }

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(_l10n(context).addClosure),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(start == null ? 'Starts' : 'Starts: $start'),
                trailing: const Icon(Icons.calendar_month),
                onTap: () async {
                  final d = await pick();
                  if (d != null) setState(() => start = d);
                },
              ),
              ListTile(
                title: Text(end == null ? 'Ends' : 'Ends: $end'),
                trailing: const Icon(Icons.calendar_month),
                onTap: () async {
                  final d = await pick();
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
                final ok = await c.addClosure(
                  startAt: start!,
                  endAt: end!,
                  reason: reason.text.trim(),
                );
                Get.snackbar(ok ? 'Saved' : 'Error',
                    ok ? 'Closure added' : c.errorMessage.value,
                    snackPosition: SnackPosition.BOTTOM);
              },
              child: Text(_l10n(context).add),
            ),
          ],
        ),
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
    final controller = Get.find<FacilityAdminController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.facilityAdmin),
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
        final facilityName = controller.facility['name'] as String? ?? 'My facility';
        return RefreshIndicator(
          onRefresh: controller.loadDashboard,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.local_hospital),
                  title: Text(
                    facilityName,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${controller.facility['status'] ?? ''} · ${controller.facility['address'] ?? ''}',
                  ),
                  trailing: IconButton(
                    tooltip: 'Edit facility',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => _editFacility(context, controller),
                  ),
                ),
              ),
              if (controller.errorMessage.value.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    controller.errorMessage.value,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _StatCard('Pending', controller.overview['pendingAppointments'] ?? 0),
                  _StatCard('Approved', controller.overview['approvedAppointments'] ?? 0),
                  _StatCard('Doctors', controller.overview['doctors'] ?? 0),
                  _StatCard('Departments', controller.overview['departments'] ?? 0),
                ],
              ),
              const SizedBox(height: 24),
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
              _sectionTitle(context, 'Doctors',
                onAdd: () => _addDoctor(context, controller),
              ),
              if (controller.doctors.isEmpty) Text(_l10n(context).noDoctors),
              ...controller.doctors.map((d) {
                final name = '${d['first_name'] ?? ''} ${d['last_name'] ?? ''}'.trim();
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.medical_services_outlined),
                    title: Text(name.isNotEmpty ? name : 'Doctor'),
                    subtitle: Text(
                      '${d['specialty_name'] ?? ''} · ${d['verification_status'] ?? ''}',
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              _sectionTitle(context, 'Departments',
                onAdd: () => _addDepartment(context, controller),
              ),
              if (controller.departments.isEmpty)
                Text(_l10n(context).noDepartments),
              ...controller.departments.map((dept) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.local_hospital_outlined),
                    title: Text('${dept['name'] ?? 'Department'}'),
                    subtitle: dept['description'] != null
                        ? Text('${dept['description']}')
                        : null,
                    trailing: IconButton(
                      tooltip: 'Deactivate',
                      icon: const Icon(Icons.block_outlined, color: Colors.red),
                      onPressed: () =>
                          controller.deactivateDepartment('${dept['id']}'),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              _sectionTitle(context, 'Operating hours'),
              ...List.generate(7, (weekday) {
                final matches = controller.hours
                    .where((h) => (h['weekday'] as num).toInt() == weekday)
                    .toList();
                final h = matches.isEmpty ? null : matches.first;
                final closed = h?['is_closed'] as bool? ?? false;
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.schedule_outlined),
                    title: Text(_weekdayNames[weekday]),
                    subtitle: Text(
                      h == null
                          ? 'Not set'
                          : closed
                              ? 'Closed'
                              : '${h['open_time'] ?? ''} - ${h['close_time'] ?? ''}',
                    ),
                    trailing: IconButton(
                      tooltip: 'Edit hours',
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _editHours(context, controller, weekday),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              _sectionTitle(context, 'Closures',
                onAdd: () => _addClosure(context, controller),
              ),
              if (controller.closures.isEmpty) Text(_l10n(context).noClosures),
              ...controller.closures.map((cl) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.event_busy_outlined),
                    title: Text('${cl['start_at'] ?? ''} → ${cl['end_at'] ?? ''}'),
                    subtitle: cl['reason'] != null ? Text('${cl['reason']}') : null,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => controller.removeClosure('${cl['id']}'),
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
