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
  /// **'Smart Condominium'**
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
