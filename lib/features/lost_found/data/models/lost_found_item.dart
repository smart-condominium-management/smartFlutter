class LostFoundMessage {
  const LostFoundMessage({
    required this.id,
    required this.type,
    required this.body,
    this.photoUrl,
    this.senderId,
    this.createdAt,
  });

  final String id;
  final String type;
  final String body;
  final String? photoUrl;
  final String? senderId;
  final DateTime? createdAt;

  factory LostFoundMessage.fromJson(Map<String, dynamic> json) {
    return LostFoundMessage(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ?? 'TEXT',
      body: json['body']?.toString() ??
          json['text']?.toString() ??
          json['message']?.toString() ??
          '',
      photoUrl: json['photoUrl']?.toString(),
      senderId: json['senderId']?.toString() ??
          (json['sender'] is Map ? json['sender']['id']?.toString() : null),
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? ''),
    );
  }
}

class LostFoundItem {
  const LostFoundItem({
    required this.id,
    required this.type,
    required this.category,
    required this.title,
    required this.description,
    required this.status,
    required this.location,
    this.photoUrl,
    this.date,
    this.createdAt,
    this.reporterId,
    this.reporterName,
    this.claimantId,
  });

  final String id;
  final String type;
  final String category;
  final String title;
  final String description;
  final String status;
  final String location;
  final String? photoUrl;
  final DateTime? date;
  final DateTime? createdAt;
  final String? reporterId;
  final String? reporterName;
  final String? claimantId;

  factory LostFoundItem.fromJson(Map<String, dynamic> json) {
    final reporter = json['reporter'];

    return LostFoundItem(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ?? 'LOST',
      category: json['category']?.toString() ?? 'OTHER',
      title: _pick(json, 'title'),
      description: _pick(json, 'description'),
      status: json['status']?.toString() ?? 'OPEN',
      location: json['location']?.toString() ?? '',
      photoUrl: json['photoUrl']?.toString(),
      date: DateTime.tryParse(
        json['dateLostFound']?.toString() ??
            json['date']?.toString() ??
            '',
      ),
      createdAt: DateTime.tryParse(
        json['createdAt']?.toString() ?? '',
      ),
      reporterId: json['reporterId']?.toString(),
      reporterName: reporter is Map
          ? reporter['fullName']?.toString()
          : json['reporterName']?.toString(),
      claimantId: json['claimedById']?.toString() ??
          json['claimantId']?.toString(),
    );
  }

  /// Reads `fieldEn` / `fieldAm` / `fieldOm` (preferring the original language
  /// and English), falling back to plain `field` if present.
  static String _pick(Map<String, dynamic> json, String field) {
    final original = json['originalLang']?.toString().toUpperCase();

    final candidates = <String?>[
      if (original != null) json['$field$original']?.toString(),
      json['${field}En']?.toString(),
      json['${field}Am']?.toString(),
      json['${field}Om']?.toString(),
      json[field]?.toString(),
    ];

    for (final value in candidates) {
      if (value != null && value.isNotEmpty) return value;
    }
    return '';
  }
}