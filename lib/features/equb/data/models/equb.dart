class EqubMember {
  const EqubMember({
    required this.userId,
    required this.fullName,
    required this.status,
    this.unitLabel,
  });

  final String userId;
  final String fullName;
  final String status;
  final String? unitLabel;

  factory EqubMember.fromJson(Map<String, dynamic> json) {
    return EqubMember(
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

class Equb {
  const Equb({
    required this.id,
    required this.name,
    required this.cycleDays,
    required this.amount,
    required this.maxMembers,
    required this.minMembers,
    required this.status,
    required this.creatorId,
    this.currency = 'ETB',
    this.membersCount = 0,
    this.approvedMembersCount = 0,
    this.myStatus,
    this.nextDrawDate,
    this.isCreator = false,
    this.members = const [],
  });

  final String id;
  final String name;
  final int cycleDays;
  final String amount;
  final int maxMembers;
  final int minMembers;
  final String status;
  final String creatorId;
  final String currency;
  final int membersCount;
  final int approvedMembersCount;
  final String? myStatus;
  final DateTime? nextDrawDate;
  final bool isCreator;
  final List<EqubMember> members;

  factory Equb.fromJson(Map<String, dynamic> json) {
    final rawMembers = json['members'];
    return Equb(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      cycleDays: (json['cycleDays'] as num?)?.toInt() ?? 0,
      amount: json['amount']?.toString() ?? '0.00',
      maxMembers: (json['maxMembers'] as num?)?.toInt() ?? 0,
      minMembers: (json['minMembers'] as num?)?.toInt() ?? 2,
      status: json['status']?.toString() ?? 'OPEN',
      creatorId: json['creatorId']?.toString() ??
          json['ownerId']?.toString() ??
          json['createdById']?.toString() ??
          '',
      currency: json['currency']?.toString() ?? 'ETB',
      membersCount: (json['membersCount'] as num?)?.toInt() ??
          (rawMembers is List ? rawMembers.length : 0),
      approvedMembersCount:
          (json['approvedMembersCount'] as num?)?.toInt() ?? 0,
      myStatus: json['myStatus']?.toString() ??
          json['membershipStatus']?.toString(),
      nextDrawDate: DateTime.tryParse(
        json['nextDrawDate']?.toString() ?? '',
      ),
      isCreator: json['isCreator'] == true,
      members: rawMembers is List
          ? rawMembers
              .whereType<Map>()
              .map(
                (m) => EqubMember.fromJson(
                  Map<String, dynamic>.from(m),
                ),
              )
              .toList()
          : const [],
    );
  }
}

class EqubRound {
  const EqubRound({
    required this.roundNo,
    required this.status,
    required this.dueDate,
    this.contributionsPaid = 0,
    this.candidateCount = 0,
    this.winnerName,
    this.payoutAmount,
    this.drawSeedHash,
  });

  final int roundNo;
  final String status;
  final DateTime? dueDate;
  final int contributionsPaid;
  final int candidateCount;
  final String? winnerName;
  final String? payoutAmount;
  final String? drawSeedHash;

  factory EqubRound.fromJson(Map<String, dynamic> json) {
    final winner = json['winner'];
    return EqubRound(
      roundNo: (json['roundNo'] as num?)?.toInt() ?? 0,
      status: json['status']?.toString() ?? 'SCHEDULED',
      dueDate: DateTime.tryParse(json['dueDate']?.toString() ?? ''),
      contributionsPaid:
          (json['contributionsPaid'] as num?)?.toInt() ?? 0,
      candidateCount: (json['candidateCount'] as num?)?.toInt() ?? 0,
      winnerName: winner is Map
          ? winner['fullName']?.toString()
          : json['winnerName']?.toString(),
      payoutAmount: json['payoutAmount']?.toString(),
      drawSeedHash: json['drawSeedHash']?.toString(),
    );
  }
}