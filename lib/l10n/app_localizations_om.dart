// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oromo (`om`).
class AppLocalizationsOm extends AppLocalizations {
  AppLocalizationsOm([String locale = 'om']) : super(locale);

  @override
  String get appName => 'Smart Condominium';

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
      'Herregni kun appii kana keessatti hin hayyamamu.';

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
  String get notificationsTitle => 'Beeksisawwan';

  @override
  String get notificationsError => 'Beeksisawwan fe\'uun hin danda\'amne.';

  @override
  String get noNotifications => 'Beeksisni ammaaf hin jiru.';

  @override
  String get markAllRead => 'Hunda akka dubbifame mallattoo godhi';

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
  String get lostFoundTitle => 'Kan & Argame';

  @override
  String get lostFoundDetailTitle => 'Bal\'ina Meeshaa';

  @override
  String get lostFoundNew => 'Meeshaa Haaraa';

  @override
  String get lostFoundLoadError =>
      'Meeshaalee kan & argame fe\'uun hin danda\'amne.';

  @override
  String get noLostFoundItems => 'Meeshaan kan ykn argame ammaaf hin jiru.';

  @override
  String get lostFoundCreated => 'Meeshaan milkaa\'inaan maxxanfameera.';

  @override
  String get lostFoundClaim => 'Gaafadhu / Haasa\'i';

  @override
  String get lostFoundClaimStarted => 'Gaaffiin jalqabameera.';
}
