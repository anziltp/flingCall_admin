import 'package:cloud_firestore/cloud_firestore.dart';

class CoinWallet {
  final DocumentReference reference;

  final String hostId;
  final String userId;
  // final String planId;
  final int coin;
  final int invoiceNo;
  final double amount;
  final String docId;
  final int status;
  final String narration;
  final String adminId;
  final DateTime createdDate;
  final List<String> search;

  CoinWallet({
    required this.reference,
    required this.hostId,
    required this.userId,
    // required this.planId,
    required this.coin,
    required this.invoiceNo,
    required this.amount,
    required this.docId,
    required this.status,
    required this.narration,
    required this.adminId,
    required this.search,
    required this.createdDate,
  });

  CoinWallet copyWith({
    DocumentReference? reference,
    String? hostId,
    String? userId,
    // String? planId,
    int? coin,
    int? invoiceNo,
    double? amount,
    String? docId,
    int? status,
    String? narration,
    String? adminId,
    DateTime? createdDate,
    List<String>? search,
  }) =>
      CoinWallet(
        reference: reference ?? this.reference,
        createdDate: createdDate ?? this.createdDate,
        hostId: hostId ?? this.hostId,
        userId: userId ?? this.userId,
        // planId: planId ?? this.planId,
        coin: coin ?? this.coin,
        invoiceNo: invoiceNo ?? this.invoiceNo,
        amount: amount ?? this.amount,
        docId: docId ?? this.docId,
        status: status ?? this.status,
        narration: narration ?? this.narration,
        adminId: adminId ?? this.adminId,
        search: search ?? this.search,
      );

  factory CoinWallet.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> mapData = {
      "reference": '',
      "hostId": '',
      "userId": '',
      // "planId": '',
      "coin": 0,
      "invoiceNo": 0,
      "amount": 0,
      "docId": '',
      "status": 0,
      "narration": "",
      "adminId": "",
      "search": [],
      "createdDate": DateTime.now(),
    };

    for (var a in mapData.keys) {
      if (!json.keys.contains(a)) {
        json["reference"].update({a: mapData[a]});
      }
    }
    return CoinWallet(
      reference: json["reference"],
      hostId: json["hostId"],
      userId: json["userId"],
      // planId: json["planId"],
      coin: int.tryParse(json["coin"].toString()) ?? 0,
      invoiceNo: int.tryParse(json["invoiceNo"].toString()) ?? 0,
      amount: double.tryParse(json["amount"].toString()) ?? 0,
      docId: json["docId"],
      status: int.tryParse(json["status"].toString()) ?? 0,
      narration: json["narration"],
      adminId: json["adminId"],
      createdDate: json["createdDate"].toDate(),
      search: List.from(json["search"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "reference": reference,
        "hostId": hostId,
        "userId": userId,
        // "planId": planId,
        "coin": coin,
        "invoiceNo": invoiceNo,
        "amount": amount,
        "docId": docId,
        "status": status,
        "narration": narration,
        "adminId": adminId,
        "createdDate": createdDate,
        "search": search,
      };
}
