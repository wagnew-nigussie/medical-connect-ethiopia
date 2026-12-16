import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../../app/routes.dart';
import '../controllers/auth_controller.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authController = Get.find<AuthController>();
    final identifierController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1C1B1F)),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                Text(
                  l10n.forgotPassword,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1C1B1F),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.enterResetCodeHint,
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF757575),
                  ),
                ),
                const SizedBox(height: 40),
                AppTextField(
                  controller: identifierController,
                  label: l10n.phoneOrEmail,
                  hint: '+251 9XX XXX XXX or your@email.com',
                  prefixIcon: Icons.contact_phone_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.enterPhoneOrEmail;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 32),
                Obx(() => PrimaryButton(
                  text: l10n.sendResetCode,
                  isLoading: authController.isLoading.value,
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      final success = await authController.forgotPassword(
                        identifierController.text.trim(),
                      );
                      if (success) {
                        Get.toNamed(Routes.resetPassword, arguments: {
                          'identifier': identifierController.text.trim(),
                        });
                        Get.snackbar(
                          l10n.success,
                          l10n.resetCodeSent,
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                        );
                      } else {
                        Get.snackbar(
                          l10n.error,
                          authController.errorMessage.value,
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
        ),
      ),
    );
  }
}
