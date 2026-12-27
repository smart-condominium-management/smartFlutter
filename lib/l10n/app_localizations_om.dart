// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oromo (`om`).
class AppLocalizationsOm extends AppLocalizations {
  AppLocalizationsOm([String locale = 'om']) : super(locale);

  @override
  String get appName => 'Bete';

  @override
  String get welcome => 'Baga nagaan dhuftan';

  @override
  String get login => 'Seeni';

  @override
  String get register => 'Galmaa\'i';

  @override
  String get language => 'Afaan';

  @override
  String get continueLabel => 'Itti fufi';

  @override
  String get cancel => 'Haqi';

  @override
  String get save => 'Olkaa\'i';

  @override
  String get loading => 'Fe\'aa jira...';

  @override
  String get error => 'Dogoggora';

  @override
  String get theme => 'Bifa';

  @override
  String get foundationReady => 'Bu\'uurri appii qophaa\'eera.';

  @override
  String get errValidation => 'Maaloo dirreewwan agarsiifaman sirreessaa.';

  @override
  String errValidationFields(String fields) {
    return 'Maaloo dirreewwan kana sirreessaa: $fields';
  }

  @override
  String get errCondoCodeInvalid =>
      'Koodiin kondominiyeemii hin argamne. Koree waliin mirkaneessaa.';

  @override
  String get errInvalidCredentials =>
      'Lakkoofsi bilbilaa ykn jechi iccitii sirrii miti.';

  @override
  String get errUnauthorized =>
      'Yeroon tajaajilaa keessan xumurameera. Maaloo irra deebi\'ii seeni.';

  @override
  String get errTokenExpired => 'Yeroon tajaajilaa darbeera. Haaromsaa jira...';

  @override
  String get errRoleNotAllowed =>
      'Herregni kun marsariitii bulchiinsaa irratti fayyadamuu qaba.';

  @override
  String get errAccountNotVerified => 'Mirkaneessa koree eegaa jira.';

  @override
  String get errAccountSuspended =>
      'Herregni keessan uggurameera. Koree qunnamaa.';

  @override
  String get errPasswordChangeRequired =>
      'Itti fufuu dura jecha iccitii yeroo jijjiiruu qabdu.';

  @override
  String get errForbidden => 'Tarkaanfii kana raawwachuun hin hayyamamu.';

  @override
  String get errNotFound => 'Hin argamne.';

  @override
  String get errDuplicateReference =>
      'Lakkoofsi wabii kaffaltii kun kanaan dura itti fayyadameera. Maaloo mirkaneessi.';

  @override
  String get errAmountExceedsBalance => 'Hangi kaffaltii hafeen keessan caala.';

  @override
  String get errPhoneAlreadyRegistered =>
      'Lakkoofsi bilbilaa kun duraan galmaa\'eera. Seenuuf yaali.';

  @override
  String get errFaydaAlreadyRegistered =>
      'Lakkoofsi Fayda kun duraan galmaa\'eera. Koree qunnamaa.';

  @override
  String get errInvalidState =>
      'Tarkaanfiin kun haala amma jiruuf hin hayyamamu. Maaloo haaromsi.';

  @override
  String get errEqubMinMembers =>
      'Jalqabuuf miseensonni mirkanaa\'an gahaan hin jiran.';

  @override
  String get errAlreadyProcessed => 'Tarkaanfiin kun duraan raawwatameera.';

  @override
  String get errPayloadTooLarge =>
      'Faayiliin MB 5 caala. Maaloo suuraa xiqqaa filadhu.';

  @override
  String get errUnsupportedMediaType =>
      'Gosti faayilii hin deeggaramu. Maaloo JPEG ykn PNG filadhu.';

  @override
  String get errRateLimited =>
      'Gaaffiin baay\'ateera. Maaloo eegiitii irra deebi\'ii yaali.';

  @override
  String get errInternal => 'Rakkoon uumameera. Irra deebi\'ii yaali.';

  @override
  String get errNetwork => 'Rakkoon qunnamtii intarneetii uumameera.';

  @override
  String get errTimeout => 'Yeroon gaaffii darbeera. Irra deebi\'ii yaali.';

  @override
  String get errCancelled => 'Gaaffiin haqameera.';

  @override
  String get errConfiguration => 'Qindaa\'inni API appii hin guutamne.';

  @override
  String get errUnknown =>
      'Dogoggorri hin eegamne uumameera. Irra deebi\'ii yaali.';

