import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_en.dart';
import 'app_localizations_om.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('am'),
    Locale('en'),
    Locale('om'),
  ];

  /// Application display name
  ///
  /// In en, this message translates to:
  /// **'Bete'**
  String get appName;

  /// Welcome greeting
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// Login action label
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Register action label
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// Language setting label
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Continue action button label
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// Cancel action button label
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Save action button label
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Generic loading indicator text
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// Generic error title
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// Theme setting label
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// Placeholder status message on initial screen
  ///
  /// In en, this message translates to:
  /// **'Application foundation is ready.'**
  String get foundationReady;

  /// No description provided for @errValidation.
  ///
  /// In en, this message translates to:
  /// **'Please check the highlighted fields.'**
  String get errValidation;

  /// No description provided for @errValidationFields.
  ///
  /// In en, this message translates to:
  /// **'Please check these fields: {fields}'**
  String errValidationFields(String fields);

  /// No description provided for @errCondoCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Condominium code not found. Please check with your committee.'**
  String get errCondoCodeInvalid;

  /// No description provided for @errInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong phone number or password.'**
  String get errInvalidCredentials;

  /// No description provided for @errUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Your session has ended. Please log in again.'**
  String get errUnauthorized;

  /// No description provided for @errTokenExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Refreshing...'**
  String get errTokenExpired;

  /// No description provided for @errRoleNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This account must use the web admin portal.'**
  String get errRoleNotAllowed;

  /// No description provided for @errAccountNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Waiting for committee verification.'**
  String get errAccountNotVerified;

  /// No description provided for @errAccountSuspended.
  ///
  /// In en, this message translates to:
  /// **'Your account is suspended. Please contact your committee.'**
  String get errAccountSuspended;

  /// No description provided for @errPasswordChangeRequired.
  ///
  /// In en, this message translates to:
  /// **'You must change your temporary password before continuing.'**
  String get errPasswordChangeRequired;

  /// No description provided for @errForbidden.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to perform this action.'**
  String get errForbidden;

  /// No description provided for @errNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found.'**
  String get errNotFound;

  /// No description provided for @errDuplicateReference.
  ///
  /// In en, this message translates to:
  /// **'This payment reference has already been used. Please check the reference.'**
  String get errDuplicateReference;

  /// No description provided for @errAmountExceedsBalance.
  ///
  /// In en, this message translates to:
  /// **'The payment amount exceeds your outstanding balance.'**
  String get errAmountExceedsBalance;

  /// No description provided for @errPhoneAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'This phone number is already registered. Try logging in.'**
  String get errPhoneAlreadyRegistered;

  /// No description provided for @errFaydaAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'This Fayda number is already registered. Please contact your committee.'**
  String get errFaydaAlreadyRegistered;

  /// No description provided for @errInvalidState.
  ///
  /// In en, this message translates to:
  /// **'This action is not valid for the current status. Please refresh.'**
  String get errInvalidState;

  /// No description provided for @errEqubMinMembers.
  ///
  /// In en, this message translates to:
  /// **'Not enough approved members to start.'**
  String get errEqubMinMembers;

  /// No description provided for @errAlreadyProcessed.
  ///
  /// In en, this message translates to:
  /// **'This request has already been processed.'**
  String get errAlreadyProcessed;

  /// No description provided for @errPayloadTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file exceeds 5 MB. Please choose a smaller photo.'**
  String get errPayloadTooLarge;

  /// No description provided for @errUnsupportedMediaType.
  ///
  /// In en, this message translates to:
  /// **'Unsupported file format. Please choose a JPEG or PNG image.'**
  String get errUnsupportedMediaType;

  /// No description provided for @errRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait and try again.'**
  String get errRateLimited;

  /// No description provided for @errInternal.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get errInternal;

  /// No description provided for @errNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network connection error. Please check your internet connection.'**
  String get errNetwork;

  /// No description provided for @errTimeout.
  ///
  /// In en, this message translates to:
  /// **'The request timed out. Please try again.'**
  String get errTimeout;

  /// No description provided for @errCancelled.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get errCancelled;

  /// No description provided for @errConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Application API configuration is missing.'**
  String get errConfiguration;

  /// No description provided for @errUnknown.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get errUnknown;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'+2519XXXXXXXX'**
  String get phoneHint;

  /// No description provided for @phoneRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number.'**
  String get phoneRequiredError;

  /// No description provided for @phoneFormatError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid Ethiopian phone number (+2519... or +2517...).'**
  String get phoneFormatError;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get passwordRequiredError;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @changePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordTitle;

  /// No description provided for @changePasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please set a new password before accessing resident features.'**
  String get changePasswordSubtitle;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmNewPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatch;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get backToLogin;

  /// No description provided for @pendingVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Account Pending Verification'**
  String get pendingVerificationTitle;

  /// No description provided for @accountSuspendedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account Suspended'**
  String get accountSuspendedTitle;

  /// No description provided for @checkingSession.
  ///
  /// In en, this message translates to:
  /// **'Checking your session...'**
  String get checkingSession;

  /// No description provided for @residentProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Resident Profile'**
  String get residentProfileTitle;

  /// No description provided for @condominiumLabel.
  ///
  /// In en, this message translates to:
  /// **'Condominium'**
  String get condominiumLabel;

  /// No description provided for @unitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unitLabel;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Resident Dashboard'**
  String get homeTitle;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @outstandingBalance.
  ///
  /// In en, this message translates to:
  /// **'Outstanding Balance'**
  String get outstandingBalance;

  /// No description provided for @treasuryAccount.
  ///
  /// In en, this message translates to:
  /// **'Treasury Account'**
  String get treasuryAccount;

  /// No description provided for @bankName.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bankName;

  /// No description provided for @accountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get accountNumber;

  /// No description provided for @accountName.
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get accountName;

  /// No description provided for @openCharges.
  ///
  /// In en, this message translates to:
  /// **'Open Charges'**
  String get openCharges;

  /// No description provided for @noOpenCharges.
  ///
  /// In en, this message translates to:
  /// **'You have no open charges.'**
  String get noOpenCharges;

  /// No description provided for @chargeType.
  ///
  /// In en, this message translates to:
  /// **'Charge Type'**
  String get chargeType;

  /// No description provided for @period.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @paidAmount.
  ///
  /// In en, this message translates to:
  /// **'Paid Amount'**
  String get paidAmount;

  /// No description provided for @paymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get paymentStatus;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get retry;

  /// No description provided for @guardFee.
  ///
  /// In en, this message translates to:
  /// **'Guard Fee'**
  String get guardFee;

  /// No description provided for @serviceCharge.
  ///
  /// In en, this message translates to:
  /// **'Service Charge'**
  String get serviceCharge;

  /// No description provided for @iddirDue.
  ///
  /// In en, this message translates to:
  /// **'Iddir Due'**
  String get iddirDue;

  /// No description provided for @paymentHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get paymentHistoryTitle;

  /// No description provided for @allPayments.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allPayments;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approved;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @paymentReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get paymentReference;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get paymentMethod;

  /// No description provided for @paymentDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get paymentDate;

  /// No description provided for @noPayments.
  ///
  /// In en, this message translates to:
  /// **'No payments found.'**
  String get noPayments;

  /// No description provided for @paymentHistoryError.
  ///
  /// In en, this message translates to:
  /// **'Could not load payment history.'**
  String get paymentHistoryError;

  /// No description provided for @paymentSubmissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit Payment'**
  String get paymentSubmissionTitle;

  /// No description provided for @paymentReferenceHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your payment reference number'**
  String get paymentReferenceHint;

  /// No description provided for @paymentAmountHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount greater than zero'**
  String get paymentAmountHint;

  /// No description provided for @selectPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Select payment method'**
  String get selectPaymentMethod;

  /// No description provided for @submitPayment.
  ///
  /// In en, this message translates to:
  /// **'Submit Payment'**
  String get submitPayment;

  /// No description provided for @paymentSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Payment submitted successfully. Status'**
  String get paymentSubmitted;

  /// No description provided for @paymentSubmissionError.
  ///
  /// In en, this message translates to:
  /// **'Payment submission failed. Please try again.'**
  String get paymentSubmissionError;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load notifications.'**
  String get notificationsError;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get noNotifications;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// No description provided for @regCondoCode.
  ///
  /// In en, this message translates to:
  /// **'Condominium code'**
  String get regCondoCode;

  /// No description provided for @regCondoCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter the condominium code.'**
  String get regCondoCodeRequired;

  /// No description provided for @regUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get regUnit;

  /// No description provided for @regSelectUnitError.
  ///
  /// In en, this message translates to:
  /// **'Please select your unit.'**
  String get regSelectUnitError;

  /// No description provided for @regFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get regFullName;

  /// No description provided for @regFullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name.'**
  String get regFullNameRequired;

  /// No description provided for @regPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters.'**
  String get regPasswordTooShort;

  /// No description provided for @regFaydaId.
  ///
  /// In en, this message translates to:
  /// **'Fayda ID'**
  String get regFaydaId;

  /// No description provided for @regFaydaRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your Fayda ID.'**
  String get regFaydaRequired;

  /// No description provided for @regEmailOptional.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get regEmailOptional;

  /// No description provided for @regIdUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload ID photos'**
  String get regIdUploadTitle;

  /// No description provided for @regFrontId.
  ///
  /// In en, this message translates to:
  /// **'Front of ID'**
  String get regFrontId;

  /// No description provided for @regBackId.
  ///
  /// In en, this message translates to:
  /// **'Back of ID'**
  String get regBackId;

  /// No description provided for @regUploadIdError.
  ///
  /// In en, this message translates to:
  /// **'Please upload both ID photos.'**
  String get regUploadIdError;

  /// No description provided for @regSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Registration submitted'**
  String get regSuccessTitle;

  /// No description provided for @regSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Your account is pending committee verification.'**
  String get regSuccessBody;

  /// No description provided for @equbTitle.
  ///
  /// In en, this message translates to:
  /// **'Equb'**
  String get equbTitle;

  /// No description provided for @equbDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Equb Details'**
  String get equbDetailTitle;

  /// No description provided for @equbLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load Equb list.'**
  String get equbLoadError;

  /// No description provided for @noEqubs.
  ///
  /// In en, this message translates to:
  /// **'No Equb groups yet.'**
  String get noEqubs;

  /// No description provided for @equbStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get equbStatusLabel;

  /// No description provided for @equbJoinRequest.
  ///
  /// In en, this message translates to:
  /// **'Request to Join'**
  String get equbJoinRequest;

  /// No description provided for @equbJoinRequested.
  ///
  /// In en, this message translates to:
  /// **'Join request sent.'**
  String get equbJoinRequested;

  /// No description provided for @equbRoundsTitle.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get equbRoundsTitle;

  /// No description provided for @equbRoundsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load rounds.'**
  String get equbRoundsError;

  /// No description provided for @noEqubRounds.
  ///
  /// In en, this message translates to:
  /// **'No rounds yet.'**
  String get noEqubRounds;

  /// No description provided for @iddirTitle.
  ///
  /// In en, this message translates to:
  /// **'Iddir'**
  String get iddirTitle;

  /// No description provided for @iddirDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Iddir Details'**
  String get iddirDetailTitle;

  /// No description provided for @iddirLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load Iddir list.'**
  String get iddirLoadError;

  /// No description provided for @noIddirs.
  ///
  /// In en, this message translates to:
  /// **'No Iddir groups yet.'**
  String get noIddirs;

  /// No description provided for @iddirMonthlyDue.
  ///
  /// In en, this message translates to:
  /// **'Monthly Due'**
  String get iddirMonthlyDue;

  /// No description provided for @iddirMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get iddirMembers;

  /// No description provided for @iddirMyStatus.
  ///
  /// In en, this message translates to:
  /// **'My status'**
  String get iddirMyStatus;

  /// No description provided for @iddirJoinRequested.
  ///
  /// In en, this message translates to:
  /// **'Join request sent.'**
  String get iddirJoinRequested;

  /// No description provided for @iddirClaimsTitle.
  ///
  /// In en, this message translates to:
  /// **'Claims'**
  String get iddirClaimsTitle;

  /// No description provided for @iddirClaimsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load claims.'**
  String get iddirClaimsError;

  /// No description provided for @noIddirClaims.
  ///
  /// In en, this message translates to:
  /// **'No claims yet.'**
  String get noIddirClaims;

  /// No description provided for @announcements.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get announcements;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get maintenanceTitle;

  /// No description provided for @maintenanceReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report a Maintenance Problem'**
  String get maintenanceReportTitle;

  /// No description provided for @maintenanceDescribeProblem.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem'**
  String get maintenanceDescribeProblem;

  /// No description provided for @maintenanceDescriptionHelp.
  ///
  /// In en, this message translates to:
  /// **'Provide details and a photo so the maintenance team can assess the issue.'**
  String get maintenanceDescriptionHelp;

  /// No description provided for @maintenanceReportTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Report title'**
  String get maintenanceReportTitleLabel;

  /// No description provided for @maintenanceTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Example: Leaking pipe'**
  String get maintenanceTitleHint;

  /// No description provided for @maintenanceTitleMinError.
  ///
  /// In en, this message translates to:
  /// **'Title must contain at least 3 characters.'**
  String get maintenanceTitleMinError;

  /// No description provided for @maintenanceTitleMaxError.
  ///
  /// In en, this message translates to:
  /// **'Title cannot exceed 100 characters.'**
  String get maintenanceTitleMaxError;

  /// No description provided for @maintenanceDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get maintenanceDescriptionLabel;

  /// No description provided for @maintenanceDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Explain what happened and where...'**
  String get maintenanceDescriptionHint;

  /// No description provided for @maintenanceDescriptionMinError.
  ///
  /// In en, this message translates to:
  /// **'Description must contain at least 5 characters.'**
  String get maintenanceDescriptionMinError;

  /// No description provided for @maintenanceDescriptionMaxError.
  ///
  /// In en, this message translates to:
  /// **'Description cannot exceed 1000 characters.'**
  String get maintenanceDescriptionMaxError;

  /// No description provided for @maintenanceOriginalLanguage.
  ///
  /// In en, this message translates to:
  /// **'Original language'**
  String get maintenanceOriginalLanguage;

  /// No description provided for @maintenanceAmharic.
  ///
  /// In en, this message translates to:
  /// **'Amharic'**
  String get maintenanceAmharic;

  /// No description provided for @maintenanceOromo.
  ///
  /// In en, this message translates to:
  /// **'Afaan Oromo'**
  String get maintenanceOromo;

  /// No description provided for @maintenanceEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get maintenanceEnglish;

  /// No description provided for @maintenanceProblemPhoto.
  ///
  /// In en, this message translates to:
  /// **'Problem photo'**
  String get maintenanceProblemPhoto;

  /// No description provided for @maintenancePhotoHelp.
  ///
  /// In en, this message translates to:
  /// **'A clear JPEG or PNG photo is required. Maximum size: 5 MB.'**
  String get maintenancePhotoHelp;

  /// No description provided for @maintenanceTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get maintenanceTakePhoto;

  /// No description provided for @maintenanceChooseGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get maintenanceChooseGallery;

  /// No description provided for @maintenanceRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get maintenanceRemovePhoto;

  /// No description provided for @maintenanceSelectPhoto.
  ///
  /// In en, this message translates to:
  /// **'Select a photo'**
  String get maintenanceSelectPhoto;

  /// No description provided for @maintenanceSubmitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get maintenanceSubmitReport;

  /// No description provided for @maintenanceSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting...'**
  String get maintenanceSubmitting;

  /// No description provided for @maintenancePhotoRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select a photo of the problem.'**
  String get maintenancePhotoRequired;

  /// No description provided for @maintenanceImageSelectError.
  ///
  /// In en, this message translates to:
  /// **'Unable to select or process the image. Please try again.'**
  String get maintenanceImageSelectError;

  /// No description provided for @maintenanceImageFormatError.
  ///
  /// In en, this message translates to:
  /// **'Only JPEG and PNG images are supported.'**
  String get maintenanceImageFormatError;

  /// No description provided for @maintenanceImageSizeError.
  ///
  /// In en, this message translates to:
  /// **'Image size must not exceed 5 MB.'**
  String get maintenanceImageSizeError;

  /// No description provided for @maintenanceImageInvalidError.
  ///
  /// In en, this message translates to:
  /// **'The selected file is not a valid JPEG or PNG image.'**
  String get maintenanceImageInvalidError;

  /// No description provided for @maintenanceImageDimensionsError.
  ///
  /// In en, this message translates to:
  /// **'Image dimensions must be at least 300 pixels on the short side.'**
  String get maintenanceImageDimensionsError;

  /// No description provided for @maintenanceImageReadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to read the image. Please select another photo.'**
  String get maintenanceImageReadError;

  /// No description provided for @maintenanceCheckReportError.
  ///
  /// In en, this message translates to:
  /// **'Please check the report details and try again.'**
  String get maintenanceCheckReportError;

  /// No description provided for @maintenanceCorrectFieldsError.
  ///
  /// In en, this message translates to:
  /// **'Please correct the following: {details}'**
  String maintenanceCorrectFieldsError(String details);

  /// No description provided for @maintenancePhotoTooLargeError.
  ///
  /// In en, this message translates to:
  /// **'The photo is too large. Please choose a photo under 5 MB.'**
  String get maintenancePhotoTooLargeError;

  /// No description provided for @maintenancePhotoTypeError.
  ///
  /// In en, this message translates to:
  /// **'The photo must be a JPEG or PNG image.'**
  String get maintenancePhotoTypeError;

  /// No description provided for @maintenanceTooManyRequestsError.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait a moment and try again.'**
  String get maintenanceTooManyRequestsError;

  /// No description provided for @maintenanceServerError.
  ///
  /// In en, this message translates to:
  /// **'The server could not process the report. Please try again.'**
  String get maintenanceServerError;

  /// No description provided for @maintenanceRequestTimeoutError.
  ///
  /// In en, this message translates to:
  /// **'The request timed out. Check your connection and try again.'**
  String get maintenanceRequestTimeoutError;

  /// No description provided for @maintenanceNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Network unavailable. Check your connection and try again.'**
  String get maintenanceNetworkError;

  /// No description provided for @maintenanceSubmitError.
  ///
  /// In en, this message translates to:
  /// **'The report could not be submitted. Please try again.'**
  String get maintenanceSubmitError;

  /// No description provided for @maintenanceCouldNotSubmit.
  ///
  /// In en, this message translates to:
  /// **'Could not submit report'**
  String get maintenanceCouldNotSubmit;

  /// No description provided for @maintenanceOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get maintenanceOk;

  /// No description provided for @maintenanceReportSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Report submitted'**
  String get maintenanceReportSubmitted;

  /// No description provided for @maintenanceReportSaved.
  ///
  /// In en, this message translates to:
  /// **'Your maintenance report has been saved successfully.'**
  String get maintenanceReportSaved;

  /// No description provided for @maintenanceStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get maintenanceStatus;

  /// No description provided for @maintenanceCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get maintenanceCategory;

  /// No description provided for @maintenancePriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get maintenancePriority;

  /// No description provided for @maintenanceUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get maintenanceUnderReview;

  /// No description provided for @maintenanceAiConfidence.
  ///
  /// In en, this message translates to:
  /// **'AI confidence'**
  String get maintenanceAiConfidence;

  /// No description provided for @maintenanceReviewNotice.
  ///
  /// In en, this message translates to:
  /// **'Your report is saved and its AI assessment is under review.'**
  String get maintenanceReviewNotice;

  /// No description provided for @maintenanceDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get maintenanceDone;

  /// No description provided for @maintenanceReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get maintenanceReference;

  /// No description provided for @maintenanceRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get maintenanceRetry;

  /// No description provided for @latestAnnouncementUpdates.
  ///
  /// In en, this message translates to:
  /// **'Latest updates from your condominium'**
  String get latestAnnouncementUpdates;

  /// No description provided for @pinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get pinned;

  /// No description provided for @urgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get urgent;

  /// No description provided for @announcementSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get announcementSummary;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @noAnnouncementsTitle.
  ///
  /// In en, this message translates to:
  /// **'No announcements yet'**
  String get noAnnouncementsTitle;

  /// No description provided for @noAnnouncementsMessage.
  ///
  /// In en, this message translates to:
  /// **'New condominium announcements will appear here.'**
  String get noAnnouncementsMessage;

  /// No description provided for @announcementsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load announcements'**
  String get announcementsLoadError;

  /// No description provided for @announcementDetails.
  ///
  /// In en, this message translates to:
  /// **'Announcement Details'**
  String get announcementDetails;

  /// No description provided for @emergencyAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Emergency announcement'**
  String get emergencyAnnouncement;

  /// No description provided for @announcementFallbackNotice.
  ///
  /// In en, this message translates to:
  /// **'This announcement is displayed in a fallback language.'**
  String get announcementFallbackNotice;

  /// No description provided for @announcementDateAt.
  ///
  /// In en, this message translates to:
  /// **'at'**
  String get announcementDateAt;

  /// No description provided for @announcementTypeGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get announcementTypeGeneral;

  /// No description provided for @announcementTypeEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get announcementTypeEmergency;

  /// No description provided for @announcementTypeMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get announcementTypeMaintenance;

  /// No description provided for @announcementTypePayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get announcementTypePayment;

  /// No description provided for @announcementTypeMeeting.
  ///
  /// In en, this message translates to:
  /// **'Meeting'**
  String get announcementTypeMeeting;

  /// No description provided for @announcementTypeEvent.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get announcementTypeEvent;

  /// No description provided for @announcementTypeSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get announcementTypeSecurity;

  /// No description provided for @announcementTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get announcementTypeOther;

  /// No description provided for @maintenanceStatusReported.
  ///
  /// In en, this message translates to:
  /// **'Reported'**
  String get maintenanceStatusReported;

  /// No description provided for @maintenanceCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get maintenanceCategoryOther;

  /// No description provided for @maintenancePriorityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get maintenancePriorityMedium;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navPay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get navPay;

  /// No description provided for @navEqub.
  ///
  /// In en, this message translates to:
  /// **'Equb'**
  String get navEqub;

  /// No description provided for @navIddir.
  ///
  /// In en, this message translates to:
  /// **'Iddir'**
  String get navIddir;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @lostFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Lost & Found'**
  String get lostFoundTitle;

  /// No description provided for @lostFoundDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Item Details'**
  String get lostFoundDetailTitle;

  /// No description provided for @lostFoundNew.
  ///
  /// In en, this message translates to:
  /// **'New Item'**
  String get lostFoundNew;

  /// No description provided for @lostFoundLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load Lost & Found items.'**
  String get lostFoundLoadError;

  /// No description provided for @noLostFoundItems.
  ///
  /// In en, this message translates to:
  /// **'No Lost & Found items yet.'**
  String get noLostFoundItems;

  /// No description provided for @lostFoundCreated.
  ///
  /// In en, this message translates to:
  /// **'Item posted successfully.'**
  String get lostFoundCreated;

  /// No description provided for @lostFoundClaim.
  ///
  /// In en, this message translates to:
  /// **'Claim / Chat'**
  String get lostFoundClaim;

  /// No description provided for @lostFoundClaimStarted.
  ///
  /// In en, this message translates to:
  /// **'Claim started.'**
  String get lostFoundClaimStarted;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @maintenanceReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Reports'**
  String get maintenanceReportsTitle;

  /// No description provided for @maintenanceNewReport.
  ///
  /// In en, this message translates to:
  /// **'New Report'**
  String get maintenanceNewReport;

  /// No description provided for @maintenanceLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load maintenance reports.'**
  String get maintenanceLoadError;

  /// No description provided for @maintenanceNoReports.
  ///
  /// In en, this message translates to:
  /// **'No maintenance reports yet.'**
  String get maintenanceNoReports;

  /// No description provided for @maintenanceNoReportsHint.
  ///
  /// In en, this message translates to:
  /// **'Your submitted reports will appear here.'**
  String get maintenanceNoReportsHint;

  /// No description provided for @maintenanceStatusAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get maintenanceStatusAssigned;

  /// No description provided for @maintenanceStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get maintenanceStatusInProgress;

  /// No description provided for @maintenanceStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get maintenanceStatusResolved;

  /// No description provided for @maintenanceStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get maintenanceStatusClosed;

  /// No description provided for @maintenancePriorityUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get maintenancePriorityUrgent;

  /// No description provided for @maintenancePriorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get maintenancePriorityHigh;

  /// No description provided for @maintenancePriorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get maintenancePriorityLow;

  /// No description provided for @maintenanceCategoryPlumbing.
  ///
  /// In en, this message translates to:
  /// **'Plumbing'**
  String get maintenanceCategoryPlumbing;

  /// No description provided for @maintenanceCategoryElectrical.
  ///
  /// In en, this message translates to:
  /// **'Electrical'**
  String get maintenanceCategoryElectrical;

  /// No description provided for @maintenanceCategoryCleaning.
  ///
  /// In en, this message translates to:
  /// **'Cleaning'**
  String get maintenanceCategoryCleaning;

  /// No description provided for @maintenanceCategorySecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get maintenanceCategorySecurity;

  /// No description provided for @maintenanceCategoryStructural.
  ///
  /// In en, this message translates to:
  /// **'Structural'**
  String get maintenanceCategoryStructural;

  /// No description provided for @maintenanceCategoryElevator.
  ///
  /// In en, this message translates to:
  /// **'Elevator'**
  String get maintenanceCategoryElevator;

  /// No description provided for @maintenanceCategoryNoise.
  ///
  /// In en, this message translates to:
  /// **'Noise'**
  String get maintenanceCategoryNoise;

  /// No description provided for @maintenanceSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get maintenanceSubmitted;

  /// No description provided for @lostFoundTypeLost.
  ///
  /// In en, this message translates to:
  /// **'LOST'**
  String get lostFoundTypeLost;

  /// No description provided for @lostFoundTypeFound.
  ///
  /// In en, this message translates to:
  /// **'FOUND'**
  String get lostFoundTypeFound;

  /// No description provided for @lostFoundCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get lostFoundCategory;

  /// No description provided for @lostFoundCategoryElectronics.
  ///
  /// In en, this message translates to:
  /// **'Electronics'**
  String get lostFoundCategoryElectronics;

  /// No description provided for @lostFoundCategoryDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get lostFoundCategoryDocuments;

  /// No description provided for @lostFoundCategoryKeys.
  ///
  /// In en, this message translates to:
  /// **'Keys'**
  String get lostFoundCategoryKeys;

  /// No description provided for @lostFoundCategoryClothing.
  ///
  /// In en, this message translates to:
  /// **'Clothing'**
  String get lostFoundCategoryClothing;

  /// No description provided for @lostFoundCategoryJewelry.
  ///
  /// In en, this message translates to:
  /// **'Jewelry'**
  String get lostFoundCategoryJewelry;

  /// No description provided for @lostFoundCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get lostFoundCategoryOther;

  /// No description provided for @lostFoundFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get lostFoundFieldTitle;

  /// No description provided for @lostFoundFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get lostFoundFieldDescription;

  /// No description provided for @lostFoundFieldLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get lostFoundFieldLocation;

  /// No description provided for @lostFoundDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date lost/found'**
  String get lostFoundDateLabel;

  /// No description provided for @lostFoundLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get lostFoundLocationLabel;

  /// No description provided for @lostFoundReportedByLabel.
  ///
  /// In en, this message translates to:
  /// **'Reported by'**
  String get lostFoundReportedByLabel;

  /// No description provided for @lostFoundStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get lostFoundStatusOpen;

  /// No description provided for @lostFoundStatusMatched.
  ///
  /// In en, this message translates to:
  /// **'Matched'**
  String get lostFoundStatusMatched;

  /// No description provided for @lostFoundStatusClaimed.
  ///
  /// In en, this message translates to:
  /// **'Claimed'**
  String get lostFoundStatusClaimed;

  /// No description provided for @lostFoundStatusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get lostFoundStatusArchived;

  /// No description provided for @lostFoundMessageReporter.
  ///
  /// In en, this message translates to:
  /// **'Message reporter'**
  String get lostFoundMessageReporter;

  /// No description provided for @lostFoundClaimAndMessage.
  ///
  /// In en, this message translates to:
  /// **'Claim and message'**
  String get lostFoundClaimAndMessage;

  /// No description provided for @lostFoundOpenConversation.
  ///
  /// In en, this message translates to:
  /// **'Open conversation'**
  String get lostFoundOpenConversation;

  /// No description provided for @lostFoundChatTitle.
  ///
  /// In en, this message translates to:
  /// **'Lost & Found Chat'**
  String get lostFoundChatTitle;

  /// No description provided for @lostFoundChatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Condominium community'**
  String get lostFoundChatSubtitle;

  /// No description provided for @lostFoundChatLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load messages.'**
  String get lostFoundChatLoadError;

  /// No description provided for @lostFoundChatEmpty.
  ///
  /// In en, this message translates to:
  /// **'No messages yet.\nStart a conversation!'**
  String get lostFoundChatEmpty;

  /// No description provided for @lostFoundChatReplyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String lostFoundChatReplyingTo(String name);

  /// No description provided for @lostFoundChatWriteMessage.
  ///
  /// In en, this message translates to:
  /// **'Write a message...'**
  String get lostFoundChatWriteMessage;

  /// No description provided for @lostFoundChatSendError.
  ///
  /// In en, this message translates to:
  /// **'Could not send message.'**
  String get lostFoundChatSendError;

  /// No description provided for @lostFoundChatYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get lostFoundChatYou;

  /// No description provided for @lostFoundChatUnknownResident.
  ///
  /// In en, this message translates to:
  /// **'Unknown resident'**
  String get lostFoundChatUnknownResident;

  /// No description provided for @lostFoundChatGeneral.
  ///
  /// In en, this message translates to:
  /// **'GENERAL CHAT'**
  String get lostFoundChatGeneral;

  /// No description provided for @lostFoundChatFoundItem.
  ///
  /// In en, this message translates to:
  /// **'FOUND ITEM'**
  String get lostFoundChatFoundItem;

  /// No description provided for @lostFoundChatLostItem.
  ///
  /// In en, this message translates to:
  /// **'LOST ITEM'**
  String get lostFoundChatLostItem;

  /// No description provided for @lostFoundChatRelatedUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Related post unavailable'**
  String get lostFoundChatRelatedUnavailable;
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
      <String>['am', 'en', 'om'].contains(locale.languageCode);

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
    case 'om':
      return AppLocalizationsOm();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
