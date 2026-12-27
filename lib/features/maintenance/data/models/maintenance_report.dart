import 'maintenance_ai_guidance.dart';

class MaintenanceReport {
  const MaintenanceReport({
    required this.id,
    required this.title,
    required this.status,
    this.description,
    this.priority,
    this.category,
    this.aiCategory,
    this.aiPriority,
    this.aiConfidence,
    this.aiReason,
    this.triageStatus,
    this.photoUrl,
    this.createdAt,
    this.aiGuidance,
  });

  final String id;
  final String title;
  final String status;
  final String? description;
  final String? priority;
  final String? category;
  final String? aiCategory;
  final String? aiPriority;
  final double? aiConfidence;
  final String? aiReason;
  final String? triageStatus;
  final String? photoUrl;
  final DateTime? createdAt;
  final MaintenanceAiGuidance? aiGuidance;

  factory MaintenanceReport.fromJson(Map<String, dynamic> json) {
    final rawGuidance =
        json['aiGuidance'] ?? json['guidance'] ?? json['selfFixGuidance'];

    return MaintenanceReport(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      status: json['status']?.toString() ?? 'REPORTED',
      description: json['description']?.toString(),
      priority: json['priority']?.toString(),
      category: json['category']?.toString(),
      aiCategory: json['aiCategory']?.toString(),
      aiPriority: json['aiPriority']?.toString(),
      aiConfidence: json['aiConfidence'] is num
          ? (json['aiConfidence'] as num).toDouble()
          : null,
      aiReason: json['aiReason']?.toString(),
      triageStatus: json['triageStatus']?.toString() ??
          json['aiStatus']?.toString(),
      photoUrl: json['photoUrl']?.toString(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.tryParse(json['createdAt'].toString()),
      aiGuidance: rawGuidance is Map
          ? MaintenanceAiGuidance.fromJson(
              Map<String, dynamic>.from(rawGuidance),
            )
          : null,
    );
  }
}