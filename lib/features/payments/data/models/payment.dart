
class Payment {
  const Payment({
    required this.id,
    required this.status,
    required this.referenceNumber,
    required this.amount,
    required this.method,
    required this.createdAt,
  });

  final String id;
  final String status;
  final String referenceNumber;
  final String amount;
  final String method;
  final DateTime createdAt;

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'].toString(),
      status: json['status'].toString(),
      referenceNumber: json['referenceNumber'].toString(),
      amount: json['amount'].toString(),
      method: json['method'].toString(),
      createdAt: DateTime.parse(json['createdAt'].toString()),
    );
  }
}
