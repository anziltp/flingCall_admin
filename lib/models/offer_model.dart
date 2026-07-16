import 'package:cloud_firestore/cloud_firestore.dart';

class OfferModel {
  final String title;
  final DateTime createdate;
  final bool delete;
  final double amount;
  final double coin;
  final DateTime enddate;
  final DateTime startdate;
  final DocumentReference refernce;
  final Map<String, dynamic> topic;

  OfferModel({
    required this.title,
    required this.createdate,
    required this.delete,
    required this.amount,
    required this.coin,
    required this.enddate,
    required this.startdate,
    required this.refernce,
    required this.topic,
  });

  OfferModel copyWith({
    String? title,
    DateTime? createdate,
    bool? delete,
    double? amount,
    double? coin,
    DateTime? enddate,
    DateTime? startdate,
    DocumentReference? refernce,
    Map<String, dynamic>? topic,
  }) =>
      OfferModel(
        title: title ?? this.title,
        createdate: createdate ?? this.createdate,
        delete: delete ?? this.delete,
        amount: amount ?? this.amount,
        coin: coin ?? this.coin,
        enddate: enddate ?? this.enddate,
        startdate: startdate ?? this.startdate,
        refernce: refernce ?? this.refernce,
        topic: topic ?? this.topic,
      );

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> mapData = {
      "title": "",
      "delete": false,
      "amount": 0,
      "coin": 0,
      "createdate": DateTime.now(),
      "enddate": DateTime.now(),
      "startdate": DateTime.now(),
      "refernce": "",
      "topic": {},
    };

    for (var a in mapData.keys) {
      if (!json.keys.contains(a)) {
        json["refernce"].update({a: mapData[a]});
      }
    }

    return OfferModel(
      title: json["title"],
      createdate: json["createdate"].toDate(),
      delete: json["delete"],
      amount: (json["amount"] ?? 0).toDouble(),
      coin: (json["coin"] ?? 0).toDouble(),
      enddate: json["enddate"].toDate(),
      startdate: json["startdate"].toDate(),
      refernce: json["refernce"], 
      topic: json["topic"] ?? {},
    );
  }

  Map<String, dynamic> toJson() => {
        "title": title,
        "createdate": createdate,
        "delete": delete,
        "amount": amount,
        "coin": coin,
        "enddate": enddate,
        "startdate": startdate,
        "refernce": refernce,
        "topic": topic,
      };
}