  @override
  String get phoneNumber => 'Lakkoofsa bilbilaa';

  @override
  String get phoneHint => '+2519XXXXXXXX';

  @override
  String get phoneRequiredError => 'Maaloo lakkoofsa bilbilaa keessan galchaa.';

  @override
  String get phoneFormatError =>
      'Lakkoofsa bilbilaa Itoophiyaa sirrii galchaa (+2519... ykn +2517...).';

  @override
  String get password => 'Jecha iccitii';

  @override
  String get passwordRequiredError => 'Maaloo jecha iccitii keessan galchaa.';

  @override
  String get showPassword => 'Jecha iccitii agarsiisi';

  @override
  String get hidePassword => 'Jecha iccitii dhoksi';

  @override
  String get logout => 'Ba\'i';

  @override
  String get changePasswordTitle => 'Jecha Iccitii Jijjiiri';

  @override
  String get changePasswordSubtitle =>
      'Tajaajiloota jiraataa fayyadamuu dura maaloo jecha iccitii haaraa qopheessaa.';

  @override
  String get currentPassword => 'Jecha iccitii ammaa';

  @override
  String get newPassword => 'Jecha iccitii haaraa';

  @override
  String get confirmNewPassword => 'Jecha iccitii haaraa mirkaneessi';

  @override
  String get passwordsDoNotMatch => 'Jechoonni iccitii wal hin siman.';

  @override
  String get backToLogin => 'Gara Seensaatti Deebi\'i';

  @override
  String get pendingVerificationTitle => 'Herregni Mirkaneessa Eegaa Jira';

  @override
  String get accountSuspendedTitle => 'Herregni Uggurameera';

  @override
  String get checkingSession => 'Haala tajaajilaa mirkaneessaa jira...';

  @override
  String get residentProfileTitle => 'Odeeffannoo Jiraataa';

  @override
  String get condominiumLabel => 'Kondominiyeemii';

  @override
  String get unitLabel => 'Mana';

  @override
  String get homeTitle => 'Daashboordii Jiraataa';

  @override
  String get welcomeBack => 'Baga nagaan deebitan';

  @override
  String get outstandingBalance => 'Haftee Kaffaltii';

  @override
  String get treasuryAccount => 'Herrega Baankii';

  @override
  String get bankName => 'Maqaa Baankii';

  @override
  String get accountNumber => 'Lakkoofsa Herregaa';

  @override
  String get accountName => 'Maqaa Herregaa';

  @override
  String get openCharges => 'Kaffaltiiwwan Hin Kaffalamne';

  @override
  String get noOpenCharges => 'Kaffaltiin hin kaffalamne hin jiru.';

  @override
  String get chargeType => 'Gosa Kaffaltii';

  @override
  String get period => 'Yeroo';

  @override
  String get amount => 'Hanga';

  @override
  String get paidAmount => 'Hanga Kaffalame';

  @override
  String get paymentStatus => 'Haala';

  @override
  String get retry => 'Irra deebi\'ii yaali';

  @override
  String get guardFee => 'Kaffaltii Eegumsaa';

  @override
  String get serviceCharge => 'Kaffaltii Tajaajilaa';

  @override
  String get iddirDue => 'Gumaacha Iddir';

  @override
  String get paymentHistoryTitle => 'Seenaa Kaffaltii';

  @override
  String get allPayments => 'Hunda';

  @override
  String get pending => 'Eegaa jira';

  @override
  String get approved => 'Mirkanaa\'e';

  @override
  String get rejected => 'Kuffifame';

  @override
  String get paymentReference => 'Lakkoofsa Wabii';

  @override
  String get paymentMethod => 'Mala';

  @override
  String get paymentDate => 'Guyyaa';

  @override
  String get noPayments => 'Kaffaltiin hin argamne.';

  @override
  String get paymentHistoryError => 'Seenaa kaffaltii fe\'uun hin danda\'amne.';

  @override
  String get paymentSubmissionTitle => 'Kaffaltii Galchi';

  @override
  String get paymentReferenceHint => 'Lakkoofsa wabii kaffaltii kee galchi';

  @override
  String get paymentAmountHint => 'Hanga sirrii zeeroo caalu galchi';

  @override
  String get selectPaymentMethod => 'Mala kaffaltii filadhu';

  @override
  String get submitPayment => 'Kaffaltii Galchi';

