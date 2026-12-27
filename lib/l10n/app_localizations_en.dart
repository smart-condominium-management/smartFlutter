// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Bete';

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
  String errValidationFields(String fields) {
    return 'Please check these fields: $fields';
  }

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
  String get errAmountExceedsBalance =>
      'The payment amount exceeds your outstanding balance.';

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

  @override
  String get homeTitle => 'Resident Dashboard';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get outstandingBalance => 'Outstanding Balance';

  @override
  String get treasuryAccount => 'Treasury Account';

  @override
  String get bankName => 'Bank';

  @override
  String get accountNumber => 'Account Number';

  @override
  String get accountName => 'Account Name';

  @override
  String get openCharges => 'Open Charges';

  @override
  String get noOpenCharges => 'You have no open charges.';

  @override
  String get chargeType => 'Charge Type';

  @override
  String get period => 'Period';

  @override
  String get amount => 'Amount';

  @override
  String get paidAmount => 'Paid Amount';

  @override
  String get paymentStatus => 'Status';

  @override
  String get retry => 'Try Again';

  @override
  String get guardFee => 'Guard Fee';

  @override
  String get serviceCharge => 'Service Charge';

  @override
  String get iddirDue => 'Iddir Due';

  @override
  String get paymentHistoryTitle => 'Payment History';

  @override
  String get allPayments => 'All';

  @override
  String get pending => 'Pending';

  @override
  String get approved => 'Approved';

  @override
  String get rejected => 'Rejected';

  @override
  String get paymentReference => 'Reference';

  @override
  String get paymentMethod => 'Method';

  @override
  String get paymentDate => 'Date';

  @override
  String get noPayments => 'No payments found.';

  @override
  String get paymentHistoryError => 'Could not load payment history.';

  @override
  String get paymentSubmissionTitle => 'Submit Payment';

  @override
  String get paymentReferenceHint => 'Enter your payment reference number';

  @override
  String get paymentAmountHint => 'Enter a valid amount greater than zero';

  @override
  String get selectPaymentMethod => 'Select payment method';

  @override
  String get submitPayment => 'Submit Payment';

  @override
  String get paymentSubmitted => 'Payment submitted successfully. Status';

  @override
  String get paymentSubmissionError =>
      'Payment submission failed. Please try again.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsError => 'Could not load notifications.';

  @override
  String get noNotifications => 'No notifications yet.';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get regCondoCode => 'Condominium code';

  @override
  String get regCondoCodeRequired => 'Please enter the condominium code.';

  @override
  String get regUnit => 'Unit';

  @override
  String get regSelectUnitError => 'Please select your unit.';

  @override
  String get regFullName => 'Full name';

  @override
  String get regFullNameRequired => 'Please enter your full name.';

  @override
  String get regPasswordTooShort => 'Password must be at least 8 characters.';

  @override
  String get regFaydaId => 'Fayda ID';

  @override
  String get regFaydaRequired => 'Please enter your Fayda ID.';

  @override
  String get regEmailOptional => 'Email (optional)';

  @override
  String get regIdUploadTitle => 'Upload ID photos';

  @override
  String get regFrontId => 'Front of ID';

  @override
  String get regBackId => 'Back of ID';

  @override
  String get regUploadIdError => 'Please upload both ID photos.';

  @override
  String get regSuccessTitle => 'Registration submitted';

  @override
  String get regSuccessBody =>
      'Your account is pending committee verification.';

  @override
  String get equbTitle => 'Equb';

  @override
  String get equbDetailTitle => 'Equb Details';

  @override
  String get equbLoadError => 'Could not load Equb list.';

  @override
  String get noEqubs => 'No Equb groups yet.';

  @override
  String get equbStatusLabel => 'Status';

  @override
  String get equbJoinRequest => 'Request to Join';

  @override
  String get equbJoinRequested => 'Join request sent.';

  @override
  String get equbRoundsTitle => 'Rounds';

  @override
  String get equbRoundsError => 'Could not load rounds.';

  @override
  String get noEqubRounds => 'No rounds yet.';

  @override
  String get iddirTitle => 'Iddir';

  @override
  String get iddirDetailTitle => 'Iddir Details';

  @override
  String get iddirLoadError => 'Could not load Iddir list.';

  @override
  String get noIddirs => 'No Iddir groups yet.';

  @override
  String get iddirMonthlyDue => 'Monthly Due';

  @override
  String get iddirMembers => 'Members';

  @override
  String get iddirMyStatus => 'My status';

  @override
  String get iddirJoinRequested => 'Join request sent.';

  @override
  String get iddirClaimsTitle => 'Claims';

  @override
  String get iddirClaimsError => 'Could not load claims.';

  @override
  String get noIddirClaims => 'No claims yet.';

  @override
  String get announcements => 'Announcements';

  @override
  String get maintenanceTitle => 'Maintenance';

  @override
  String get maintenanceReportTitle => 'Report a Maintenance Problem';

  @override
  String get maintenanceDescribeProblem => 'Describe the problem';

  @override
  String get maintenanceDescriptionHelp =>
      'Provide details and a photo so the maintenance team can assess the issue.';

  @override
  String get maintenanceReportTitleLabel => 'Report title';

  @override
  String get maintenanceTitleHint => 'Example: Leaking pipe';

  @override
  String get maintenanceTitleMinError =>
      'Title must contain at least 3 characters.';

  @override
  String get maintenanceTitleMaxError => 'Title cannot exceed 100 characters.';

  @override
  String get maintenanceDescriptionLabel => 'Description';

  @override
  String get maintenanceDescriptionHint => 'Explain what happened and where...';

  @override
  String get maintenanceDescriptionMinError =>
      'Description must contain at least 5 characters.';

  @override
  String get maintenanceDescriptionMaxError =>
      'Description cannot exceed 1000 characters.';

  @override
  String get maintenanceOriginalLanguage => 'Original language';

  @override
  String get maintenanceAmharic => 'Amharic';

  @override
  String get maintenanceOromo => 'Afaan Oromo';

  @override
  String get maintenanceEnglish => 'English';

  @override
  String get maintenanceProblemPhoto => 'Problem photo';

  @override
  String get maintenancePhotoHelp =>
      'A clear JPEG or PNG photo is required. Maximum size: 5 MB.';

  @override
  String get maintenanceTakePhoto => 'Take a photo';

  @override
  String get maintenanceChooseGallery => 'Choose from gallery';

  @override
  String get maintenanceRemovePhoto => 'Remove photo';

  @override
  String get maintenanceSelectPhoto => 'Select a photo';

  @override
  String get maintenanceSubmitReport => 'Submit report';

  @override
  String get maintenanceSubmitting => 'Submitting...';

  @override
  String get maintenancePhotoRequired =>
      'Please select a photo of the problem.';

  @override
  String get maintenanceImageSelectError =>
      'Unable to select or process the image. Please try again.';

  @override
  String get maintenanceImageFormatError =>
      'Only JPEG and PNG images are supported.';

  @override
  String get maintenanceImageSizeError => 'Image size must not exceed 5 MB.';

  @override
  String get maintenanceImageInvalidError =>
      'The selected file is not a valid JPEG or PNG image.';

  @override
  String get maintenanceImageDimensionsError =>
      'Image dimensions must be at least 300 pixels on the short side.';

  @override
  String get maintenanceImageReadError =>
      'Unable to read the image. Please select another photo.';

  @override
  String get maintenanceCheckReportError =>
      'Please check the report details and try again.';

  @override
  String maintenanceCorrectFieldsError(String details) {
    return 'Please correct the following: $details';
  }

  @override
  String get maintenancePhotoTooLargeError =>
      'The photo is too large. Please choose a photo under 5 MB.';

  @override
  String get maintenancePhotoTypeError =>
      'The photo must be a JPEG or PNG image.';

  @override
  String get maintenanceTooManyRequestsError =>
      'Too many requests. Please wait a moment and try again.';

  @override
  String get maintenanceServerError =>
      'The server could not process the report. Please try again.';

  @override
  String get maintenanceRequestTimeoutError =>
      'The request timed out. Check your connection and try again.';

  @override
  String get maintenanceNetworkError =>
      'Network unavailable. Check your connection and try again.';

  @override
  String get maintenanceSubmitError =>
      'The report could not be submitted. Please try again.';

  @override
  String get maintenanceCouldNotSubmit => 'Could not submit report';

  @override
  String get maintenanceOk => 'OK';

  @override
  String get maintenanceReportSubmitted => 'Report submitted';

  @override
  String get maintenanceReportSaved =>
      'Your maintenance report has been saved successfully.';

  @override
  String get maintenanceStatus => 'Status';

  @override
  String get maintenanceCategory => 'Category';

  @override
  String get maintenancePriority => 'Priority';

  @override
  String get maintenanceUnderReview => 'Under review';

  @override
  String get maintenanceAiConfidence => 'AI confidence';

  @override
  String get maintenanceReviewNotice =>
      'Your report is saved and its AI assessment is under review.';

  @override
  String get maintenanceDone => 'Done';

  @override
  String get maintenanceReference => 'Reference';

  @override
  String get maintenanceRetry => 'Retry';

  @override
  String get latestAnnouncementUpdates =>
      'Latest updates from your condominium';

  @override
  String get pinned => 'Pinned';

  @override
  String get urgent => 'Urgent';

  @override
  String get announcementSummary => 'Summary';

  @override
  String get readMore => 'Read more';

  @override
  String get noAnnouncementsTitle => 'No announcements yet';

  @override
  String get noAnnouncementsMessage =>
      'New condominium announcements will appear here.';

  @override
  String get announcementsLoadError => 'Unable to load announcements';

  @override
  String get announcementDetails => 'Announcement Details';

  @override
  String get emergencyAnnouncement => 'Emergency announcement';

  @override
  String get announcementFallbackNotice =>
      'This announcement is displayed in a fallback language.';

  @override
  String get announcementDateAt => 'at';

  @override
  String get announcementTypeGeneral => 'General';

  @override
  String get announcementTypeEmergency => 'Emergency';

  @override
  String get announcementTypeMaintenance => 'Maintenance';

  @override
  String get announcementTypePayment => 'Payment';

  @override
  String get announcementTypeMeeting => 'Meeting';

  @override
  String get announcementTypeEvent => 'Event';

  @override
  String get announcementTypeSecurity => 'Security';

  @override
  String get announcementTypeOther => 'Other';

  @override
  String get maintenanceStatusReported => 'Reported';

  @override
  String get maintenanceCategoryOther => 'Other';

  @override
  String get maintenancePriorityMedium => 'Medium';

  @override
  String get navHome => 'Home';

  @override
  String get navPay => 'Pay';

  @override
  String get navEqub => 'Equb';

  @override
  String get navIddir => 'Iddir';

  @override
  String get navMore => 'More';

  @override
  String get lostFoundTitle => 'Lost & Found';

  @override
  String get lostFoundDetailTitle => 'Item Details';

  @override
  String get lostFoundNew => 'New Item';

  @override
  String get lostFoundLoadError => 'Could not load Lost & Found items.';

  @override
  String get noLostFoundItems => 'No Lost & Found items yet.';

  @override
  String get lostFoundCreated => 'Item posted successfully.';

  @override
  String get lostFoundClaim => 'Claim / Chat';

  @override
  String get lostFoundClaimStarted => 'Claim started.';

  @override
  String get required => 'Required';

  @override
  String get maintenanceReportsTitle => 'Maintenance Reports';

  @override
  String get maintenanceNewReport => 'New Report';

  @override
  String get maintenanceLoadError => 'Unable to load maintenance reports.';

  @override
  String get maintenanceNoReports => 'No maintenance reports yet.';

  @override
  String get maintenanceNoReportsHint =>
      'Your submitted reports will appear here.';

  @override
  String get maintenanceStatusAssigned => 'Assigned';

  @override
  String get maintenanceStatusInProgress => 'In progress';

  @override
  String get maintenanceStatusResolved => 'Resolved';

  @override
  String get maintenanceStatusClosed => 'Closed';

  @override
  String get maintenancePriorityUrgent => 'Urgent';

  @override
  String get maintenancePriorityHigh => 'High';

  @override
  String get maintenancePriorityLow => 'Low';

  @override
  String get maintenanceCategoryPlumbing => 'Plumbing';

  @override
  String get maintenanceCategoryElectrical => 'Electrical';

  @override
  String get maintenanceCategoryCleaning => 'Cleaning';

  @override
  String get maintenanceCategorySecurity => 'Security';

  @override
  String get maintenanceCategoryStructural => 'Structural';

  @override
  String get maintenanceCategoryElevator => 'Elevator';

  @override
  String get maintenanceCategoryNoise => 'Noise';

  @override
  String get maintenanceSubmitted => 'Submitted';

  @override
  String get lostFoundTypeLost => 'LOST';

  @override
  String get lostFoundTypeFound => 'FOUND';

  @override
  String get lostFoundCategory => 'Category';

  @override
  String get lostFoundCategoryElectronics => 'Electronics';

  @override
  String get lostFoundCategoryDocuments => 'Documents';

  @override
  String get lostFoundCategoryKeys => 'Keys';

  @override
  String get lostFoundCategoryClothing => 'Clothing';

  @override
  String get lostFoundCategoryJewelry => 'Jewelry';

  @override
  String get lostFoundCategoryOther => 'Other';

  @override
  String get lostFoundFieldTitle => 'Title';

  @override
  String get lostFoundFieldDescription => 'Description';

  @override
  String get lostFoundFieldLocation => 'Location';

  @override
  String get lostFoundDateLabel => 'Date lost/found';

  @override
  String get lostFoundLocationLabel => 'Location';

  @override
  String get lostFoundReportedByLabel => 'Reported by';

  @override
  String get lostFoundStatusOpen => 'Open';

  @override
  String get lostFoundStatusMatched => 'Matched';

  @override
  String get lostFoundStatusClaimed => 'Claimed';

  @override
  String get lostFoundStatusArchived => 'Archived';

  @override
  String get lostFoundMessageReporter => 'Message reporter';

  @override
  String get lostFoundClaimAndMessage => 'Claim and message';

  @override
  String get lostFoundOpenConversation => 'Open conversation';

  @override
  String get lostFoundChatTitle => 'Lost & Found Chat';

  @override
  String get lostFoundChatSubtitle => 'Condominium community';

  @override
  String get lostFoundChatLoadError => 'Could not load messages.';

  @override
  String get lostFoundChatEmpty => 'No messages yet.\nStart a conversation!';

  @override
  String lostFoundChatReplyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get lostFoundChatWriteMessage => 'Write a message...';

  @override
  String get lostFoundChatSendError => 'Could not send message.';

  @override
  String get lostFoundChatYou => 'You';

  @override
  String get lostFoundChatUnknownResident => 'Unknown resident';

  @override
  String get lostFoundChatGeneral => 'GENERAL CHAT';

  @override
  String get lostFoundChatFoundItem => 'FOUND ITEM';

  @override
  String get lostFoundChatLostItem => 'LOST ITEM';

  @override
  String get lostFoundChatRelatedUnavailable => 'Related post unavailable';
}
