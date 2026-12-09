
class AuthUser {
  const AuthUser({
    required this.id,
    required this.fullName,
    required this.roles,
    required this.preferredLanguage,
    required this.condo,
    required this.unit,
  });

  final String id;
  final String fullName;
  final List<String> roles;
  final String preferredLanguage;
  final CondoInfo condo;
  final UnitInfo unit;

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      roles: List<String>.from(json['roles'] as List),
      preferredLanguage: json['preferredLanguage'] as String,
      condo: CondoInfo.fromJson(
        json['condo'] as Map<String, dynamic>,
      ),
      unit: UnitInfo.fromJson(
        json['unit'] as Map<String, dynamic>,
      ),
    );
  }
}

class CondoInfo {
  const CondoInfo({
    required this.id,
    required this.name,
    required this.code,
  });

  final String id;
  final String name;
  final String code;

  factory CondoInfo.fromJson(Map<String, dynamic> json) {
    return CondoInfo(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
    );
  }
}

class UnitInfo {
  const UnitInfo({
    required this.id,
    required this.label,
  });

  final String id;
  final String label;

  factory UnitInfo.fromJson(Map<String, dynamic> json) {
    return UnitInfo(
      id: json['id'] as String,
      label: json['label'] as String,
    );
  }
}
