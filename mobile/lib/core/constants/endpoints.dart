import 'app_constants.dart';

class Endpoints {
  static String get baseUrl => AppConstants.baseUrl;
  
  static String get register => '$baseUrl${AppConstants.authEndpoint}${AppConstants.registerPath}';
  static String get login => '$baseUrl${AppConstants.authEndpoint}${AppConstants.loginPath}';
  static String get logout => '$baseUrl${AppConstants.authEndpoint}${AppConstants.logoutPath}';
  static String get refresh => '$baseUrl${AppConstants.authEndpoint}${AppConstants.refreshPath}';
  static String get me => '$baseUrl${AppConstants.authEndpoint}${AppConstants.mePath}';
  static String get profile => '$baseUrl${AppConstants.authEndpoint}/profile';
  static String get forgotPassword => '$baseUrl${AppConstants.authEndpoint}${AppConstants.forgotPasswordPath}';
  static String get resetPassword => '$baseUrl${AppConstants.authEndpoint}${AppConstants.resetPasswordPath}';
  static String get changePassword => '$baseUrl${AppConstants.authEndpoint}${AppConstants.changePasswordPath}';
  
  static String get facilities => '$baseUrl${AppConstants.facilitiesEndpoint}';
  static String facilityDetail(String id) => '$baseUrl${AppConstants.facilitiesEndpoint}/$id';
  static String facilityDoctors(String facilityId) => '$baseUrl${AppConstants.facilitiesEndpoint}/$facilityId/doctors';
  static String facilityDepartments(String facilityId) => '$baseUrl${AppConstants.facilitiesEndpoint}/$facilityId/departments';
  
  static String get doctors => '$baseUrl${AppConstants.doctorsEndpoint}';
  static String doctorDetail(String id) => '$baseUrl${AppConstants.doctorsEndpoint}/$id';
  static String doctorAvailability(String doctorId) => '$baseUrl${AppConstants.doctorsEndpoint}/$doctorId/availability';
  static String doctorTimeOff(String doctorId) => '$baseUrl${AppConstants.doctorsEndpoint}/$doctorId/time-off';
  
  static String get appointments => '$baseUrl${AppConstants.appointmentsEndpoint}';
  static String appointmentDetail(String id) => '$baseUrl${AppConstants.appointmentsEndpoint}/$id';
  static String get appointmentSlots => '$baseUrl${AppConstants.appointmentsEndpoint}${AppConstants.slotsPath}';
  static String appointmentConfirm(String id) => '$baseUrl${AppConstants.appointmentsEndpoint}/$id${AppConstants.confirmPath}';
  static String appointmentReject(String id) => '$baseUrl${AppConstants.appointmentsEndpoint}/$id${AppConstants.rejectPath}';
  static String appointmentComplete(String id) => '$baseUrl${AppConstants.appointmentsEndpoint}/$id${AppConstants.completePath}';
  static String appointmentNoShow(String id) => '$baseUrl${AppConstants.appointmentsEndpoint}/$id${AppConstants.noShowPath}';
  static String appointmentCancel(String id) => '$baseUrl${AppConstants.appointmentsEndpoint}/$id${AppConstants.cancelPath}';
  static String appointmentReschedule(String id) => '$baseUrl${AppConstants.appointmentsEndpoint}/$id${AppConstants.reschedulePath}';
  
  static String get reviews => '$baseUrl${AppConstants.reviewsEndpoint}';
  static String reviewDetail(String id) => '$baseUrl${AppConstants.reviewsEndpoint}/$id';
  
  static String get complaints => '$baseUrl${AppConstants.complaintsEndpoint}';
  static String complaintDetail(String id) => '$baseUrl${AppConstants.complaintsEndpoint}/$id';
  
  static String get notifications => '$baseUrl${AppConstants.notificationsEndpoint}';
  static String notificationRead(String id) => '$baseUrl${AppConstants.notificationsEndpoint}/$id/read';
  static String get notificationsMarkAllRead => '$baseUrl${AppConstants.notificationsEndpoint}/read-all';
  
  static String get adminFacilities => '$baseUrl${AppConstants.adminEndpoint}/facilities';
  static String get adminDoctors => '$baseUrl${AppConstants.adminEndpoint}/doctors';
  static String get adminUsers => '$baseUrl${AppConstants.adminEndpoint}/users';
  static String get adminReference => '$baseUrl${AppConstants.adminEndpoint}/reference';
  static String get adminAuditLogs => '$baseUrl${AppConstants.adminEndpoint}/audit-logs';
  
  static String get facilityAdminProfile => '$baseUrl${AppConstants.facilityAdminEndpoint}/facility';
  static String get facilityAdminDepartments => '$baseUrl${AppConstants.facilityAdminEndpoint}/departments';
  static String get facilityAdminDoctors => '$baseUrl${AppConstants.facilityAdminEndpoint}/doctors';
  static String get facilityAdminHours => '$baseUrl${AppConstants.facilityAdminEndpoint}/hours';
  static String get facilityAdminClosures => '$baseUrl${AppConstants.facilityAdminEndpoint}/closures';
  static String get facilityAdminOverview => '$baseUrl${AppConstants.facilityAdminEndpoint}/overview';
  static String get facilityAdminAppointments => '$baseUrl${AppConstants.facilityAdminEndpoint}/appointments';
  
  static String get doctorProfile => '$baseUrl${AppConstants.doctorEndpoint}/profile';
  static String get doctorOverview => '$baseUrl${AppConstants.doctorEndpoint}/overview';
  static String get doctorAvailabilityMgmt => '$baseUrl${AppConstants.doctorEndpoint}/availability';
  static String get doctorTimeOffMgmt => '$baseUrl${AppConstants.doctorEndpoint}/time-off';
  static String get doctorAppointments => '$baseUrl${AppConstants.doctorEndpoint}/appointments';
  
  static String get health => '$baseUrl/health';
}