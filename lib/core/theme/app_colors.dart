import 'package:material_ui/material_ui.dart';

/// Centralized color palette for Smart Condominium light and dark themes.
class AppColors {
  AppColors._();

  // Brand & architectural accents
  static const Color primary = Color(0xFF0F4C5C);
  static const Color primaryContainerLight = Color(0xFFD2EEF5);
  static const Color onPrimaryContainerLight = Color(0xFF06252E);
  static const Color primaryDark = Color(0xFF6CC4D9);
  static const Color primaryContainerDark = Color(0xFF0B3A47);
  static const Color onPrimaryContainerDark = Color(0xFFD2EEF5);

  static const Color secondary = Color(0xFFD97706);
  static const Color secondaryContainerLight = Color(0xFFFEF0D6);
  static const Color onSecondaryContainerLight = Color(0xFF422006);
  static const Color secondaryDark = Color(0xFFFBBF24);
  static const Color secondaryContainerDark = Color(0xFF543005);
  static const Color onSecondaryContainerDark = Color(0xFFFEF0D6);

  // Neutral surfaces & borders
  static const Color backgroundLight = Color(0xFFF6F8FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceVariantLight = Color(0xFFEEF2F6);
  static const Color onSurfaceLight = Color(0xFF111827);
  static const Color onSurfaceMutedLight = Color(0xFF4B5563);
  static const Color outlineLight = Color(0xFFD1D5DB);

  static const Color backgroundDark = Color(0xFF0B1117);
  static const Color surfaceDark = Color(0xFF131B24);
  static const Color surfaceVariantDark = Color(0xFF1E2936);
  static const Color onSurfaceDark = Color(0xFFF3F4F6);
  static const Color onSurfaceMutedDark = Color(0xFF9CA3AF);
  static const Color outlineDark = Color(0xFF334155);

  // Semantic statuses
  static const Color success = Color(0xFF15803D);
  static const Color warning = Color(0xFFB45309);
  static const Color errorLight = Color(0xFFDC2626);
  static const Color errorDark = Color(0xFFF87171);
}
