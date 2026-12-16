import 'package:flutter/material.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'package:get/get.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../controllers/profile_controller.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final profileController = Get.find<ProfileController>();
    
    final firstNameController = TextEditingController();
    final lastNameController = TextEditingController();
    final emailController = TextEditingController();
    final dateOfBirthController = TextEditingController();
    final genderController = TextEditingController();
    
    final formKey = GlobalKey<FormState>();

    // Load current user data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = profileController.userProfile.value;
      if (user != null) {
        // Parse phone to get first/last name if available
        // For now, we'll leave fields empty for user to fill
      }
    });

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(l10n.editProfile),
      ),
      body: Obx(() {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Personal Information',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1C1B1F),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Update your personal details',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF757575),
                  ),
                ),
                const SizedBox(height: 32),
                
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        controller: firstNameController,
                        label: 'First Name',
                        hint: 'First name',
                        prefixIcon: Icons.person_outline,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: AppTextField(
                        controller: lastNameController,
                        label: 'Last Name',
                        hint: 'Last name',
                        prefixIcon: Icons.person_outline,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: emailController,
                  label: 'Email',
                  hint: 'your@email.com',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value != null && value.isNotEmpty && !value.contains('@')) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: dateOfBirthController,
                  label: 'Date of Birth',
                  hint: 'YYYY-MM-DD',
                  prefixIcon: Icons.cake_outlined,
                  readOnly: true,
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now().subtract(const Duration(days: 365 * 25)),
                      firstDate: DateTime(1920),
                      lastDate: DateTime.now(),
                    );
                    if (date != null) {
                      dateOfBirthController.text = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
                    }
                  },
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: genderController,
                  label: 'Gender',
                  hint: 'Select gender',
                  prefixIcon: Icons.wc_outlined,
                  readOnly: true,
                  onTap: () => _showGenderPicker(context, genderController),
                ),
                const SizedBox(height: 32),
                Obx(() => PrimaryButton(
                  text: 'Save Changes',
                  isLoading: profileController.isLoading.value,
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      final success = await profileController.updateProfile(
                        firstName: firstNameController.text.trim().isNotEmpty ? firstNameController.text.trim() : null,
                        lastName: lastNameController.text.trim().isNotEmpty ? lastNameController.text.trim() : null,
                        email: emailController.text.trim().isNotEmpty ? emailController.text.trim() : null,
                        dateOfBirth: dateOfBirthController.text.trim().isNotEmpty ? dateOfBirthController.text.trim() : null,
                        gender: genderController.text.trim().isNotEmpty ? genderController.text.trim() : null,
                      );
                      if (success) {
                        Get.back();
                        Get.snackbar(
                          'Success',
                          'Profile updated successfully',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                        );
                      } else {
                        Get.snackbar(
                          'Error',
                          profileController.errorMessage.value,
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                      }
                    }
                  },
                )),
              ],
            ),
          ),
        );
      }),
    );
  }

  void _showGenderPicker(BuildContext context, TextEditingController controller) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Gender',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            ...['Male', 'Female', 'Other', 'Prefer not to say'].map((gender) => ListTile(
              title: Text(gender),
              onTap: () {
                controller.text = gender;
                Get.back();
              },
            )),
          ],
        ),
      ),
    );
  }
}