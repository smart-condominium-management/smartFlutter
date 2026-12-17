import 'package:flutter_test/flutter_test.dart';
import 'package:smart_condo_mang/features/announcements/data/models/announcement.dart';
import 'package:smart_condo_mang/features/announcements/presentation/widgets/announcement_ui_helpers.dart';

void main() {
  group('Announcement model', () {
    test('parses announcement JSON correctly', () {
      final announcement = Announcement.fromJson({
        'id': 'announcement-1',
        'type': 'EMERGENCY',
        'isPinned': true,
        'originalLang': 'am',
        'title': 'Water interruption',
        'body': 'Water service will be interrupted.',
        'language': 'en',
        'fallbackUsed': true,
        'availableLanguages': ['am', 'en', 'om'],
        'summary': ['Water interruption', 'Service update'],
        'aiStatus': 'COMPLETED',
        'publishedAt': '2026-12-16T06:00:00.000Z',
        'createdAt': '2026-12-15T06:00:00.000Z',
      });

      expect(announcement.id, 'announcement-1');
      expect(announcement.type, 'EMERGENCY');
      expect(announcement.isPinned, isTrue);
      expect(announcement.originalLang, 'am');
      expect(announcement.title, 'Water interruption');
      expect(announcement.language, 'en');
      expect(announcement.fallbackUsed, isTrue);
      expect(announcement.availableLanguages, ['am', 'en', 'om']);
      expect(announcement.summary, hasLength(2));
      expect(announcement.aiStatus, 'COMPLETED');
      expect(announcement.publishedAt, isNotNull);
      expect(announcement.createdAt, isNotNull);
    });

    test('uses defaults when optional fields are missing', () {
      final announcement = Announcement.fromJson({
        'id': 'announcement-2',
        'title': 'General notice',
        'body': 'A general announcement.',
      });

      expect(announcement.type, 'GENERAL');
      expect(announcement.isPinned, isFalse);
      expect(announcement.fallbackUsed, isFalse);
      expect(announcement.availableLanguages, isEmpty);
      expect(announcement.summary, isEmpty);
      expect(announcement.aiStatus, isNull);
      expect(announcement.publishedAt, isNull);
      expect(announcement.createdAt, isNull);
    });
  });

  group('Announcement UI helpers', () {
    test('formats announcement type labels', () {
      expect(formatAnnouncementType('SHOP_ALERT'), 'Shop Alert');
      expect(formatAnnouncementType('EMERGENCY'), 'Emergency');
      expect(formatAnnouncementType('GENERAL'), 'General');
    });

    test('identifies emergency announcements', () {
      expect(isEmergencyAnnouncement('EMERGENCY'), isTrue);
      expect(isEmergencyAnnouncement('GENERAL'), isFalse);
    });

    test('converts UTC dates to Addis Ababa time', () {
      final utcDate = DateTime.parse('2026-12-16T06:00:00.000Z');

      final result = toAddisAbabaTime(utcDate);

      expect(result.hour, 9);
      expect(result.minute, 0);
    });

    test('formats announcement dates in Addis Ababa time', () {
      final utcDate = DateTime.parse('2026-12-16T06:00:00.000Z');

      expect(
        formatAnnouncementDate(utcDate),
        '16/12/2026  09:00',
      );
    });
  });
}