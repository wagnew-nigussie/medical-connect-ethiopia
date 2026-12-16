import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('am'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical Connect Ethiopia'**
  String get appTitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get login;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get logout;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get register;

  /// No description provided for @phoneOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Phone number or email'**
  String get phoneOrEmail;

  /// No description provided for @emailOrPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone or email'**
  String get emailOrPhone;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @directory.
  ///
  /// In en, this message translates to:
  /// **'Directory'**
  String get directory;

  /// No description provided for @appointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get appointments;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @bookAppointment.
  ///
  /// In en, this message translates to:
  /// **'Book appointment'**
  String get bookAppointment;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;

  /// No description provided for @noShow.
  ///
  /// In en, this message translates to:
  /// **'No Show'**
  String get noShow;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @doctorDashboard.
  ///
  /// In en, this message translates to:
  /// **'Doctor Dashboard'**
  String get doctorDashboard;

  /// No description provided for @facilityAdmin.
  ///
  /// In en, this message translates to:
  /// **'Facility Admin'**
  String get facilityAdmin;

  /// No description provided for @adminDashboard.
  ///
  /// In en, this message translates to:
  /// **'System Administration'**
  String get adminDashboard;

  /// No description provided for @myComplaints.
  ///
  /// In en, this message translates to:
  /// **'My Complaints'**
  String get myComplaints;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @amharic.
  ///
  /// In en, this message translates to:
  /// **'Amharic'**
  String get amharic;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @appDescription.
  ///
  /// In en, this message translates to:
  /// **'A healthcare management organization'**
  String get appDescription;

  /// No description provided for @yourHealthcareApp.
  ///
  /// In en, this message translates to:
  /// **'Your healthcare application'**
  String get yourHealthcareApp;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @signInToAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your account'**
  String get signInToAccount;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @joinMedicalConnect.
  ///
  /// In en, this message translates to:
  /// **'Join Medical Connect Ethiopia'**
  String get joinMedicalConnect;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordTooShort;

  /// No description provided for @phoneOrEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number or email is required'**
  String get phoneOrEmailRequired;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone/email or password'**
  String get invalidCredentials;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'all'**
  String get all;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'cancelled'**
  String get cancelled;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'rejected'**
  String get rejected;

  /// No description provided for @bookFirstAppointment.
  ///
  /// In en, this message translates to:
  /// **'book First Appointment'**
  String get bookFirstAppointment;

  /// No description provided for @accountCreated.
  ///
  /// In en, this message translates to:
  /// **'account Created'**
  String get accountCreated;

  /// No description provided for @registrationFailed.
  ///
  /// In en, this message translates to:
  /// **'registration Failed'**
  String get registrationFailed;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'forgot Password'**
  String get forgotPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'reset Password'**
  String get resetPassword;

  /// No description provided for @enterIdentifier.
  ///
  /// In en, this message translates to:
  /// **'enter Identifier'**
  String get enterIdentifier;

  /// No description provided for @enterCode.
  ///
  /// In en, this message translates to:
  /// **'enter Code'**
  String get enterCode;

  /// No description provided for @sendResetCode.
  ///
  /// In en, this message translates to:
  /// **'send Reset Code'**
  String get sendResetCode;

  /// No description provided for @enterResetCodeHint.
  ///
  /// In en, this message translates to:
  /// **'enter Reset Code Hint'**
  String get enterResetCodeHint;

  /// No description provided for @enterPhoneOrEmail.
  ///
  /// In en, this message translates to:
  /// **'enter Phone Or Email'**
  String get enterPhoneOrEmail;

  /// No description provided for @enterResetCodeSent.
  ///
  /// In en, this message translates to:
  /// **'enter Reset Code Sent'**
  String enterResetCodeSent(Object identifier);

  /// No description provided for @resetCode.
  ///
  /// In en, this message translates to:
  /// **'reset Code'**
  String get resetCode;

  /// No description provided for @enter6DigitCode.
  ///
  /// In en, this message translates to:
  /// **'enter6 Digit Code'**
  String get enter6DigitCode;

  /// No description provided for @enterResetCode.
  ///
  /// In en, this message translates to:
  /// **'enter Reset Code'**
  String get enterResetCode;

  /// No description provided for @codeMustBe6Digits.
  ///
  /// In en, this message translates to:
  /// **'code Must Be6 Digits'**
  String get codeMustBe6Digits;

  /// No description provided for @enterNewPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'enter New Password Required'**
  String get enterNewPasswordRequired;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'confirm New Password'**
  String get confirmNewPassword;

  /// No description provided for @confirmNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'confirm New Password Hint'**
  String get confirmNewPasswordHint;

  /// No description provided for @confirmNewPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'confirm New Password Required'**
  String get confirmNewPasswordRequired;

  /// No description provided for @enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'enter New Password'**
  String get enterNewPassword;

  /// No description provided for @resetCodeSent.
  ///
  /// In en, this message translates to:
  /// **'reset Code Sent'**
  String get resetCodeSent;

  /// No description provided for @passwordReset.
  ///
  /// In en, this message translates to:
  /// **'password Reset'**
  String get passwordReset;

  /// No description provided for @registerAsPatient.
  ///
  /// In en, this message translates to:
  /// **'register As Patient'**
  String get registerAsPatient;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'required'**
  String get required;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'password Required'**
  String get passwordRequired;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'enter Password'**
  String get enterPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'confirm Password'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'confirm Password Hint'**
  String get confirmPasswordHint;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'confirm Password Required'**
  String get confirmPasswordRequired;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'passwords Do Not Match'**
  String get passwordsDoNotMatch;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'account Settings'**
  String get accountSettings;

  /// No description provided for @appSettings.
  ///
  /// In en, this message translates to:
  /// **'app Settings'**
  String get appSettings;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'support'**
  String get support;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'help Support'**
  String get helpSupport;

  /// No description provided for @faqsAndSupport.
  ///
  /// In en, this message translates to:
  /// **'faqs And Support'**
  String get faqsAndSupport;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'about'**
  String get about;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'version'**
  String get version;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @readPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'read Privacy Policy'**
  String get readPrivacyPolicy;

  /// No description provided for @updatePersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'update Personal Info'**
  String get updatePersonalInfo;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'update Password'**
  String get updatePassword;

  /// No description provided for @rolePatient.
  ///
  /// In en, this message translates to:
  /// **'role Patient'**
  String get rolePatient;

  /// No description provided for @roleDoctor.
  ///
  /// In en, this message translates to:
  /// **'role Doctor'**
  String get roleDoctor;

  /// No description provided for @roleFacilityAdmin.
  ///
  /// In en, this message translates to:
  /// **'role Facility Admin'**
  String get roleFacilityAdmin;

  /// No description provided for @roleSysadmin.
  ///
  /// In en, this message translates to:
  /// **'role Sysadmin'**
  String get roleSysadmin;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'inactive'**
  String get inactive;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'theme'**
  String get theme;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'system Default'**
  String get systemDefault;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'edit Profile'**
  String get editProfile;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'change Password'**
  String get changePassword;

  /// No description provided for @myComplaintsLabel.
  ///
  /// In en, this message translates to:
  /// **'my Complaints Label'**
  String get myComplaintsLabel;

  /// No description provided for @viewAndFileComplaints.
  ///
  /// In en, this message translates to:
  /// **'view And File Complaints'**
  String get viewAndFileComplaints;

  /// No description provided for @manageNotificationPreferences.
  ///
  /// In en, this message translates to:
  /// **'manage Notification Preferences'**
  String get manageNotificationPreferences;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'logout Confirm'**
  String get logoutConfirm;

  /// No description provided for @keepAppointment.
  ///
  /// In en, this message translates to:
  /// **'Keep Appointment'**
  String get keepAppointment;

  /// No description provided for @cancelAppointment.
  ///
  /// In en, this message translates to:
  /// **'cancel Appointment'**
  String get cancelAppointment;

  /// No description provided for @areYouSureCancel.
  ///
  /// In en, this message translates to:
  /// **'are You Sure Cancel'**
  String get areYouSureCancel;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'first Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'last Name'**
  String get lastName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'email'**
  String get email;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'phone'**
  String get phone;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'date Of Birth'**
  String get dateOfBirth;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'gender'**
  String get gender;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'bio'**
  String get bio;

  /// No description provided for @specialty.
  ///
  /// In en, this message translates to:
  /// **'specialty'**
  String get specialty;

  /// No description provided for @licenseNumber.
  ///
  /// In en, this message translates to:
  /// **'license Number'**
  String get licenseNumber;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'save'**
  String get save;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'profile Updated'**
  String get profileUpdated;

  /// No description provided for @profileUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'profile Update Failed'**
  String get profileUpdateFailed;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'current Password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'new Password'**
  String get newPassword;

  /// No description provided for @wrongCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'wrong Current Password'**
  String get wrongCurrentPassword;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'password Changed'**
  String get passwordChanged;

  /// No description provided for @findHealthcare.
  ///
  /// In en, this message translates to:
  /// **'find Healthcare'**
  String get findHealthcare;

  /// No description provided for @featuredFacilities.
  ///
  /// In en, this message translates to:
  /// **'featured Facilities'**
  String get featuredFacilities;

  /// No description provided for @findADoctor.
  ///
  /// In en, this message translates to:
  /// **'find A Doctor'**
  String get findADoctor;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'explore'**
  String get explore;

  /// No description provided for @viewAppointments.
  ///
  /// In en, this message translates to:
  /// **'view Appointments'**
  String get viewAppointments;

  /// No description provided for @noUpcomingAppointments.
  ///
  /// In en, this message translates to:
  /// **'no Upcoming Appointments'**
  String get noUpcomingAppointments;

  /// No description provided for @upcomingAppointments.
  ///
  /// In en, this message translates to:
  /// **'upcoming Appointments'**
  String get upcomingAppointments;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'recent Activity'**
  String get recentActivity;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'welcome'**
  String get welcome;

  /// No description provided for @findProvidersNearYou.
  ///
  /// In en, this message translates to:
  /// **'find Providers Near You'**
  String get findProvidersNearYou;

  /// No description provided for @findDoctorsFacilities.
  ///
  /// In en, this message translates to:
  /// **'find Doctors Facilities'**
  String get findDoctorsFacilities;

  /// No description provided for @searchSpecialtyLocation.
  ///
  /// In en, this message translates to:
  /// **'search Specialty Location'**
  String get searchSpecialtyLocation;

  /// No description provided for @topHospitalsClinics.
  ///
  /// In en, this message translates to:
  /// **'top Hospitals Clinics'**
  String get topHospitalsClinics;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'filters'**
  String get filters;

  /// No description provided for @facilityType.
  ///
  /// In en, this message translates to:
  /// **'facility Type'**
  String get facilityType;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'region'**
  String get region;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'city'**
  String get city;

  /// No description provided for @specialtyFilter.
  ///
  /// In en, this message translates to:
  /// **'specialty Filter'**
  String get specialtyFilter;

  /// No description provided for @selectRegion.
  ///
  /// In en, this message translates to:
  /// **'select Region'**
  String get selectRegion;

  /// No description provided for @allRegions.
  ///
  /// In en, this message translates to:
  /// **'all Regions'**
  String get allRegions;

  /// No description provided for @selectCity.
  ///
  /// In en, this message translates to:
  /// **'select City'**
  String get selectCity;

  /// No description provided for @allCities.
  ///
  /// In en, this message translates to:
  /// **'all Cities'**
  String get allCities;

  /// No description provided for @selectSpecialty.
  ///
  /// In en, this message translates to:
  /// **'select Specialty'**
  String get selectSpecialty;

  /// No description provided for @allSpecialties.
  ///
  /// In en, this message translates to:
  /// **'all Specialties'**
  String get allSpecialties;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'view All'**
  String get viewAll;

  /// No description provided for @facilityHospital.
  ///
  /// In en, this message translates to:
  /// **'facility Hospital'**
  String get facilityHospital;

  /// No description provided for @facilityClinic.
  ///
  /// In en, this message translates to:
  /// **'facility Clinic'**
  String get facilityClinic;

  /// No description provided for @facilityHealthCenter.
  ///
  /// In en, this message translates to:
  /// **'facility Health Center'**
  String get facilityHealthCenter;

  /// No description provided for @phoneRequired.
  ///
  /// In en, this message translates to:
  /// **'phone Required'**
  String get phoneRequired;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'clear All'**
  String get clearAll;

  /// No description provided for @noFacilitiesFound.
  ///
  /// In en, this message translates to:
  /// **'no Facilities Found'**
  String get noFacilitiesFound;

  /// No description provided for @noDoctorsFound.
  ///
  /// In en, this message translates to:
  /// **'no Doctors Found'**
  String get noDoctorsFound;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'verified'**
  String get verified;

  /// No description provided for @hospital.
  ///
  /// In en, this message translates to:
  /// **'hospital'**
  String get hospital;

  /// No description provided for @clinic.
  ///
  /// In en, this message translates to:
  /// **'clinic'**
  String get clinic;

  /// No description provided for @healthCenter.
  ///
  /// In en, this message translates to:
  /// **'health Center'**
  String get healthCenter;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'phone Label'**
  String get phoneLabel;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'address Label'**
  String get addressLabel;

  /// No description provided for @aboutFacility.
  ///
  /// In en, this message translates to:
  /// **'about Facility'**
  String get aboutFacility;

  /// No description provided for @departments.
  ///
  /// In en, this message translates to:
  /// **'departments'**
  String get departments;

  /// No description provided for @doctorsAtFacility.
  ///
  /// In en, this message translates to:
  /// **'doctors At Facility'**
  String get doctorsAtFacility;

  /// No description provided for @doctorProfile.
  ///
  /// In en, this message translates to:
  /// **'doctor Profile'**
  String get doctorProfile;

  /// No description provided for @reviewsSummary.
  ///
  /// In en, this message translates to:
  /// **'reviews Summary'**
  String get reviewsSummary;

  /// No description provided for @averageRating.
  ///
  /// In en, this message translates to:
  /// **'average Rating'**
  String get averageRating;

  /// No description provided for @myAppointments.
  ///
  /// In en, this message translates to:
  /// **'my Appointments'**
  String get myAppointments;

  /// No description provided for @noAppointmentsYet.
  ///
  /// In en, this message translates to:
  /// **'no Appointments Yet'**
  String get noAppointmentsYet;

  /// No description provided for @appointmentDetails.
  ///
  /// In en, this message translates to:
  /// **'Appointment Details'**
  String get appointmentDetails;

  /// No description provided for @reasonForVisit.
  ///
  /// In en, this message translates to:
  /// **'reason For Visit'**
  String get reasonForVisit;

  /// No description provided for @bookAppointmentModal.
  ///
  /// In en, this message translates to:
  /// **'book Appointment Modal'**
  String get bookAppointmentModal;

  /// No description provided for @selectDateTime.
  ///
  /// In en, this message translates to:
  /// **'select Date Time'**
  String get selectDateTime;

  /// No description provided for @slot.
  ///
  /// In en, this message translates to:
  /// **'slot'**
  String get slot;

  /// No description provided for @reschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get reschedule;

  /// No description provided for @appointmentCancelled.
  ///
  /// In en, this message translates to:
  /// **'appointment Cancelled'**
  String get appointmentCancelled;

  /// No description provided for @appointmentStatus.
  ///
  /// In en, this message translates to:
  /// **'appointment Status'**
  String get appointmentStatus;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'pending'**
  String get pending;

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'approved'**
  String get approved;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'completed'**
  String get completed;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'expired'**
  String get expired;

  /// No description provided for @rateThisAppointment.
  ///
  /// In en, this message translates to:
  /// **'Rate this appointment'**
  String get rateThisAppointment;

  /// No description provided for @reportAProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get reportAProblem;

  /// No description provided for @rateYourExperience.
  ///
  /// In en, this message translates to:
  /// **'rate Your Experience'**
  String get rateYourExperience;

  /// No description provided for @commentOptional.
  ///
  /// In en, this message translates to:
  /// **'comment Optional'**
  String get commentOptional;

  /// No description provided for @submitReview.
  ///
  /// In en, this message translates to:
  /// **'submit Review'**
  String get submitReview;

  /// No description provided for @reviewSubmitted.
  ///
  /// In en, this message translates to:
  /// **'review Submitted'**
  String get reviewSubmitted;

  /// No description provided for @reviewSubmitFailed.
  ///
  /// In en, this message translates to:
  /// **'review Submit Failed'**
  String get reviewSubmitFailed;

  /// No description provided for @duplicateReview.
  ///
  /// In en, this message translates to:
  /// **'duplicate Review'**
  String get duplicateReview;

  /// No description provided for @complaintSubmitted.
  ///
  /// In en, this message translates to:
  /// **'complaint Submitted'**
  String get complaintSubmitted;

  /// No description provided for @complaintSubmitFailed.
  ///
  /// In en, this message translates to:
  /// **'complaint Submit Failed'**
  String get complaintSubmitFailed;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'subject'**
  String get subject;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'description'**
  String get description;

  /// No description provided for @newComplaint.
  ///
  /// In en, this message translates to:
  /// **'new Complaint'**
  String get newComplaint;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'mark All Read'**
  String get markAllRead;

  /// No description provided for @noComplaintsFiled.
  ///
  /// In en, this message translates to:
  /// **'no Complaints Filed'**
  String get noComplaintsFiled;

  /// No description provided for @resolution.
  ///
  /// In en, this message translates to:
  /// **'resolution'**
  String get resolution;

  /// No description provided for @pendingRequests.
  ///
  /// In en, this message translates to:
  /// **'pending Requests'**
  String get pendingRequests;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get today;

  /// No description provided for @completedCount.
  ///
  /// In en, this message translates to:
  /// **'completed Count'**
  String get completedCount;

  /// No description provided for @weeklyAvailability.
  ///
  /// In en, this message translates to:
  /// **'weekly Availability'**
  String get weeklyAvailability;

  /// No description provided for @noAvailabilityBlocks.
  ///
  /// In en, this message translates to:
  /// **'no Availability Blocks'**
  String get noAvailabilityBlocks;

  /// No description provided for @timeOff.
  ///
  /// In en, this message translates to:
  /// **'time Off'**
  String get timeOff;

  /// No description provided for @noTimeOffPlanned.
  ///
  /// In en, this message translates to:
  /// **'no Time Off Planned'**
  String get noTimeOffPlanned;

  /// No description provided for @addAvailability.
  ///
  /// In en, this message translates to:
  /// **'add Availability'**
  String get addAvailability;

  /// No description provided for @addTimeOff.
  ///
  /// In en, this message translates to:
  /// **'add Time Off'**
  String get addTimeOff;

  /// No description provided for @startTime.
  ///
  /// In en, this message translates to:
  /// **'start Time'**
  String get startTime;

  /// No description provided for @endTime.
  ///
  /// In en, this message translates to:
  /// **'end Time'**
  String get endTime;

  /// No description provided for @facilityAssignments.
  ///
  /// In en, this message translates to:
  /// **'facility Assignments'**
  String get facilityAssignments;

  /// No description provided for @noFacilityAssignments.
  ///
  /// In en, this message translates to:
  /// **'no Facility Assignments'**
  String get noFacilityAssignments;

  /// No description provided for @appointmentRequests.
  ///
  /// In en, this message translates to:
  /// **'appointment Requests'**
  String get appointmentRequests;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @editDoctorProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit doctor profile'**
  String get editDoctorProfile;

  /// No description provided for @noAppointments.
  ///
  /// In en, this message translates to:
  /// **'No appointments yet.'**
  String get noAppointments;

  /// No description provided for @noAvailability.
  ///
  /// In en, this message translates to:
  /// **'No availability blocks set.'**
  String get noAvailability;

  /// No description provided for @noFacilities.
  ///
  /// In en, this message translates to:
  /// **'No facility assignments yet.'**
  String get noFacilities;

  /// No description provided for @noTimeOff.
  ///
  /// In en, this message translates to:
  /// **'No time off planned.'**
  String get noTimeOff;

  /// No description provided for @noDoctors.
  ///
  /// In en, this message translates to:
  /// **'No doctors linked yet.'**
  String get noDoctors;

  /// No description provided for @noClosures.
  ///
  /// In en, this message translates to:
  /// **'No upcoming closures.'**
  String get noClosures;

  /// No description provided for @createRegionFirst.
  ///
  /// In en, this message translates to:
  /// **'Create a region first.'**
  String get createRegionFirst;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @rejectAppointment.
  ///
  /// In en, this message translates to:
  /// **'Reject Appointment'**
  String get rejectAppointment;

  /// No description provided for @rejectionReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Please provide a reason for rejecting this appointment (minimum 5 characters):'**
  String get rejectionReasonHint;

  /// No description provided for @cancelConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this appointment?'**
  String get cancelConfirmMessage;

  /// No description provided for @cancellationReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Enter cancellation reason'**
  String get cancellationReasonHint;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @appointmentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Appointment not found'**
  String get appointmentNotFound;

  /// No description provided for @editFacility.
  ///
  /// In en, this message translates to:
  /// **'edit Facility'**
  String get editFacility;

  /// No description provided for @addDepartment.
  ///
  /// In en, this message translates to:
  /// **'add Department'**
  String get addDepartment;

  /// No description provided for @addDoctor.
  ///
  /// In en, this message translates to:
  /// **'add Doctor'**
  String get addDoctor;

  /// No description provided for @addClosure.
  ///
  /// In en, this message translates to:
  /// **'add Closure'**
  String get addClosure;

  /// No description provided for @operatingHours.
  ///
  /// In en, this message translates to:
  /// **'operating Hours'**
  String get operatingHours;

  /// No description provided for @closed.
  ///
  /// In en, this message translates to:
  /// **'closed'**
  String get closed;

  /// No description provided for @opens.
  ///
  /// In en, this message translates to:
  /// **'opens'**
  String get opens;

  /// No description provided for @closes.
  ///
  /// In en, this message translates to:
  /// **'closes'**
  String get closes;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'not Set'**
  String get notSet;

  /// No description provided for @editHours.
  ///
  /// In en, this message translates to:
  /// **'edit Hours'**
  String get editHours;

  /// No description provided for @saveHours.
  ///
  /// In en, this message translates to:
  /// **'save Hours'**
  String get saveHours;

  /// No description provided for @hoursUpdated.
  ///
  /// In en, this message translates to:
  /// **'hours Updated'**
  String get hoursUpdated;

  /// No description provided for @departmentAdded.
  ///
  /// In en, this message translates to:
  /// **'department Added'**
  String get departmentAdded;

  /// No description provided for @doctorAdded.
  ///
  /// In en, this message translates to:
  /// **'doctor Added'**
  String get doctorAdded;

  /// No description provided for @closureAdded.
  ///
  /// In en, this message translates to:
  /// **'closure Added'**
  String get closureAdded;

  /// No description provided for @noDoctorsLinked.
  ///
  /// In en, this message translates to:
  /// **'no Doctors Linked'**
  String get noDoctorsLinked;

  /// No description provided for @noDepartments.
  ///
  /// In en, this message translates to:
  /// **'no Departments'**
  String get noDepartments;

  /// No description provided for @deactivateDepartment.
  ///
  /// In en, this message translates to:
  /// **'deactivate Department'**
  String get deactivateDepartment;

  /// No description provided for @removeClosure.
  ///
  /// In en, this message translates to:
  /// **'remove Closure'**
  String get removeClosure;

  /// No description provided for @facilityUpdated.
  ///
  /// In en, this message translates to:
  /// **'facility Updated'**
  String get facilityUpdated;

  /// No description provided for @facilityUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'facility Update Failed'**
  String get facilityUpdateFailed;

  /// No description provided for @facilities.
  ///
  /// In en, this message translates to:
  /// **'facilities'**
  String get facilities;

  /// No description provided for @doctors.
  ///
  /// In en, this message translates to:
  /// **'doctors'**
  String get doctors;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'users'**
  String get users;

  /// No description provided for @complaintsTab.
  ///
  /// In en, this message translates to:
  /// **'complaints Tab'**
  String get complaintsTab;

  /// No description provided for @audit.
  ///
  /// In en, this message translates to:
  /// **'audit'**
  String get audit;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'reference'**
  String get reference;

  /// No description provided for @noFacilitiesAwaiting.
  ///
  /// In en, this message translates to:
  /// **'no Facilities Awaiting'**
  String get noFacilitiesAwaiting;

  /// No description provided for @noDoctorsAwaiting.
  ///
  /// In en, this message translates to:
  /// **'no Doctors Awaiting'**
  String get noDoctorsAwaiting;

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'no Users Found'**
  String get noUsersFound;

  /// No description provided for @noComplaints.
  ///
  /// In en, this message translates to:
  /// **'no Complaints'**
  String get noComplaints;

  /// No description provided for @noAuditEntries.
  ///
  /// In en, this message translates to:
  /// **'no Audit Entries'**
  String get noAuditEntries;

  /// No description provided for @suspend.
  ///
  /// In en, this message translates to:
  /// **'suspend'**
  String get suspend;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'activate'**
  String get activate;

  /// No description provided for @inReview.
  ///
  /// In en, this message translates to:
  /// **'in Review'**
  String get inReview;

  /// No description provided for @resolve.
  ///
  /// In en, this message translates to:
  /// **'resolve'**
  String get resolve;

  /// No description provided for @dismissed.
  ///
  /// In en, this message translates to:
  /// **'dismissed'**
  String get dismissed;

  /// No description provided for @complaintUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'complaint Update Failed'**
  String get complaintUpdateFailed;

  /// No description provided for @referenceDataCreated.
  ///
  /// In en, this message translates to:
  /// **'reference Data Created'**
  String get referenceDataCreated;

  /// No description provided for @referenceCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'reference Create Failed'**
  String get referenceCreateFailed;

  /// No description provided for @createReferenceData.
  ///
  /// In en, this message translates to:
  /// **'create Reference Data'**
  String get createReferenceData;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'type'**
  String get type;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'name'**
  String get name;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'create'**
  String get create;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'verify'**
  String get verify;

  /// No description provided for @userSuspended.
  ///
  /// In en, this message translates to:
  /// **'user Suspended'**
  String get userSuspended;

  /// No description provided for @userActivated.
  ///
  /// In en, this message translates to:
  /// **'user Activated'**
  String get userActivated;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'success'**
  String get success;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'error'**
  String get error;

  /// No description provided for @submitted.
  ///
  /// In en, this message translates to:
  /// **'submitted'**
  String get submitted;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'loading'**
  String get loading;

  /// No description provided for @loggedOut.
  ///
  /// In en, this message translates to:
  /// **'logged Out'**
  String get loggedOut;

  /// No description provided for @enterSubject.
  ///
  /// In en, this message translates to:
  /// **'enter Subject'**
  String get enterSubject;

  /// No description provided for @enterDescription.
  ///
  /// In en, this message translates to:
  /// **'enter Description'**
  String get enterDescription;

  /// No description provided for @reasonRequired.
  ///
  /// In en, this message translates to:
  /// **'reason Required'**
  String get reasonRequired;

  /// No description provided for @selectValidDate.
  ///
  /// In en, this message translates to:
  /// **'select Valid Date'**
  String get selectValidDate;

  /// No description provided for @minFiveChars.
  ///
  /// In en, this message translates to:
  /// **'min Five Chars'**
  String get minFiveChars;

  /// No description provided for @rejectionReason.
  ///
  /// In en, this message translates to:
  /// **'rejection Reason'**
  String get rejectionReason;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['am', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am':
      return AppLocalizationsAm();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
