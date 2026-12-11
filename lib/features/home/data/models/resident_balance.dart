
class ResidentBalance {
  const ResidentBalance({
    required this.unit,
    required this.currency,
    required this.outstandingBalance,
    required this.treasuryAccount,
    required this.openCharges,
  });

  final ResidentUnit unit;
  final String currency;
  final String outstandingBalance;
  final TreasuryAccount treasuryAccount;
  final List<OpenCharge> openCharges;

  factory ResidentBalance.fromJson(Map<String, dynamic> json) {
    return ResidentBalance(
      unit: ResidentUnit.fromJson(
        Map<String, dynamic>.from(json['unit'] as Map),
      ),
      currency: json['currency']?.toString() ?? 'ETB',
      outstandingBalance: json['outstandingBalance'].toString(),
      treasuryAccount: TreasuryAccount.fromJson(
        Map<String, dynamic>.from(json['treasuryAccount'] as Map),
      ),
      openCharges: (json['openCharges'] as List<dynamic>? ?? [])
          .map(
            (item) => OpenCharge.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList(),
    );
  }
}

class ResidentUnit {
  const ResidentUnit({
    required this.id,
    required this.label,
  });

  final String id;
  final String label;

  factory ResidentUnit.fromJson(Map<String, dynamic> json) {
    return ResidentUnit(
      id: json['id'].toString(),
      label: json['label'].toString(),
    );
  }
}

class TreasuryAccount {
  const TreasuryAccount({
    required this.bankName,
    required this.accountNumber,
    required this.accountName,
  });

  final String bankName;
  final String accountNumber;
  final String accountName;

  factory TreasuryAccount.fromJson(Map<String, dynamic> json) {
    return TreasuryAccount(
      bankName: json['bankName'].toString(),
      accountNumber: json['accountNumber'].toString(),
      accountName: json['accountName'].toString(),
    );
  }
}

class OpenCharge {
  const OpenCharge({
    required this.id,
    required this.type,
    required this.period,
    required this.amount,
    required this.paidAmount,
    required this.status,
  });

  final String id;
  final String type;
  final String period;
  final String amount;
  final String paidAmount;
  final String status;

  factory OpenCharge.fromJson(Map<String, dynamic> json) {
    return OpenCharge(
      id: json['id'].toString(),
      type: json['type'].toString(),
      period: json['period'].toString(),
      amount: json['amount'].toString(),
      paidAmount: json['paidAmount'].toString(),
      status: json['status'].toString(),
    );
  }
}