  @override
  String get paymentSubmitted => 'Kaffaltiin milkaa\'inaan ergame. Haala';

  @override
  String get paymentSubmissionError =>
      'Kaffaltii erguun hin milkoofne. Irra deebi\'ii yaali.';

  @override
  String get notificationsTitle => 'Yaadachiisa';

  @override
  String get notificationsError => 'Yaadachiisa fe\'uun hin danda\'amne.';

  @override
  String get noNotifications => 'Yaadachiisni ammaaf hin jiru.';

  @override
  String get markAllRead => 'Hunda akka dubbifame mallattoo godhi';

  @override
  String get regCondoCode => 'Koodii Kondominiyeemii';

  @override
  String get regCondoCodeRequired => 'Maaloo koodii kondominiyeemii galchi.';

  @override
  String get regUnit => 'Mana';

  @override
  String get regSelectUnitError => 'Maaloo mana keessan filadhu.';

  @override
  String get regFullName => 'Maqaa guutuu';

  @override
  String get regFullNameRequired => 'Maaloo maqaa keessan guutuu galchi.';

  @override
  String get regPasswordTooShort =>
      'Jechi iccitii yoo xiqqaate qubee 8 ta\'uu qaba.';

  @override
  String get regFaydaId => 'Lakkoofsa Faydaa';

  @override
  String get regFaydaRequired => 'Maaloo lakkoofsa Faydaa galchi.';

  @override
  String get regEmailOptional => 'Imeelii (filannoo)';

  @override
  String get regIdUploadTitle => 'Suuraa eenyummaa olkaa\'i';

  @override
  String get regFrontId => 'Fuula eenyummaa';

  @override
  String get regBackId => 'Duuba eenyummaa';

  @override
  String get regUploadIdError => 'Maaloo suuraa eenyummaa lamaanuu olkaa\'i.';

  @override
  String get regSuccessTitle => 'Galmeen ergameera';

  @override
  String get regSuccessBody => 'Herregni keessan mirkaneessa koree eegaa jira.';

  @override
  String get equbTitle => 'Equb';

  @override
  String get equbDetailTitle => 'Bal\'ina Equb';

  @override
  String get equbLoadError => 'Tarree Equb fe\'uun hin danda\'amne.';

  @override
  String get noEqubs => 'Equbni ammaaf hin jiru.';

  @override
  String get equbStatusLabel => 'Haala';

  @override
  String get equbJoinRequest => 'Miseensa ta\'uuf gaafadhu';

  @override
  String get equbJoinRequested => 'Gaaffiin miseensummaa ergameera.';

  @override
  String get equbRoundsTitle => 'Marsaa';

  @override
  String get equbRoundsError => 'Marsaa fe\'uun hin danda\'amne.';

  @override
  String get noEqubRounds => 'Marsaan ammaaf hin jiru.';

  @override
  String get iddirTitle => 'Iddir';

  @override
  String get iddirDetailTitle => 'Bal\'ina Iddir';

  @override
  String get iddirLoadError => 'Tarree Iddir fe\'uun hin danda\'amne.';

  @override
  String get noIddirs => 'Iddirni ammaaf hin jiru.';

  @override
  String get iddirMonthlyDue => 'Kaffaltii Ji\'aa';

  @override
  String get iddirMembers => 'Miseensota';

  @override
  String get iddirMyStatus => 'Haala koo';

  @override
  String get iddirJoinRequested => 'Gaaffiin miseensummaa ergameera.';

  @override
  String get iddirClaimsTitle => 'Gaaffilee';

  @override
  String get iddirClaimsError => 'Gaaffilee fe\'uun hin danda\'amne.';

  @override
  String get noIddirClaims => 'Gaaffiin ammaaf hin jiru.';

  @override
  String get announcements => 'Beeksisawwan';

  @override
  String get maintenanceTitle => 'Suphaa';

  @override
  String get maintenanceReportTitle => 'Gabaasa Rakkoo Suphaa';

  @override
  String get maintenanceDescribeProblem => 'Rakkoo jiru ibsi';

  @override
  String get maintenanceDescriptionHelp =>
      'Gareen suphaa rakkoo kana akka qoratuuf ibsa fi suuraa kenni.';

  @override
  String get maintenanceReportTitleLabel => 'Mata-duree gabaasaa';

  @override
  String get maintenanceTitleHint =>
      'Fakkeenya: Tuuboon bishaanii dhangala\'aa jira';

