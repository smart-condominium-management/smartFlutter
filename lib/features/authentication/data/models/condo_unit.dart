class CondoUnit {
  const CondoUnit({
    required this.id,
    required this.label,
    this.blockName,
    this.floorNo,
    this.unitNo,
  });

  final String id;
  final String label;
  final String? blockName;
  final int? floorNo;
  final String? unitNo;

  factory CondoUnit.fromJson(Map<String, dynamic> json) {
    final block = json['block'];
    final blockName = json['blockName']?.toString() ??
        (block is Map ? block['name']?.toString() : null);
    final floorNo = (json['floorNo'] as num?)?.toInt();
    final unitNo = json['unitNo']?.toString();

    final builtLabel = json['label']?.toString() ??
        [
          if (blockName != null && blockName.isNotEmpty) blockName,
          if (floorNo != null) 'Floor $floorNo',
          if (unitNo != null && unitNo.isNotEmpty) 'Unit $unitNo',
        ].join(' - ');

    return CondoUnit(
      id: json['id']?.toString() ?? '',
      label: builtLabel,
      blockName: blockName,
      floorNo: floorNo,
      unitNo: unitNo,
    );
  }
}

class CondoBlockUnits {
  const CondoBlockUnits({
    required this.blockId,
    required this.blockName,
    required this.units,
  });

  final String blockId;
  final String blockName;
  final List<CondoUnit> units;

  factory CondoBlockUnits.fromJson(Map<String, dynamic> json) {
    final rawUnits = json['units'];
    return CondoBlockUnits(
      blockId: json['id']?.toString() ?? '',
      blockName: json['name']?.toString() ?? '',
      units: rawUnits is List
          ? rawUnits
              .whereType<Map>()
              .map(
                (u) => CondoUnit.fromJson(
                  Map<String, dynamic>.from(u),
                ),
              )
              .toList()
          : const [],
    );
  }
}