import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../controllers/complaints_controller.dart';

class ComplaintsView extends StatelessWidget {
  const ComplaintsView({super.key});

  Future<void> _fileComplaint(BuildContext context, ComplaintsController c) async {
    final subject = TextEditingController();
    final description = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New complaint'),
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
              final ok = await c.fileComplaint(
                subject.text.trim(),
                description.text.trim(),
              );
              Get.snackbar(
                ok ? 'Submitted' : 'Error',
                ok ? 'Complaint submitted' : c.errorMessage.value,
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ComplaintsController>();

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.myComplaints)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _fileComplaint(context, controller),
        icon: const Icon(Icons.add),
        label: const Text('New complaint'),
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.complaints.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.complaints.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.loadComplaints,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                SizedBox(height: 80),
                Center(child: Text('No complaints filed yet.')),
              ],
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: controller.loadComplaints,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.complaints.length,
            itemBuilder: (context, index) {
              final complaint = controller.complaints[index];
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
                              complaint.subject,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Chip(label: Text(complaint.statusDisplay)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(complaint.body),
                      if (complaint.resolutionNote != null) ...[
                        const SizedBox(height: 8),
                        Text('Resolution: ${complaint.resolutionNote}'),
                      ],
                      const SizedBox(height: 4),
                      Text(
                        '${complaint.createdAt.toLocal()}',
                        style: const TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