  @override
  String get maintenanceTitleMinError =>
      'Mata-dureen yoo xiqqaate qubee 3 qabaachuu qaba.';

  @override
  String get maintenanceTitleMaxError =>
      'Mata-dureen qubee 100 caaluu hin qabu.';

  @override
  String get maintenanceDescriptionLabel => 'Ibsa';

  @override
  String get maintenanceDescriptionHint =>
      'Waan ta\'e fi bakka rakkoon itti uumame ibsi...';

  @override
  String get maintenanceDescriptionMinError =>
      'Ibsi yoo xiqqaate qubee 5 qabaachuu qaba.';

  @override
  String get maintenanceDescriptionMaxError =>
      'Ibsi qubee 1000 caaluu hin qabu.';

  @override
  String get maintenanceOriginalLanguage => 'Afaan jalqabaa';

  @override
  String get maintenanceAmharic => 'Afaan Amaaraa';

  @override
  String get maintenanceOromo => 'Afaan Oromoo';

  @override
  String get maintenanceEnglish => 'Afaan Ingilizii';

  @override
  String get maintenanceProblemPhoto => 'Suuraa rakkoo';

  @override
  String get maintenancePhotoHelp =>
      'Suuraan ifa ta\'e kan JPEG ykn PNG ta\'e barbaachisa. Guddinni isaa MB 5 caaluu hin qabu.';

  @override
  String get maintenanceTakePhoto => 'Suuraa kaasi';

  @override
  String get maintenanceChooseGallery => 'Galeerii keessaa filadhu';

  @override
  String get maintenanceRemovePhoto => 'Suuraa haqi';

  @override
  String get maintenanceSelectPhoto => 'Suuraa filadhu';

  @override
  String get maintenanceSubmitReport => 'Gabaasa ergi';

  @override
  String get maintenanceSubmitting => 'Ergaa jira...';

  @override
  String get maintenancePhotoRequired => 'Maaloo suuraa rakkoo kanaa filadhu.';

  @override
  String get maintenanceImageSelectError =>
      'Suuraa filachuu ykn qopheessuun hin danda\'amne. Maaloo irra deebi\'ii yaali.';

  @override
  String get maintenanceImageFormatError =>
      'Suuraawwan JPEG fi PNG qofa ni deeggaramu.';

  @override
  String get maintenanceImageSizeError =>
      'Guddinni suuraa MB 5 caaluu hin qabu.';

  @override
  String get maintenanceImageInvalidError =>
      'Faayiliin filatame suuraa JPEG ykn PNG sirrii miti.';

  @override
  String get maintenanceImageDimensionsError =>
      'Guddinni suuraa gama gabaabaa irratti yoo xiqqaate piikselii 300 ta\'uu qaba.';

  @override
  String get maintenanceImageReadError =>
      'Suuraa dubbisuun hin danda\'amne. Maaloo suuraa biraa filadhu.';

  @override
  String get maintenanceCheckReportError =>
      'Maaloo bal\'ina gabaasaa ilaaliitii irra deebi\'ii yaali.';

  @override
  String maintenanceCorrectFieldsError(String details) {
    return 'Maaloo dirreewwan kana sirreessi: $details';
  }

  @override
  String get maintenancePhotoTooLargeError =>
      'Suuraan baay\'ee guddaa dha. Maaloo suuraa MB 5 gadi ta\'e filadhu.';

  @override
  String get maintenancePhotoTypeError => 'Suuraan JPEG ykn PNG ta\'uu qaba.';

  @override
  String get maintenanceTooManyRequestsError =>
      'Gaaffiin baay\'ateera. Maaloo yeroo muraasa eegiitii irra deebi\'ii yaali.';

  @override
  String get maintenanceServerError =>
      'Sarvariin gabaasa kana qopheessuu hin dandeenye. Maaloo irra deebi\'ii yaali.';

  @override
  String get maintenanceRequestTimeoutError =>
      'Yeroon gaaffii darbeera. Walitti dhufeenya kee ilaaliitii irra deebi\'ii yaali.';

  @override
  String get maintenanceNetworkError =>
      'Intarneetiin hin jiru. Walitti dhufeenya kee ilaaliitii irra deebi\'ii yaali.';

  @override
  String get maintenanceSubmitError =>
      'Gabaasa erguun hin danda\'amne. Maaloo irra deebi\'ii yaali.';

