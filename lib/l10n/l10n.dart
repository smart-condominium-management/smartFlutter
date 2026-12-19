import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app_localizations.dart';

/// Supported locales and localization delegates for Smart Condominium.
class AppLocaleConfig {
  AppLocaleConfig._();

  static const Locale english = Locale('en');
  static const Locale amharic = Locale('am');
  static const Locale oromo = Locale('om');

  static const List<Locale> supportedLocales = [english, amharic, oromo];

  /// Native display names shown in language selection controls.
  static const Map<String, String> languageDisplayNames = {
    'en': 'English',
    'am': 'አማርኛ',
    'om': 'Afaan Oromoo',
  };

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    _OromoMaterialLocalizationsFallbackDelegate(),
    _OromoCupertinoLocalizationsFallbackDelegate(),
  ];

  static String displayNameFor(Locale locale) {
    return languageDisplayNames[locale.languageCode] ?? locale.languageCode;
  }
}

/// Fallback Material localizations for Afaan Oromo (`om`) when Flutter's
/// built-in `GlobalMaterialLocalizations` does not include `om`.
class _OromoMaterialLocalizationsFallbackDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _OromoMaterialLocalizationsFallbackDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'om';

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      DefaultMaterialLocalizations.load(locale);

  @override
  bool shouldReload(_OromoMaterialLocalizationsFallbackDelegate old) => false;
}

/// Fallback Cupertino localizations for Afaan Oromo (`om`).
class _OromoCupertinoLocalizationsFallbackDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _OromoCupertinoLocalizationsFallbackDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'om';

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      DefaultCupertinoLocalizations.load(locale);

  @override
  bool shouldReload(_OromoCupertinoLocalizationsFallbackDelegate old) => false;
}

/// Riverpod state notifier for the active application locale.
class LocaleNotifier extends Notifier<Locale> {
  @override
  Locale build() => AppLocaleConfig.amharic;

  void setLocale(Locale locale) {
    if (AppLocaleConfig.supportedLocales.any(
      (supported) => supported.languageCode == locale.languageCode,
    )) {
      state = locale;
    }
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(
  LocaleNotifier.new,
);
