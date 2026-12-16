import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/sysadmin_controller.dart';

class SysadminView extends StatelessWidget {
  const SysadminView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SysadminController>();

    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppLocalizations.of(context)!.adminDashboard),
          actions: [
            IconButton(
              tooltip: 'Logout',
              icon: const Icon(Icons.logout),
              onPressed: () => Get.find<AuthController>().logout(),
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Facilities'),
              Tab(text: 'Doctors'),
              Tab(text: 'Users'),
              Tab(text: 'Complaints'),
              Tab(text: 'Audit'),
              Tab(text: 'Reference'),
            ],
          ),
        ),
        body: Obx(() {
          if (controller.isLoading.value && controller.facilities.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return RefreshIndicator(
            onRefresh: controller.loadDashboard,
            child: TabBarView(
              children: [
                _pendingList(
                  emptyText: 'No facilities awaiting verification.',
                  items: controller.facilities,
                  titleOf: (f) => '${f['name'] ?? 'Facility'}',
                  subtitleOf: (f) =>
                      '${f['type'] ?? ''} · ${f['city_name'] ?? ''} · ${f['phone'] ?? ''}',
                  onVerify: (id) => controller.verifyFacility(id, 'verified'),
                  onReject: (id) => controller.verifyFacility(id, 'rejected'),
                ),
                _pendingList(
                  emptyText: 'No doctors awaiting verification.',
                  items: controller.doctors,
                  titleOf: (d) =>
                      'Dr. ${d['first_name'] ?? ''} ${d['last_name'] ?? ''}'.trim(),
                  subtitleOf: (d) =>
                      '${d['specialty_name'] ?? ''} · ${d['license_no'] ?? ''} · ${d['phone'] ?? ''}',
                  onVerify: (id) => controller.verifyDoctor(id, 'verified'),
                  onReject: (id) => controller.verifyDoctor(id, 'rejected'),
                ),
                _usersList(controller),
                _complaintsList(controller),
                _auditList(controller),
                _referenceForm(controller),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _pendingList({
    required String emptyText,
    required List<Map<String, dynamic>> items,
    required String Function(Map<String, dynamic>) titleOf,
    required String Function(Map<String, dynamic>) subtitleOf,
    required Future<bool> Function(String id) onVerify,
    required Future<bool> Function(String id) onReject,
  }) {
    if (items.isEmpty) {
      return ListView(children: [Padding(padding: const EdgeInsets.all(16), child: Text(emptyText))]);
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final id = '${item['id'] ?? ''}';
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleOf(item),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text(subtitleOf(item)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        final ok = await onVerify(id);
                        Get.snackbar(
                          ok ? 'Verified' : 'Error',
                          ok ? 'Verification approved' : 'Verification failed',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      child: Text(_l10n(context).verify),
                    ),
                    OutlinedButton(
                      onPressed: () async {
                        final ok = await onReject(id);
                        Get.snackbar(
                          ok ? 'Rejected' : 'Error',
                          ok ? 'Verification rejected' : 'Rejection failed',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      child: Text(_l10n(context).reject),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _usersList(SysadminController controller) {
    if (controller.users.isEmpty) {
      return const Padding(padding: EdgeInsets.all(16), child: Text('No users found.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.users.length,
      itemBuilder: (context, index) {
        final user = controller.users[index];
        final id = '${user['id'] ?? ''}';
        final status = '${user['status'] ?? ''}';
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text('${user['phone'] ?? ''}'),
            subtitle: Text('${user['role'] ?? ''} · $status · ${user['email'] ?? ''}'),
            trailing: status == 'suspended'
                ? TextButton(
                    onPressed: () async {
                      final ok = await controller.setUserStatus(id, 'active');
                      Get.snackbar(ok ? 'Activated' : 'Error',
                          ok ? 'User activated' : controller.errorMessage.value,
                          snackPosition: SnackPosition.BOTTOM);
                    },
                    child: Text(_l10n(context).activate),
                  )
                : TextButton(
                    onPressed: () async {
                      final ok = await controller.setUserStatus(id, 'suspended');
                      Get.snackbar(ok ? 'Suspended' : 'Error',
                          ok ? 'User suspended' : controller.errorMessage.value,
                          snackPosition: SnackPosition.BOTTOM);
                    },
                    child: Text(_l10n(context).suspend),
                  ),
          ),
        );
      },
    );
  }

  Widget _complaintsList(SysadminController controller) {
    if (controller.complaints.isEmpty) {
      return const Padding(padding: EdgeInsets.all(16), child: Text('No complaints.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.complaints.length,
      itemBuilder: (context, index) {
        final c = controller.complaints[index];
        final id = '${c['id'] ?? ''}';
        final status = '${c['status'] ?? ''}';
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${c['subject'] ?? 'Complaint'}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text('${c['body'] ?? ''}'),
                Text('Status: $status · ${c['created_at'] ?? ''}'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    if (status == 'open')
                      ElevatedButton(
                        onPressed: () => controller.setComplaintStatus(id, 'in_review'),
                        child: Text(_l10n(context).inReview),
                      ),
                    if (status == 'open' || status == 'in_review') ...[
                      ElevatedButton(
                        onPressed: () => controller.setComplaintStatus(id, 'resolved'),
                        child: Text(_l10n(context).resolve),
                      ),
                      OutlinedButton(
                        onPressed: () => controller.setComplaintStatus(id, 'dismissed'),
                        child: Text(_l10n(context).dismiss),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _auditList(SysadminController controller) {
    if (controller.auditLogs.isEmpty) {
      return const Padding(padding: EdgeInsets.all(16), child: Text('No audit entries.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.auditLogs.length,
      itemBuilder: (context, index) {
        final log = controller.auditLogs[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: const Icon(Icons.fact_check_outlined),
            title: Text('${log['action'] ?? ''}'),
            subtitle: Text(
              '${log['entity_type'] ?? ''} · ${log['actor_phone'] ?? ''} · ${log['created_at'] ?? ''}',
            ),
          ),
        );
      },
    );
  }

  Widget _referenceForm(SysadminController controller) {
    final nameController = TextEditingController();
    var type = 'region';
    String? regionId =
        controller.regions.isEmpty ? null : '${controller.regions.first['id']}';

    return StatefulBuilder(
      builder: (context, setState) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            initialValue: type,
            decoration: const InputDecoration(labelText: 'Type'),
            items: const [
              DropdownMenuItem(value: 'region', child: Text('Region')),
              DropdownMenuItem(value: 'city', child: Text('City')),
              DropdownMenuItem(value: 'specialty', child: Text('Specialty')),
            ],
            onChanged: (v) => setState(() => type = v ?? type),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
          ),
          if (type == 'city') ...[
            const SizedBox(height: 12),
            if (controller.regions.isEmpty)
              Text(_l10n(context).createRegionFirst)
            else
              DropdownButtonFormField<String>(
                initialValue: regionId,
                decoration: const InputDecoration(labelText: 'Region'),
                items: controller.regions
                    .map((r) => DropdownMenuItem(
                          value: '${r['id']}',
                          child: Text('${r['name'] ?? 'Region'}'),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => regionId = v),
              ),
          ],
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () async {
              if (nameController.text.trim().isEmpty) return;
              final ok = await controller.createReference(
                type: type,
                name: nameController.text.trim(),
                regionId: type == 'city' ? regionId : null,
              );
              Get.snackbar(
                ok ? 'Saved' : 'Error',
                ok ? 'Reference data created' : controller.errorMessage.value,
                snackPosition: SnackPosition.BOTTOM,
              );
              if (ok) nameController.clear();
            },
            child: Text(_l10n(context).create),
          ),
        ],
      ),
    );
  }
}

/// Helper to resolve localized strings from a BuildContext.
AppLocalizations _l10n(BuildContext context) => AppLocalizations.of(context)!;