  @override
  String get maintenanceCouldNotSubmit => 'Gabaasa erguun hin danda\'amne';

  @override
  String get maintenanceOk => 'Tole';

  @override
  String get maintenanceReportSubmitted => 'Gabaasni ergameera';

  @override
  String get maintenanceReportSaved =>
      'Gabaasni suphaa kee milkaa\'inaan olkaa\'ameera.';

  @override
  String get maintenanceStatus => 'Haala';

  @override
  String get maintenanceCategory => 'Ramaddii';

  @override
  String get maintenancePriority => 'Dursa';

  @override
  String get maintenanceUnderReview => 'Qoratamaa jira';

  @override
  String get maintenanceAiConfidence => 'Sadarkaa amanamummaa AI';

  @override
  String get maintenanceReviewNotice =>
      'Gabaasni kee olkaa\'ameera; madaalliin AI isaa amma qoramaa jira.';

  @override
  String get maintenanceDone => 'Xumure';

  @override
  String get maintenanceReference => 'Wabii';

  @override
  String get maintenanceRetry => 'Irra deebi\'ii yaali';

  @override
  String get latestAnnouncementUpdates =>
      'Odeeffannoowwan haaraa kondominiyeemii keessanii';

  @override
  String get pinned => 'Olitti maxxanfame';

  @override
  String get urgent => 'Ariifachiisaa';

  @override
  String get announcementSummary => 'Cuunfaa';

  @override
  String get readMore => 'Dabalataan dubbisi';

  @override
  String get noAnnouncementsTitle => 'Ammaaf beeksisni hin jiru';

  @override
  String get noAnnouncementsMessage =>
      'Beeksisawwan haaraan kondominiyeemii as irratti ni mul\'atu.';

  @override
  String get announcementsLoadError => 'Beeksisawwan fe\'uun hin danda\'amne';

  @override
  String get announcementDetails => 'Bal\'ina Beeksisaa';

  @override
  String get emergencyAnnouncement => 'Beeksisa ariifachiisaa';

  @override
  String get announcementFallbackNotice =>
      'Beeksisni kun afaan bakka bu\'aa ta\'een mul\'ataa jira.';

  @override
  String get announcementDateAt => 'sa\'aatii';

  @override
  String get announcementTypeGeneral => 'Waliigalaa';

  @override
  String get announcementTypeEmergency => 'Ariifachiisaa';

  @override
  String get announcementTypeMaintenance => 'Suphaa';

  @override
  String get announcementTypePayment => 'Kaffaltii';

  @override
  String get announcementTypeMeeting => 'Walga\'ii';

  @override
  String get announcementTypeEvent => 'Sagantaa';

  @override
  String get announcementTypeSecurity => 'Nageenya';

  @override
  String get announcementTypeOther => 'Kan biraa';

  @override
  String get maintenanceStatusReported => 'Gabaafameera';

  @override
  String get maintenanceCategoryOther => 'Kan biraa';

  @override
  String get maintenancePriorityMedium => 'Giddugaleessa';

  @override
  String get navHome => 'Mana';

  @override
  String get navPay => 'Kaffaltii';

  @override
  String get navEqub => 'Equb';

  @override
  String get navIddir => 'Iddir';

  @override
  String get navMore => 'Dabalata';

  @override
  String get lostFoundTitle => 'Meeshaalee Badee fi Argaman';

  @override
  String get lostFoundDetailTitle => 'Bal\'ina Meeshaa';

  @override
  String get lostFoundNew => 'Meeshaa Haaraa';

  @override
  String get lostFoundLoadError =>
      'Meeshaalee badee fi argaman fe\'uun hin danda\'amne.';

  @override
  String get noLostFoundItems =>
      'Meeshaaleen badee fi argaman ammaaf hin jiran.';

  @override
  String get lostFoundCreated => 'Meeshaan milkaa\'inaan maxxanfameera.';

  @override
  String get lostFoundClaim => 'Gaafadhu / Haasa\'i';

  @override
  String get lostFoundClaimStarted => 'Gaaffiin jalqabameera.';

  @override
  String get required => 'Barbaachisa';

  @override
  String get maintenanceReportsTitle => 'Gabaasawwan Suphaa';

  @override
  String get maintenanceNewReport => 'Gabaasa Haaraa';

  @override
  String get maintenanceLoadError =>
      'Gabaasawwan suphaa fe\'uun hin danda\'amne.';

