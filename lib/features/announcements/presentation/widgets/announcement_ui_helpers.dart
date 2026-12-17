import 'package:material_ui/material_ui.dart';

DateTime toAddisAbabaTime(DateTime date) {
  return date.toUtc().add(const Duration(hours: 3));
}

String formatAnnouncementDate(DateTime date) {
  final localDate = toAddisAbabaTime(date);

  final day = localDate.day.toString().padLeft(2, '0');
  final month = localDate.month.toString().padLeft(2, '0');
  final year = localDate.year.toString();

  final hour = localDate.hour.toString().padLeft(2, '0');
  final minute = localDate.minute.toString().padLeft(2, '0');

  return '$day/$month/$year  $hour:$minute';
}

String formatAnnouncementType(String type) {
  return type
      .split('_')
      .map(
        (word) => word.isEmpty
            ? word
            : '${word[0]}${word.substring(1).toLowerCase()}',
      )
      .join(' ');
}

bool isEmergencyAnnouncement(String type) {
  return type == 'EMERGENCY';
}

Color announcementTypeColor(
  BuildContext context,
  String type,
) {
  final colorScheme = Theme.of(context).colorScheme;

  switch (type) {
    case 'EMERGENCY':
      return colorScheme.error;
    case 'MOURNING':
      return colorScheme.onSurfaceVariant;
    case 'CELEBRATION':
      return colorScheme.primary;
    case 'SHOP_ALERT':
      return colorScheme.tertiary;
    case 'EVENT':
      return colorScheme.secondary;
    default:
      return colorScheme.primary;
  }
}