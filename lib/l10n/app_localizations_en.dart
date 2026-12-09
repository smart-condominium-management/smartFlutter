// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Smart Condominium';

  @override
  String get welcome => 'Welcome';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get language => 'Language';

  @override
  String get continueLabel => 'Continue';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get loading => 'Loading...';

  @override
  String get error => 'Error';

  @override
  String get theme => 'Theme';

  @override
  String get foundationReady => 'Application foundation is ready.';

  @override
  String get errValidation => 'Please check the highlighted fields.';

  @override
  String get errCondoCodeInvalid =>
      'Condominium code not found. Please check with your committee.';

  @override
  String get errInvalidCredentials => 'Wrong phone number or password.';

  @override
  String get errUnauthorized => 'Your session has ended. Please log in again.';

  @override
  String get errTokenExpired => 'Your session expired. Refreshing...';

  @override
  String get errRoleNotAllowed => 'This account must use the web admin portal.';

  @override
  String get errAccountNotVerified => 'Waiting for committee verification.';

  @override
  String get errAccountSuspended =>
      'Your account is suspended. Please contact your committee.';

  @override
  String get errPasswordChangeRequired =>
      'You must change your temporary password before continuing.';

  @override
  String get errForbidden => 'You are not allowed to perform this action.';

  @override
  String get errNotFound => 'Not found.';

  @override
  String get errDuplicateReference =>
      'This payment reference has already been used. Please check the reference.';

  @override
  String get errPhoneAlreadyRegistered =>
      'This phone number is already registered. Try logging in.';

  @override
  String get errFaydaAlreadyRegistered =>
      'This Fayda number is already registered. Please contact your committee.';

  @override
  String get errInvalidState =>
      'This action is not valid for the current status. Please refresh.';

  @override
  String get errEqubMinMembers => 'Not enough approved members to start.';

  @override
  String get errAlreadyProcessed => 'This request has already been processed.';

  @override
  String get errPayloadTooLarge =>
      'The file exceeds 5 MB. Please choose a smaller photo.';

  @override
  String get errUnsupportedMediaType =>
      'Unsupported file format. Please choose a JPEG or PNG image.';

  @override
  String get errRateLimited => 'Too many requests. Please wait and try again.';

  @override
  String get errInternal => 'Something went wrong. Try again.';

  @override
  String get errNetwork =>
      'Network connection error. Please check your internet connection.';

  @override
  String get errTimeout => 'The request timed out. Please try again.';

  @override
  String get errCancelled => 'The request was cancelled.';

  @override
  String get errConfiguration => 'Application API configuration is missing.';

  @override
  String get errUnknown => 'An unexpected error occurred. Please try again.';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get phoneHint => '+2519XXXXXXXX';

  @override
  String get phoneRequiredError => 'Please enter your phone number.';

  @override
  String get phoneFormatError =>
      'Enter a valid Ethiopian phone number (+2519... or +2517...).';

  @override
  String get password => 'Password';

  @override
  String get passwordRequiredError => 'Please enter your password.';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get logout => 'Logout';

  @override
  String get changePasswordTitle => 'Change Password';

  @override
  String get changePasswordSubtitle =>
      'Please set a new password before accessing resident features.';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match.';

  @override
  String get backToLogin => 'Back to Login';

  @override
  String get pendingVerificationTitle => 'Account Pending Verification';

  @override
  String get accountSuspendedTitle => 'Account Suspended';

  @override
  String get checkingSession => 'Checking your session...';

  @override
  String get residentProfileTitle => 'Resident Profile';

  @override
  String get condominiumLabel => 'Condominium';

  @override
  String get unitLabel => 'Unit';
}
