import 'package:cloud_firestore/cloud_firestore.dart';

class PurchaseHistory {
  final DocumentReference reference;

  final String userId;
  final int coin;
  final double amount;
  final String docId;
  final int status;
  final String narration;
  final String planName;
  final DateTime createdDate;
  final List<String> search;

  PurchaseHistory({
    required this.reference,
    required this.userId,
    required this.coin,
    required this.amount,
    required this.docId,
    required this.status,
    required this.narration,
    required this.planName,
    required this.search,
    required this.createdDate,
  });

  PurchaseHistory copyWith({
    DocumentReference? reference,
    String? userId,
    int? coin,
    double? amount,
    String? docId,
    int? status,
    String? narration,
    String? planName,
    DateTime? createdDate,
    List<String>? search,
  }) =>
      PurchaseHistory(
        reference: reference ?? this.reference,
        createdDate: createdDate ?? this.createdDate,
        userId: userId ?? this.userId,
        coin: coin ?? this.coin,
        amount: amount ?? this.amount,
        docId: docId ?? this.docId,
        status: status ?? this.status,
        narration: narration ?? this.narration,
        planName: planName ?? this.planName,
        search: search ?? this.search,
      );

  factory PurchaseHistory.fromJson(Map<String, dynamic> json) =>
      PurchaseHistory(
        reference: json["reference"],
        userId: json["userId"],
        coin: int.tryParse(json["coin"].toString()) ?? 0,
        amount: double.tryParse(json["amount"].toString()) ?? 0,
        docId: json["docId"],
        status: int.tryParse(json["status"].toString()) ?? 0,
        narration: json["narration"],
        planName: json["planName"],
        createdDate: json["createdDate"].toDate(),
        search: List.from(json["search"]),
      );

  Map<String, dynamic> toJson() => {
        "reference": reference,
        "userId": userId,
        "coin": coin,
        "amount": amount,
        "docId": docId,
        "status": status,
        "narration": narration,
        "planName": planName,
        "createdDate": createdDate,
        "search": search,
      };
}
