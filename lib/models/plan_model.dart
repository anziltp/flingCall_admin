import 'package:cloud_firestore/cloud_firestore.dart';

class PlanModel {
  final double amount;
  final double offerAmount;
  final double coins;
  final int status;
  final int slNumber;

  final bool delete;

  final String id;
  final String name;
  final DateTime createdDate;
  final DocumentReference reference;
  final List<String> search;
  final String appName;
  final bool android;
  final bool ios;
final double newUserExtraCoin;
  PlanModel({
    required this.amount,
    required this.offerAmount,
    required this.coins,
    required this.delete,
    required this.id,
    required this.createdDate,
    required this.reference,
    required this.status,
    required this.name,
    required this.slNumber,
    required this.search,
    required this.appName,
    required this.android,
    required this.ios,
    required this.newUserExtraCoin,
  });

  PlanModel copyWith({
    double? amount,
    double? coins,
    double? offerAmount,
    bool? delete,
    int? status,
    int? slNumber,
    List<String>? search,
    String? id,
    String? name,
    DateTime? createdDate,
    DocumentReference? reference,
    String? appName,
    bool? android,
    bool? ios,
    double? newUserExtraCoin,
  }) =>
      PlanModel(
        status: status ?? this.status,
        amount: amount ?? this.amount,
        offerAmount: offerAmount ?? this.offerAmount,
        coins: coins ?? this.coins,
        delete: delete ?? this.delete,
        slNumber: slNumber ?? this.slNumber,
        name: name ?? this.name,
        id: id ?? this.id,
        createdDate: createdDate ?? this.createdDate,
        reference: reference ?? this.reference,
        search: search ?? this.search,
        appName: appName ?? this.appName,
        android: android ?? this.android,
        ios: ios ?? this.ios,
        newUserExtraCoin: newUserExtraCoin ?? this.newUserExtraCoin,
      );

  factory PlanModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> mapData = {
      "amount": 0,
      "slNumber": 0,
      "coins": 0,
      "offerAmount": 0,
      "delete": false,
      "id": "",
      "search": [],
      "createdDate": DateTime.now(),
      "reference": "",
      "name": "",
      "status": 0,
      "appName": "",
      "android": false,
      "ios": false,
      "newUserExtraCoin": 0,
    };

    for (var a in mapData.keys) {
      if (!json.keys.contains(a)) {
        json["reference"].update({a: mapData[a]});
      }
    }

    return PlanModel(
      amount: json["amount"],
      offerAmount: json["offerAmount"],
      coins: json["coins"],
      delete: json["delete"],
      id: json["id"],
      createdDate: json["createdDate"].toDate(),
      reference: json["reference"],
      status: json["status"],
      slNumber: json["slNumber"],
      name: json["name"],
      search: List.from(json["search"]),
      appName: json["appName"],
      android: json["android"],
      ios: json["ios"],
      newUserExtraCoin: json["newUserExtraCoin"],
    );
  }

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "coins": coins,
        "delete": delete,
        "status": status,
        "search": search,
        "slNumber": slNumber,
        "id": id,
        "createdDate": createdDate,
        "reference": reference,
        "name": name,
        "offerAmount": offerAmount,
        "appName": appName,
        "android": android,
        "ios": ios,
        "newUserExtraCoin": newUserExtraCoin,
      };
}
