import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_condo_mang/app.dart';
import 'package:smart_condo_mang/core/theme/theme_provider.dart';
import 'package:smart_condo_mang/l10n/l10n.dart';

void main() {
  testWidgets('Foundation app renders placeholder route and switches locales', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: SmartCondominiumApp()));
    await tester.pumpAndSettle();

    expect(find.text('Smart Condominium'), findsOneWidget);
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('Application foundation is ready.'), findsOneWidget);

    // Switch to Amharic (am).
    await tester.tap(find.text('አማርኛ'));
    await tester.pumpAndSettle();
    expect(find.text('እንኳን ደህና መጡ'), findsOneWidget);

    // Switch to Afaan Oromo (om).
    await tester.tap(find.text('Afaan Oromoo'));
    await tester.pumpAndSettle();
    expect(find.text('Baga nagaan dhuftan'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Theme mode toggles between light and dark', (
    WidgetTester tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const SmartCondominiumApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(container.read(themeModeProvider), ThemeMode.system);

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(container.read(themeModeProvider), ThemeMode.dark);

    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();
    expect(container.read(themeModeProvider), ThemeMode.light);

    expect(
      AppLocaleConfig.supportedLocales.map((l) => l.languageCode).toList(),
      ['en', 'am', 'om'],
    );
  });
}
