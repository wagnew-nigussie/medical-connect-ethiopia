import 'package:get/get.dart';

import '../modules/auth/views/splash_view.dart';
import '../modules/auth/views/login_view.dart';
import '../modules/auth/views/register_view.dart';
import '../modules/auth/views/forgot_password_view.dart';
import '../modules/auth/views/reset_password_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/directory/views/directory_view.dart';
import '../modules/directory/views/facility_detail_view.dart';
import '../modules/directory/views/doctor_detail_view.dart';
import '../modules/appointments/views/appointments_view.dart';
import '../modules/appointments/views/book_appointment_view.dart';
import '../modules/appointments/views/appointment_detail_view.dart';
import '../modules/notifications/views/notifications_view.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/profile/views/edit_profile_view.dart';
import '../modules/profile/views/change_password_view.dart';
import '../modules/doctor_dashboard/views/doctor_dashboard_view.dart';
import '../modules/facility_admin/views/facility_admin_view.dart';
import '../modules/sysadmin/views/sysadmin_view.dart';
import '../modules/complaints/views/complaints_view.dart';
import '../modules/auth/bindings/auth_binding.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/directory/bindings/directory_binding.dart';
import '../modules/appointments/bindings/appointments_binding.dart';
import '../modules/notifications/bindings/notifications_binding.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/doctor_dashboard/bindings/doctor_dashboard_binding.dart';
import '../modules/facility_admin/bindings/facility_admin_binding.dart';
import '../modules/sysadmin/bindings/sysadmin_binding.dart';
import '../modules/complaints/bindings/complaints_binding.dart';

class Routes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String home = '/home';
  static const String directory = '/directory';
  static const String facilityDetail = '/facility-detail';
  static const String doctorDetail = '/doctor-detail';
  static const String appointments = '/appointments';
  static const String bookAppointment = '/book-appointment';
  static const String appointmentDetail = '/appointment-detail';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String changePassword = '/change-password';
  static const String doctorDashboard = '/doctor-dashboard';
  static const String facilityAdminDashboard = '/facility-admin-dashboard';
  static const String sysadminDashboard = '/sysadmin-dashboard';
  static const String myComplaints = '/my-complaints';

  static final List<GetPage> pages = [
    GetPage(
      name: splash,
      page: () => const SplashView(),
      binding: AuthBinding(),
    ),
    GetPage(name: login, page: () => const LoginView(), binding: AuthBinding()),
    GetPage(
      name: register,
      page: () => const RegisterView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: forgotPassword,
      page: () => const ForgotPasswordView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: resetPassword,
      page: () => const ResetPasswordView(),
      binding: AuthBinding(),
    ),
    GetPage(name: home, page: () => const HomeView(), binding: HomeBinding()),
    GetPage(
      name: directory,
      page: () => const DirectoryView(),
      binding: DirectoryBinding(),
    ),
    GetPage(
      name: facilityDetail,
      page: () => FacilityDetailView(facilityId: Get.parameters['id']!),
      binding: DirectoryBinding(),
    ),
    GetPage(
      name: doctorDetail,
      page: () => DoctorDetailView(doctorId: Get.parameters['id']!),
      binding: DirectoryBinding(),
    ),
    GetPage(
      name: appointments,
      page: () => const AppointmentsView(),
      binding: AppointmentsBinding(),
    ),
    GetPage(
      name: bookAppointment,
      page: () => BookAppointmentView(
        doctorId: Get.parameters['doctorId']!,
        facilityId: Get.parameters['facilityId']!,
        date: Get.parameters['date']!,
        slotStart: Get.parameters['slotStart']!,
      ),
      binding: AppointmentsBinding(),
    ),
    GetPage(
      name: appointmentDetail,
      page: () => AppointmentDetailView(appointmentId: Get.parameters['id']!),
      binding: AppointmentsBinding(),
    ),
    GetPage(
      name: notifications,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: editProfile,
      page: () => const EditProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: changePassword,
      page: () => const ChangePasswordView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: doctorDashboard,
      page: () => const DoctorDashboardView(),
      binding: DoctorDashboardBinding(),
    ),
    GetPage(
      name: facilityAdminDashboard,
      page: () => const FacilityAdminView(),
      binding: FacilityAdminBinding(),
    ),
    GetPage(
      name: sysadminDashboard,
      page: () => const SysadminView(),
      binding: SysadminBinding(),
    ),
    GetPage(
      name: myComplaints,
      page: () => const ComplaintsView(),
      binding: ComplaintsBinding(),
    ),
  ];
}
