class Announcement {
  const Announcement({
    required this.id,
    required this.type,
    required this.isPinned,
    required this.originalLang,
    required this.title,
    required this.body,
    required this.language,
    required this.fallbackUsed,
    required this.availableLanguages,
    required this.summary,
    this.aiStatus,
    this.publishedAt,
    this.createdAt,
  });

  final String id;
  final String type;
  final bool isPinned;
  final String originalLang;
  final String title;
  final String body;
  final String language;
  final bool fallbackUsed;
  final List<String> availableLanguages;
  final List<String> summary;
  final String? aiStatus;
  final DateTime? publishedAt;
  final DateTime? createdAt;

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ?? 'GENERAL',
      isPinned: json['isPinned'] == true,
      originalLang: json['originalLang']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
      language: json['language']?.toString() ?? '',
      fallbackUsed: json['fallbackUsed'] == true,
      availableLanguages: (json['availableLanguages'] as List?)
              ?.map((value) => value.toString())
              .toList() ??
          [],
      summary: (json['summary'] as List?)
              ?.map((value) => value.toString())
              .toList() ??
          [],
      aiStatus: json['aiStatus']?.toString(),
      publishedAt: DateTime.tryParse(
        json['publishedAt']?.toString() ?? '',
      ),
      createdAt: DateTime.tryParse(
        json['createdAt']?.toString() ?? '',
      ),
    );
  }
}