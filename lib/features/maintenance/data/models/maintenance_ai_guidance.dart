/// Self-fix guidance returned by the maintenance AI.
///
/// Field names are provisional while the backend runs in AI mock mode.
/// Parsing tolerates common aliases so the UI works with the final shape.
class MaintenanceAiGuidance {
  const MaintenanceAiGuidance({
    required this.canSelfFix,
    required this.riskLevel,
    required this.guidance,
    required this.steps,
    required this.tools,
    this.safetyWarning,
  });

  final bool canSelfFix;
  final String riskLevel;
  final String guidance;
  final List<String> steps;
  final List<String> tools;
  final String? safetyWarning;

  bool get isHighRisk {
    final level = riskLevel.toUpperCase();
    return level == 'HIGH' || level == 'CRITICAL' || level == 'URGENT';
  }

  bool get isMediumRisk => riskLevel.toUpperCase() == 'MEDIUM';

  factory MaintenanceAiGuidance.fromJson(Map<String, dynamic> json) {
    final canSelfFix =
        json['canSelfFix'] == true ||
        json['selfFixable'] == true ||
        json['fixItYourself'] == true;

    final riskLevel = (json['riskLevel'] ??
            json['risk'] ??
            json['severity'] ??
            'MEDIUM')
        .toString()
        .toUpperCase();

    final guidance = (json['guidance'] ??
            json['summary'] ??
            json['advice'] ??
            json['message'] ??
            '')
        .toString();

    final steps = _stringList(
      json['steps'] ?? json['instructions'] ?? json['tips'],
    );

    final tools = _stringList(
      json['tools'] ?? json['requiredTools'] ?? json['items'],
    );

    final rawWarning =
        json['safetyWarning'] ?? json['warning'] ?? json['safety'];
    final safetyWarning = rawWarning == null
        ? null
        : rawWarning.toString().trim().isEmpty
            ? null
            : rawWarning.toString();

    return MaintenanceAiGuidance(
      canSelfFix: canSelfFix,
      riskLevel: riskLevel,
      guidance: guidance,
      steps: steps,
      tools: tools,
      safetyWarning: safetyWarning,
    );
  }

  static List<String> _stringList(Object? value) {
    if (value == null) return const [];
    if (value is String) {
      final trimmed = value.trim();
      return trimmed.isEmpty ? const [] : [trimmed];
    }
    if (value is List) {
      return value
          .map((item) => item?.toString().trim() ?? '')
          .where((item) => item.isNotEmpty)
          .toList();
    }
    return const [];
  }
}