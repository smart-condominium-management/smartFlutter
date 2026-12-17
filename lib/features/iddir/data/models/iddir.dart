class IddirMember {
  const IddirMember({
    required this.userId,
    required this.fullName,
    required this.status,
    this.unitLabel,
  });

  final String userId;
  final String fullName;
  final String status;
  final String? unitLabel;

  factory IddirMember.fromJson(Map<String, dynamic> json) {
    return IddirMember(
      userId: json['userId']?.toString() ?? json['id']?.toString() ?? '',
      fullName: json['fullName']?.toString() ??
          json['user']?['fullName']?.toString() ??
          '',
      status: json['status']?.toString() ?? 'REQUESTED',
      unitLabel: json['unitLabel']?.toString() ??
          json['user']?['unit']?['label']?.toString(),
    );
  }
}

class Iddir {
  const Iddir({
    required this.id,
    required this.name,
    required this.monthlyDue,
    required this.status,
    this.currency = 'ETB',
    this.leaderId,
    this.leaderName,
    this.membersCount = 0,
    this.approvedMembersCount = 0,
    this.myStatus,
    this.isLeader = false,
    this.members = const [],
  });

  final String id;
  final String name;
  final String monthlyDue;
  final String status;
  final String currency;
  final String? leaderId;
  final String? leaderName;
  final int membersCount;
  final int approvedMembersCount;
  final String? myStatus;
  final bool isLeader;
  final List<IddirMember> members;

  factory Iddir.fromJson(Map<String, dynamic> json) {
    final rawMembers = json['members'];
    final leader = json['leader'];
    return Iddir(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      monthlyDue: json['monthlyDue']?.toString() ??
          json['monthlyDueAmount']?.toString() ??
          '0.00',
      status: json['status']?.toString() ?? 'ACTIVE',
      currency: json['currency']?.toString() ?? 'ETB',
      leaderId: json['leaderId']?.toString() ??
          (leader is Map ? leader['id']?.toString() : null),
      leaderName: leader is Map
          ? leader['fullName']?.toString()
          : json['leaderName']?.toString(),
      membersCount: (json['membersCount'] as num?)?.toInt() ??
          (rawMembers is List ? rawMembers.length : 0),
      approvedMembersCount:
          (json['approvedMembersCount'] as num?)?.toInt() ?? 0,
      myStatus: json['myStatus']?.toString() ??
          json['membershipStatus']?.toString(),
      isLeader: json['isLeader'] == true,
      members: rawMembers is List
          ? rawMembers
              .whereType<Map>()
              .map(
                (m) => IddirMember.fromJson(
                  Map<String, dynamic>.from(m),
                ),
              )
              .toList()
          : const [],
    );
  }
}

class IddirClaim {
  const IddirClaim({
    required this.id,
    required this.type,
    required this.status,
    required this.amountRequested,
    this.amountApproved,
    this.reason,
    this.adminNote,
    this.claimantName,
    this.createdAt,
  });

  final String id;
  final String type;
  final String status;
  final String amountRequested;
  final String? amountApproved;
  final String? reason;
  final String? adminNote;
  final String? claimantName;
  final DateTime? createdAt;

  factory IddirClaim.fromJson(Map<String, dynamic> json) {
    final claimant = json['claimant'] ?? json['member'];
    return IddirClaim(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ?? 'OTHER',
      status: json['status']?.toString() ?? 'SUBMITTED',
      amountRequested: json['amountRequested']?.toString() ??
          json['amount']?.toString() ??
          '0.00',
      amountApproved: json['amountApproved']?.toString(),
      reason: json['reason']?.toString(),
      adminNote: json['adminNote']?.toString(),
      claimantName: claimant is Map
          ? claimant['fullName']?.toString()
          : json['claimantName']?.toString(),
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? ''),
    );
  }
}