  @override
  String get maintenanceNoReports => 'Gabaasni suphaa ammaaf hin jiru.';

  @override
  String get maintenanceNoReportsHint =>
      'Gabaasawwan keessan as irratti ni mul\'atu.';

  @override
  String get maintenanceStatusAssigned => 'Ramadameera';

  @override
  String get maintenanceStatusInProgress => 'Adeemsa irra jira';

  @override
  String get maintenanceStatusResolved => 'Furmaatameera';

  @override
  String get maintenanceStatusClosed => 'Cufameera';

  @override
  String get maintenancePriorityUrgent => 'Ariifachiisaa';

  @override
  String get maintenancePriorityHigh => 'Ol\'aanaa';

  @override
  String get maintenancePriorityLow => 'Gadi aanaa';

  @override
  String get maintenanceCategoryPlumbing => 'Suphaa bishaanii';

  @override
  String get maintenanceCategoryElectrical => 'Suphaa elektirikii';

  @override
  String get maintenanceCategoryCleaning => 'Qulqulleessuu';

  @override
  String get maintenanceCategorySecurity => 'Nageenya';

  @override
  String get maintenanceCategoryStructural => 'Ijaarsa';

  @override
  String get maintenanceCategoryElevator => 'Liftii';

  @override
  String get maintenanceCategoryNoise => 'Sagalee';

  @override
  String get maintenanceSubmitted => 'Dhiyaate';

  @override
  String get lostFoundTypeLost => 'BADHATE';

  @override
  String get lostFoundTypeFound => 'ARGAME';

  @override
  String get lostFoundCategory => 'Ramaddii';

  @override
  String get lostFoundCategoryElectronics => 'Elektirooniksii';

  @override
  String get lostFoundCategoryDocuments => 'Dokumentoota';

  @override
  String get lostFoundCategoryKeys => 'Furtuu';

  @override
  String get lostFoundCategoryClothing => 'Uffata';

  @override
  String get lostFoundCategoryJewelry => 'Faaya';

  @override
  String get lostFoundCategoryOther => 'Kan biraa';

  @override
  String get lostFoundFieldTitle => 'Mata-duree';

  @override
  String get lostFoundFieldDescription => 'Ibsa';

  @override
  String get lostFoundFieldLocation => 'Bakka';

  @override
  String get lostFoundDateLabel => 'Guyyaa badhate/argame';

  @override
  String get lostFoundLocationLabel => 'Bakka';

  @override
  String get lostFoundReportedByLabel => 'Kan gabaase';

  @override
  String get lostFoundStatusOpen => 'Banaa';

  @override
  String get lostFoundStatusMatched => 'Walsimameera';

  @override
  String get lostFoundStatusClaimed => 'Gaafatameera';

  @override
  String get lostFoundStatusArchived => 'Kuufameera';

  @override
  String get lostFoundMessageReporter => 'Gabaasaa irratti ergaa';

  @override
  String get lostFoundClaimAndMessage => 'Gaafadhuun ergaa';

  @override
  String get lostFoundOpenConversation => 'Haasaa bani';

  @override
  String get lostFoundChatTitle => 'Haasaa Kan & Argame';

  @override
  String get lostFoundChatSubtitle => 'Hawaasa Kondominiyeemii';

  @override
  String get lostFoundChatLoadError => 'Ergaawwan fe\'uun hin danda\'amne.';

  @override
  String get lostFoundChatEmpty => 'Ergaan ammaaf hin jiru.\nHaasaa jalqabi!';

  @override
  String lostFoundChatReplyingTo(String name) {
    return '$name\'f deebii kennamaa jira';
  }

  @override
  String get lostFoundChatWriteMessage => 'Ergaa barreessi...';

  @override
  String get lostFoundChatSendError => 'Ergaa erguun hin danda\'amne.';

  @override
  String get lostFoundChatYou => 'Ati';

  @override
  String get lostFoundChatUnknownResident => 'Jiraataa hin beekamne';

  @override
  String get lostFoundChatGeneral => 'HAASAA WALIIGALAA';

  @override
  String get lostFoundChatFoundItem => 'MEESHAA ARGAME';

  @override
  String get lostFoundChatLostItem => 'MEESHAA BADHATE';

  @override
  String get lostFoundChatRelatedUnavailable =>
      'Maxxansi walitti hidhame hin argamne';
}
