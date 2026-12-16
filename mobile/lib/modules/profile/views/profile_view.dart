import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/routes.dart';
import '../controllers/profile_controller.dart';
import '../../../../modules/auth/controllers/auth_controller.dart';
import '../../../core/localization/locale_controller.dart';
import '../../../l10n/generated/app_localizations.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final profileController = Get.find<ProfileController>();
    final authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(l10n.profile),
        actions: [
          IconButton(
            onPressed: () => Get.toNamed(Routes.editProfile),
            icon: const Icon(Icons.edit),
          ),
        ],
      ),
      body: Obx(() {
        if (profileController.isLoading.value && profileController.userProfile.value == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final user = profileController.userProfile.value ?? authController.currentUser.value;
        if (user == null) {
          return const Center(child: Text('Profile not loaded'));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Profile header
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: const Color(0xFF006D77).withOpacity(0.1),
                      child: Text(
                        user.role.isNotEmpty ? user.role[0].toUpperCase() : 'U',
                        style: const TextStyle(
                          color: Color(0xFF006D77),
                          fontWeight: FontWeight.w700,
                          fontSize: 36,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      user.isPatient
                          ? l10n.rolePatient
                          : user.isDoctor
                              ? l10n.roleDoctor
                              : user.isFacilityAdmin
                                  ? l10n.roleFacilityAdmin
                                  : l10n.roleSysadmin,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF006D77),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      user.phone,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1C1B1F),
                      ),
                    ),
                    if (user.email != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        user.email!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF757575),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: user.isActive
                            ? const Color(0xFF388E3C).withOpacity(0.1)
                            : const Color(0xFFD32F2F).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        user.isActive ? l10n.active : l10n.inactive,
                        style: TextStyle(
                          color: user.isActive ? const Color(0xFF388E3C) : const Color(0xFFD32F2F),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Account settings
              _buildSectionTitle(l10n.accountSettings),
              const SizedBox(height: 12),
              _SettingsCard(
                children: [
                  _SettingsItem(
                    icon: Icons.person_outline,
                    title: l10n.editProfile,
                    subtitle: l10n.updatePersonalInfo,
                    onTap: () => Get.toNamed(Routes.editProfile),
                  ),
                  _SettingsItem(
                    icon: Icons.lock_outline,
                    title: l10n.changePassword,
                    subtitle: l10n.updatePassword,
                    onTap: () => Get.toNamed(Routes.changePassword),
                  ),
                  _SettingsItem(
                    icon: Icons.notifications_outlined,
                    title: l10n.notifications,
                    subtitle: l10n.manageNotificationPreferences,
                    onTap: () => Get.toNamed(Routes.notifications),
                  ),
                  _SettingsItem(
                    icon: Icons.report_outlined,
                    title: l10n.myComplaints,
                    subtitle: l10n.viewAndFileComplaints,
                    onTap: () => Get.toNamed(Routes.myComplaints),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // App settings
              _buildSectionTitle(l10n.appSettings),
              const SizedBox(height: 12),
              _SettingsCard(
                children: [
                  _SettingsItem(
                    icon: Icons.language,
                    title: l10n.language,
                    subtitle: Get.find<LocaleController>().languageName,
                    trailing: Text(
                      Get.find<LocaleController>().languageName,
                      style: const TextStyle(color: Color(0xFF757575)),
                    ),
                    onTap: () => _showLanguagePicker(context),
                  ),
                  _SettingsItem(
                    icon: Icons.dark_mode_outlined,
                    title: l10n.theme,
                    subtitle: l10n.systemDefault,
                    trailing: Text(l10n.system, style: const TextStyle(color: Color(0xFF757575))),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Support
              _buildSectionTitle(l10n.support),
              const SizedBox(height: 12),
              _SettingsCard(
                children: [
                  _SettingsItem(
                    icon: Icons.help_outline,
                    title: l10n.helpSupport,
                    subtitle: l10n.faqsAndSupport,
                    onTap: () {},
                  ),
                  _SettingsItem(
                    icon: Icons.info_outline,
                    title: l10n.about,
                    subtitle: '${l10n.version} 1.0.0',
                    onTap: () {},
                  ),
                  _SettingsItem(
                    icon: Icons.privacy_tip_outlined,
                    title: l10n.privacyPolicy,
                    subtitle: l10n.readPrivacyPolicy,
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Logout
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showLogoutDialog(context, authController),
                  icon: const Icon(Icons.logout),
                  label: Text(l10n.logout),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        );
      }),
    );
  }

  void _showLanguagePicker(BuildContext context) {
    final localeController = Get.find<LocaleController>();
    final l10n = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.language),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(l10n.english),
              trailing: localeController.locale.value.languageCode == 'en'
                  ? const Icon(Icons.check)
                  : null,
              onTap: () async {
                Get.back();
                await localeController.setLocale('en');
              },
            ),
            ListTile(
              title: Text(l10n.amharic),
              trailing: localeController.locale.value.languageCode == 'am'
                  ? const Icon(Icons.check)
                  : null,
              onTap: () async {
                Get.back();
                await localeController.setLocale('am');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Color(0xFF1C1B1F),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthController authController) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              await authController.logout();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;

  const _SettingsCard({required this.children});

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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: child,
        )).toList(),
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF006D77).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: const Color(0xFF006D77), size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1C1B1F),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
            if (onTap != null)
              const Icon(
                Icons.arrow_forward_ios,
                color: Color(0xFF9E9E9E),
                size: 16,
              ),
          ],
        ),
      ),
    );
  }
}