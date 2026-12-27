// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appName => 'ቤቴ';

  @override
  String get welcome => 'እንኳን ደህና መጡ';

  @override
  String get login => 'ግባ';

  @override
  String get register => 'ተመዝገብ';

  @override
  String get language => 'ቋንቋ';

  @override
  String get continueLabel => 'ቀጥል';

  @override
  String get cancel => 'ሰርዝ';

  @override
  String get save => 'አስቀምጥ';

  @override
  String get loading => 'በመጫን ላይ...';

  @override
  String get error => 'ስህተት';

  @override
  String get theme => 'ገጽታ';

  @override
  String get foundationReady => 'የመተግበሪያው መሠረት ዝግጁ ነው።';

  @override
  String get errValidation => 'እባክዎ የተመለከቱትን መስኮች ያረጋግጡ።';

  @override
  String errValidationFields(String fields) {
    return 'እባክዎ እነዚህን መስኮች ያረጋግጡ፦ $fields';
  }

  @override
  String get errCondoCodeInvalid => 'የኮንዶሚኒየም ኮዱ አልተገኘም። እባክዎ ኮሚቴውን ያረጋግጡ።';

  @override
  String get errInvalidCredentials => 'ስልክ ቁጥር ወይም የይለፍ ቃል ተሳስቷል።';

  @override
  String get errUnauthorized => 'ክፍለ ጊዜዎ አብቅቷል። እባክዎ እንደገና ይግቡ።';

  @override
  String get errTokenExpired => 'ክፍለ ጊዜዎ አልቋል። በማደስ ላይ...';

  @override
  String get errRoleNotAllowed => 'ይህ መለያ በዚህ መተግበሪያ መጠቀም አይችልም።';

  @override
  String get errAccountNotVerified => 'የኮሚቴ ማረጋገጫ በመጠበቅ ላይ ነው።';

  @override
  String get errAccountSuspended => 'መለያዎ ታግዷል። እባክዎ ኮሚቴውን ያነጋግሩ።';

  @override
  String get errPasswordChangeRequired =>
      'ከመቀጠልዎ በፊት ጊዜያዊ የይለፍ ቃልዎን መቀየር አለብዎት።';

  @override
  String get errForbidden => 'ይህን ተግባር ለመፈጸም አልተፈቀደልዎትም።';

  @override
  String get errNotFound => 'አልተገኘም።';

  @override
  String get errDuplicateReference =>
      'ይህ የክፍያ ማጣቀሻ ቀደም ብሎ ጥቅም ላይ ውሏል። እባክዎ ያረጋግጡ።';

  @override
  String get errAmountExceedsBalance => 'የክፍያው መጠን ካለዎት ቀሪ ሂሳብ በላይ ነው።';

  @override
  String get errPhoneAlreadyRegistered =>
      'ይህ ስልክ ቁጥር ቀደም ብሎ ተመዝግቧል። ለመግባት ይሞክሩ።';

  @override
  String get errFaydaAlreadyRegistered =>
      'ይህ የፋይዳ ቁጥር ቀደም ብሎ ተመዝግቧል። ኮሚቴውን ያነጋግሩ።';

  @override
  String get errInvalidState => 'ይህ ተግባር አሁን ላለው ሁኔታ አይፈቀድም። እባክዎ ያድሱ።';

  @override
  String get errEqubMinMembers => 'ለመጀመር በቂ የጸደቁ አባላት የሉም።';

  @override
  String get errAlreadyProcessed => 'ይህ ተግባር ቀደም ብሎ ተፈጽሟል።';

  @override
  String get errPayloadTooLarge => 'ፋይሉ ከ5 ሜጋባይት ይበልጣል። እባክዎ አነስተኛ ፎቶ ይምረጡ።';

  @override
  String get errUnsupportedMediaType =>
      'ያልተደገፈ የፋይል ዓይነት። እባክዎ JPEG ወይም PNG ይምረጡ።';

  @override
  String get errRateLimited => 'በጣም ብዙ ጥያቄዎች ተልከዋል። እባክዎ ትንሽ ቆይተው ይሞክሩ።';

  @override
  String get errInternal => 'ችግር ተፈጥሯል። እባክዎ እንደገና ይሞክሩ።';

  @override
  String get errNetwork => 'የኔትወርክ ግንኙነት ችግር። እባክዎ ኢንተርኔትዎን ያረጋግጡ።';

  @override
  String get errTimeout => 'ጥያቄው ጊዜው አልፏል። እባክዎ እንደገና ይሞክሩ።';

  @override
  String get errCancelled => 'ጥያቄው ተሰርዟል።';

  @override
  String get errConfiguration => 'የመተግበሪያው API ማዋቀር አልተሟላም።';

  @override
  String get errUnknown => 'ያልተጠበቀ ስህተት ተፈጥሯል። እባክዎ እንደገና ይሞክሩ።';

  @override
  String get phoneNumber => 'ስልክ ቁጥር';

  @override
  String get phoneHint => '+2519XXXXXXXX';

  @override
  String get phoneRequiredError => 'እባክዎ ስልክ ቁጥርዎን ያስገቡ።';

  @override
  String get phoneFormatError =>
      'ትክክለኛ የኢትዮጵያ ስልክ ቁጥር ያስገቡ (+2519... ወይም +2517...)።';

  @override
  String get password => 'የይለፍ ቃል';

  @override
  String get passwordRequiredError => 'እባክዎ የይለፍ ቃልዎን ያስገቡ።';

  @override
  String get showPassword => 'የይለፍ ቃል አሳይ';

  @override
  String get hidePassword => 'የይለፍ ቃል ደብቅ';

  @override
  String get logout => 'ውጣ';

  @override
  String get changePasswordTitle => 'የይለፍ ቃል ቀይር';

  @override
  String get changePasswordSubtitle =>
      'የነዋሪ አገልግሎቶችን ከመጠቀምዎ በፊት እባክዎ አዲስ የይለፍ ቃል ያዘጋጁ።';

  @override
  String get currentPassword => 'የአሁኑ የይለፍ ቃል';

  @override
  String get newPassword => 'አዲስ የይለፍ ቃል';

  @override
  String get confirmNewPassword => 'አዲሱን የይለፍ ቃል ያረጋግጡ';

  @override
  String get passwordsDoNotMatch => 'የይለፍ ቃሎች አይመሳሰሉም።';

  @override
  String get backToLogin => 'ወደ መግቢያ ተመለስ';

  @override
  String get pendingVerificationTitle => 'መለያው ማረጋገጫ በመጠበቅ ላይ ነው';

  @override
  String get accountSuspendedTitle => 'መለያው ታግዷል';

  @override
  String get checkingSession => 'ክፍለ ጊዜዎን በማረጋገጥ ላይ...';

  @override
  String get residentProfileTitle => 'የነዋሪ መረጃ';

  @override
  String get condominiumLabel => 'ኮንዶሚኒየም';

  @override
  String get unitLabel => 'ቤት';

  @override
  String get homeTitle => 'የነዋሪ ዳሽቦርድ';

  @override
  String get welcomeBack => 'እንኳን በደህና ተመለሱ';

  @override
  String get outstandingBalance => 'ያልተከፈለ ቀሪ ሂሳብ';

  @override
  String get treasuryAccount => 'የገንዘብ ሂሳብ';

  @override
  String get bankName => 'የባንክ ስም';

  @override
  String get accountNumber => 'የሂሳብ ቁጥር';

  @override
  String get accountName => 'የሂሳብ ስም';

  @override
  String get openCharges => 'ያልተከፈሉ ክፍያዎች';

  @override
  String get noOpenCharges => 'ያልተከፈሉ ክፍያዎች የሉዎትም።';

  @override
  String get chargeType => 'የክፍያ አይነት';

  @override
  String get period => 'ወቅት';

  @override
  String get amount => 'መጠን';

  @override
  String get paidAmount => 'የተከፈለ መጠን';

  @override
  String get paymentStatus => 'ሁኔታ';

  @override
  String get retry => 'እንደገና ይሞክሩ';

  @override
  String get guardFee => 'የጥበቃ ክፍያ';

  @override
  String get serviceCharge => 'የአገልግሎት ክፍያ';

  @override
  String get iddirDue => 'የእድር መዋጮ';

  @override
  String get paymentHistoryTitle => 'የክፍያ ታሪክ';

  @override
  String get allPayments => 'ሁሉም';

  @override
  String get pending => 'በመጠባበቅ ላይ';

  @override
  String get approved => 'ጸድቋል';

  @override
  String get rejected => 'ውድቅ ተደርጓል';

  @override
  String get paymentReference => 'የማጣቀሻ ቁጥር';

  @override
  String get paymentMethod => 'ዘዴ';

  @override
  String get paymentDate => 'ቀን';

  @override
  String get noPayments => 'ምንም ክፍያ አልተገኘም።';

  @override
  String get paymentHistoryError => 'የክፍያ ታሪክን መጫን አልተቻለም።';

  @override
  String get paymentSubmissionTitle => 'ክፍያ ያስገቡ';

  @override
  String get paymentReferenceHint => 'የክፍያ ማጣቀሻ ቁጥርዎን ያስገቡ';

  @override
  String get paymentAmountHint => 'ከዜሮ በላይ የሆነ ትክክለኛ መጠን ያስገቡ';

  @override
  String get selectPaymentMethod => 'የክፍያ ዘዴ ይምረጡ';

  @override
  String get submitPayment => 'ክፍያ ያስገቡ';

  @override
  String get paymentSubmitted => 'ክፍያው በተሳካ ሁኔታ ተልኳል። ሁኔታ';

  @override
  String get paymentSubmissionError => 'ክፍያውን ማስገባት አልተሳካም። እንደገና ይሞክሩ።';

  @override
  String get notificationsTitle => 'ማስታወሻዎች';

  @override
  String get notificationsError => 'ማስታወሻዎችን መጫን አልተቻለም።';

  @override
  String get noNotifications => 'እስካሁን ማስታወሻ የለም።';

  @override
  String get markAllRead => 'ሁሉንም እንደተነበበ ምልክት አድርግ';

  @override
  String get regCondoCode => 'የኮንዶሚኒየም ኮድ';

  @override
  String get regCondoCodeRequired => 'እባክዎ የኮንዶሚኒየም ኮድ ያስገቡ።';

  @override
  String get regUnit => 'ቤት';

  @override
  String get regSelectUnitError => 'እባክዎ ቤትዎን ይምረጡ።';

  @override
  String get regFullName => 'ሙሉ ስም';

  @override
  String get regFullNameRequired => 'እባክዎ ሙሉ ስምዎን ያስገቡ።';

  @override
  String get regPasswordTooShort => 'የይለፍ ቃሉ ቢያንስ 8 ቁምፊ መሆን አለበት።';

  @override
  String get regFaydaId => 'የፋይዳ ቁጥር';

  @override
  String get regFaydaRequired => 'እባክዎ የፋይዳ ቁጥርዎን ያስገቡ።';

  @override
  String get regEmailOptional => 'ኢሜይል (አማራጭ)';

  @override
  String get regIdUploadTitle => 'የመታወቂያ ፎቶዎችን ይላኩ';

  @override
  String get regFrontId => 'የመታወቂያ ፊት';

  @override
  String get regBackId => 'የመታወቂያ ጀርባ';

  @override
  String get regUploadIdError => 'እባክዎ ሁለቱንም የመታወቂያ ፎቶዎች ይላኩ።';

  @override
  String get regSuccessTitle => 'ምዝገባ ተልኳል';

  @override
  String get regSuccessBody => 'መለያዎ በኮሚቴው ማረጋገጫ በመጠበቅ ላይ ነው።';

  @override
  String get equbTitle => 'እቁብ';

  @override
  String get equbDetailTitle => 'የእቁብ ዝርዝር';

  @override
  String get equbLoadError => 'የእቁብ ዝርዝር መጫን አልተቻለም።';

  @override
  String get noEqubs => 'እስካሁን እቁብ የለም።';

  @override
  String get equbStatusLabel => 'ሁኔታ';

  @override
  String get equbJoinRequest => 'ለመቀላቀል ጠይቅ';

  @override
  String get equbJoinRequested => 'የመቀላቀል ጥያቄ ተልኳል።';

  @override
  String get equbRoundsTitle => 'ዙሮች';

  @override
  String get equbRoundsError => 'ዙሮችን መጫን አልተቻለም።';

  @override
  String get noEqubRounds => 'እስካሁን ዙር የለም።';

  @override
  String get iddirTitle => 'እድር';

  @override
  String get iddirDetailTitle => 'የእድር ዝርዝር';

  @override
  String get iddirLoadError => 'የእድር ዝርዝር መጫን አልተቻለም።';

  @override
  String get noIddirs => 'እስካሁን እድር የለም።';

  @override
  String get iddirMonthlyDue => 'ወርሃዊ መዋጮ';

  @override
  String get iddirMembers => 'አባላት';

  @override
  String get iddirMyStatus => 'የእኔ ሁኔታ';

  @override
  String get iddirJoinRequested => 'የመቀላቀል ጥያቄ ተልኳል።';

  @override
  String get iddirClaimsTitle => 'ጥያቄዎች';

  @override
  String get iddirClaimsError => 'ጥያቄዎችን መጫን አልተቻለም።';

  @override
  String get noIddirClaims => 'እስካሁን ጥያቄ የለም።';

  @override
  String get announcements => 'ማስታወቂያዎች';

  @override
  String get maintenanceTitle => 'የጥገና አገልግሎት';

  @override
  String get maintenanceReportTitle => 'የጥገና ችግር ሪፖርት ያድርጉ';

  @override
  String get maintenanceDescribeProblem => 'ችግሩን ይግለጹ';

  @override
  String get maintenanceDescriptionHelp =>
      'የጥገና ቡድኑ ችግሩን እንዲገመግም ዝርዝር መረጃና ፎቶ ያቅርቡ።';

  @override
  String get maintenanceReportTitleLabel => 'የሪፖርቱ ርዕስ';

  @override
  String get maintenanceTitleHint => 'ምሳሌ፦ የሚያፈስ የውሃ ቧንቧ';

  @override
  String get maintenanceTitleMinError => 'ርዕሱ ቢያንስ 3 ቁምፊዎችን መያዝ አለበት።';

  @override
  String get maintenanceTitleMaxError => 'ርዕሱ ከ100 ቁምፊዎች መብለጥ የለበትም።';

  @override
  String get maintenanceDescriptionLabel => 'መግለጫ';

  @override
  String get maintenanceDescriptionHint => 'ምን እንደተፈጠረና የት እንደሆነ ያብራሩ...';

  @override
  String get maintenanceDescriptionMinError => 'መግለጫው ቢያንስ 5 ቁምፊዎችን መያዝ አለበት።';

  @override
  String get maintenanceDescriptionMaxError => 'መግለጫው ከ1000 ቁምፊዎች መብለጥ የለበትም።';

  @override
  String get maintenanceOriginalLanguage => 'የሪፖርቱ ቋንቋ';

  @override
  String get maintenanceAmharic => 'አማርኛ';

  @override
  String get maintenanceOromo => 'አፋን ኦሮሞ';

  @override
  String get maintenanceEnglish => 'እንግሊዝኛ';

  @override
  String get maintenanceProblemPhoto => 'የችግሩ ፎቶ';

  @override
  String get maintenancePhotoHelp =>
      'ግልጽ JPEG ወይም PNG ፎቶ ያስፈልጋል። ከፍተኛው መጠን፦ 5 MB።';

  @override
  String get maintenanceTakePhoto => 'ፎቶ አንሳ';

  @override
  String get maintenanceChooseGallery => 'ከፎቶ ማዕከል ይምረጡ';

  @override
  String get maintenanceRemovePhoto => 'ፎቶውን ያስወግዱ';

  @override
  String get maintenanceSelectPhoto => 'ፎቶ ይምረጡ';

  @override
  String get maintenanceSubmitReport => 'ሪፖርት ያስገቡ';

  @override
  String get maintenanceSubmitting => 'በማስገባት ላይ...';

  @override
  String get maintenancePhotoRequired => 'እባክዎ የችግሩን ፎቶ ይምረጡ።';

  @override
  String get maintenanceImageSelectError =>
      'ፎቶውን መምረጥ ወይም ማካሄድ አልተቻለም። እባክዎ እንደገና ይሞክሩ።';

  @override
  String get maintenanceImageFormatError => 'JPEG እና PNG ፎቶዎች ብቻ ይደገፋሉ።';

  @override
  String get maintenanceImageSizeError => 'የፎቶው መጠን ከ5 MB መብለጥ የለበትም።';

  @override
  String get maintenanceImageInvalidError =>
      'የተመረጠው ፋይል ትክክለኛ JPEG ወይም PNG ፎቶ አይደለም።';

  @override
  String get maintenanceImageDimensionsError =>
      'የፎቶው ስፋትና ቁመት በአጭሩ ቢያንስ 300 ፒክስል መሆን አለበት።';

  @override
  String get maintenanceImageReadError => 'ፎቶውን ማንበብ አልተቻለም። እባክዎ ሌላ ፎቶ ይምረጡ።';

  @override
  String get maintenanceCheckReportError =>
      'እባክዎ የሪፖርቱን ዝርዝሮች ያረጋግጡና እንደገና ይሞክሩ።';

  @override
  String maintenanceCorrectFieldsError(String details) {
    return 'እባክዎ የሚከተሉትን ያስተካክሉ፦ $details';
  }

  @override
  String get maintenancePhotoTooLargeError =>
      'ፎቶው በጣም ትልቅ ነው። ከ5 MB በታች የሆነ ፎቶ ይምረጡ።';

  @override
  String get maintenancePhotoTypeError => 'ፎቶው JPEG ወይም PNG መሆን አለበት።';

  @override
  String get maintenanceTooManyRequestsError =>
      'በጣም ብዙ ጥያቄዎች ተልከዋል። እባክዎ ትንሽ ይጠብቁና እንደገና ይሞክሩ።';

  @override
  String get maintenanceServerError =>
      'ሰርቨሩ ሪፖርቱን ማስኬድ አልቻለም። እባክዎ እንደገና ይሞክሩ።';

  @override
  String get maintenanceRequestTimeoutError =>
      'ጥያቄው ጊዜው አልፎታል። ግንኙነትዎን ያረጋግጡና እንደገና ይሞክሩ።';

  @override
  String get maintenanceNetworkError =>
      'የኔትወርክ ግንኙነት የለም። ኢንተርኔትዎን ያረጋግጡና እንደገና ይሞክሩ።';

  @override
  String get maintenanceSubmitError => 'ሪፖርቱን ማስገባት አልተቻለም። እባክዎ እንደገና ይሞክሩ።';

  @override
  String get maintenanceCouldNotSubmit => 'ሪፖርቱን ማስገባት አልተቻለም';

  @override
  String get maintenanceOk => 'እሺ';

  @override
  String get maintenanceReportSubmitted => 'ሪፖርቱ ተልኳል';

  @override
  String get maintenanceReportSaved => 'የጥገና ሪፖርትዎ በተሳካ ሁኔታ ተቀምጧል።';

  @override
  String get maintenanceStatus => 'ሁኔታ';

  @override
  String get maintenanceCategory => 'ምድብ';

  @override
  String get maintenancePriority => 'ቅድሚያ';

  @override
  String get maintenanceUnderReview => 'በግምገማ ላይ';

  @override
  String get maintenanceAiConfidence => 'የAI እምነት ደረጃ';

  @override
  String get maintenanceReviewNotice => 'ሪፖርትዎ ተቀምጧል፤ የAI ግምገማው በማጣራት ላይ ነው።';

  @override
  String get maintenanceDone => 'ጨርስ';

  @override
  String get maintenanceReference => 'የማጣቀሻ ቁጥር';

  @override
  String get maintenanceRetry => 'እንደገና ይሞክሩ';

  @override
  String get latestAnnouncementUpdates => 'ከኮንዶሚኒየምዎ የቅርብ ጊዜ መረጃዎች';

  @override
  String get pinned => 'ተለጥፎ የተቀመጠ';

  @override
  String get urgent => 'አስቸኳይ';

  @override
  String get announcementSummary => 'ማጠቃለያ';

  @override
  String get readMore => 'ተጨማሪ ያንብቡ';

  @override
  String get noAnnouncementsTitle => 'እስካሁን ማስታወቂያ የለም';

  @override
  String get noAnnouncementsMessage => 'አዲስ የኮንዶሚኒየም ማስታወቂያዎች እዚህ ይታያሉ።';

  @override
  String get announcementsLoadError => 'ማስታወቂያዎችን መጫን አልተቻለም';

  @override
  String get announcementDetails => 'የማስታወቂያ ዝርዝር';

  @override
  String get emergencyAnnouncement => 'አስቸኳይ ማስታወቂያ';

  @override
  String get announcementFallbackNotice => 'ይህ ማስታወቂያ በሌላ ቋንቋ እየታየ ነው።';

  @override
  String get announcementDateAt => 'በ';

  @override
  String get announcementTypeGeneral => 'አጠቃላይ';

  @override
  String get announcementTypeEmergency => 'አስቸኳይ';

  @override
  String get announcementTypeMaintenance => 'ጥገና';

  @override
  String get announcementTypePayment => 'ክፍያ';

  @override
  String get announcementTypeMeeting => 'ስብሰባ';

  @override
  String get announcementTypeEvent => 'ዝግጅት';

  @override
  String get announcementTypeSecurity => 'ደህንነት';

  @override
  String get announcementTypeOther => 'ሌላ';

  @override
  String get maintenanceStatusReported => 'ተመዝግቧል';

  @override
  String get maintenanceCategoryOther => 'ሌላ';

  @override
  String get maintenancePriorityMedium => 'መካከለኛ';

  @override
  String get navHome => 'መነሻ';

  @override
  String get navPay => 'ክፍያ';

  @override
  String get navEqub => 'እቁብ';

  @override
  String get navIddir => 'እድር';

  @override
  String get navMore => 'ተጨማሪ';

  @override
  String get lostFoundTitle => 'የጠፋ እና የተገኘ';

  @override
  String get lostFoundDetailTitle => 'የእቃ ዝርዝር';

  @override
  String get lostFoundNew => 'አዲስ እቃ';

  @override
  String get lostFoundLoadError => 'የጠፉ እና የተገኙ እቃዎችን መጫን አልተቻለም።';

  @override
  String get noLostFoundItems => 'እስካሁን የጠፋ ወይም የተገኘ እቃ የለም።';

  @override
  String get lostFoundCreated => 'እቃው በተሳካ ሁኔታ ተለጥፏል።';

  @override
  String get lostFoundClaim => 'ጠይቅ / ተወያይ';

  @override
  String get lostFoundClaimStarted => 'ጥያቄ ተጀምሯል።';

  @override
  String get required => 'ያስፈልጋል';

  @override
  String get maintenanceReportsTitle => 'የጥገና ሪፖርቶች';

  @override
  String get maintenanceNewReport => 'አዲስ ሪፖርት';

  @override
  String get maintenanceLoadError => 'የጥገና ሪፖርቶችን መጫን አልተቻለም።';

  @override
  String get maintenanceNoReports => 'እስካሁን የጥገና ሪፖርት የለም።';

  @override
  String get maintenanceNoReportsHint => 'ያስገቧቸው ሪፖርቶች እዚህ ይታያሉ።';

  @override
  String get maintenanceStatusAssigned => 'ተመድቧል';

  @override
  String get maintenanceStatusInProgress => 'በሂደት ላይ';

  @override
  String get maintenanceStatusResolved => 'ተፈትቷል';

  @override
  String get maintenanceStatusClosed => 'ተዘግቷል';

  @override
  String get maintenancePriorityUrgent => 'አስቸኳይ';

  @override
  String get maintenancePriorityHigh => 'ከፍተኛ';

  @override
  String get maintenancePriorityLow => 'ዝቅተኛ';

  @override
  String get maintenanceCategoryPlumbing => 'የውሃ ቧንቧ ጥገና';

  @override
  String get maintenanceCategoryElectrical => 'የኤሌክትሪክ ጥገና';

  @override
  String get maintenanceCategoryCleaning => 'ጽዳት';

  @override
  String get maintenanceCategorySecurity => 'ደህንነት';

  @override
  String get maintenanceCategoryStructural => 'የህንፃ መዋቅር';

  @override
  String get maintenanceCategoryElevator => 'ሊፍት';

  @override
  String get maintenanceCategoryNoise => 'ጫጫታ';

  @override
  String get maintenanceSubmitted => 'የቀረበበት ቀን';

  @override
  String get lostFoundTypeLost => 'የጠፋ';

  @override
  String get lostFoundTypeFound => 'የተገኘ';

  @override
  String get lostFoundCategory => 'ምድብ';

  @override
  String get lostFoundCategoryElectronics => 'ኤሌክትሮኒክስ';

  @override
  String get lostFoundCategoryDocuments => 'ሰነዶች';

  @override
  String get lostFoundCategoryKeys => 'ቁልፎች';

  @override
  String get lostFoundCategoryClothing => 'ልብስ';

  @override
  String get lostFoundCategoryJewelry => 'ጌጣጌጥ';

  @override
  String get lostFoundCategoryOther => 'ሌላ';

  @override
  String get lostFoundFieldTitle => 'አርዕስት';

  @override
  String get lostFoundFieldDescription => 'መግለጫ';

  @override
  String get lostFoundFieldLocation => 'ቦታ';

  @override
  String get lostFoundDateLabel => 'የጠፋ/የተገኘበት ቀን';

  @override
  String get lostFoundLocationLabel => 'ቦታ';

  @override
  String get lostFoundReportedByLabel => 'የሪፖርት አድራጊ';

  @override
  String get lostFoundStatusOpen => 'ክፍት';

  @override
  String get lostFoundStatusMatched => 'ተዛምዷል';

  @override
  String get lostFoundStatusClaimed => 'ተጠይቋል';

  @override
  String get lostFoundStatusArchived => 'ተመዝግቧል';

  @override
  String get lostFoundMessageReporter => 'ለሪፖርት አድራጊው መልእክት ላክ';

  @override
  String get lostFoundClaimAndMessage => 'ጠይቅ እና መልእክት ላክ';

  @override
  String get lostFoundOpenConversation => 'ውይይት ክፈት';

  @override
  String get lostFoundChatTitle => 'የጠፋ እና የተገኘ ውይይት';

  @override
  String get lostFoundChatSubtitle => 'የኮንዶሚኒየም ማህበረሰብ';

  @override
  String get lostFoundChatLoadError => 'መልእክቶችን መጫን አልተቻለም።';

  @override
  String get lostFoundChatEmpty => 'እስካሁን መልእክት የለም።\nውይይት ይጀምሩ!';

  @override
  String lostFoundChatReplyingTo(String name) {
    return 'ለ$name ምላሽ በመስጠት ላይ';
  }

  @override
  String get lostFoundChatWriteMessage => 'መልእክት ይጻፉ...';

  @override
  String get lostFoundChatSendError => 'መልእክት መላክ አልተቻለም።';

  @override
  String get lostFoundChatYou => 'እርስዎ';

  @override
  String get lostFoundChatUnknownResident => 'ያልታወቀ ነዋሪ';

  @override
  String get lostFoundChatGeneral => 'ጠቅላላ ውይይት';

  @override
  String get lostFoundChatFoundItem => 'የተገኘ እቃ';

  @override
  String get lostFoundChatLostItem => 'የጠፋ እቃ';

  @override
  String get lostFoundChatRelatedUnavailable => 'ተዛማጅ ልጥፍ አይገኝም';
}
