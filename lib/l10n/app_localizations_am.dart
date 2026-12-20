// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appName => 'Smart Condominium';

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
}
