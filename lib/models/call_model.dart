import 'package:cloud_firestore/cloud_firestore.dart';

class CallModel {
  final bool accepted;
  final bool active;
  final bool ended;
  final int availableCoin;
  final String callToken;
  final String hostId;
  final String userId;
  final int coinPerSec;
  final int coinUsed;
  final bool connected;
  final String id;
  final bool rejected;
  final bool silver;
  final bool isVideo;
  final String rejectedBy;
  final String response;
  final String status;
  final String title;
  final String endReason;
  final String endBy;
  final String endedBy;
  final List<String> tokens;
  final String username;
  final DateTime createdDate;
  DateTime? acceptedTime;
  DateTime? endTime;
  DateTime? rejectedTime;
  final DocumentReference reference;

  CallModel({
    required this.accepted,
    required this.active,
    required this.ended,
    required this.availableCoin,
    required this.callToken,
    required this.hostId,
    required this.userId,
    required this.coinPerSec,
    required this.coinUsed,
    required this.connected,
    required this.id,
    required this.rejected,
    required this.rejectedBy,
    required this.response,
    required this.status,
    required this.title,
    required this.tokens,
    required this.username,
    required this.createdDate,
    required this.acceptedTime,
    required this.endTime,
    required this.rejectedTime,
    required this.reference,
    required this.silver,
    required this.isVideo,
    required this.endReason,
    required this.endBy,
    required this.endedBy,
  });
  CallModel copyWith({
    bool? accepted,
    bool? active,
    bool? ended,
    int? availableCoin,
    String? callToken,
    String? hostId,
    String? userId,
    int? coinPerSec,
    int? coinUsed,
    bool? connected,
    String? id,
    bool? rejected,
    String? rejectedBy,
    String? response,
    String? status,
    String? title,
    List<String>? tokens,
    String? username,
    DateTime? createdDate,
    DateTime? acceptedTime,
    DateTime? endTime,
    DateTime? rejectedTime,
    DocumentReference? reference,
    bool? silver,
    bool? isVideo,
    String? endReason,
    String? endBy,
    String? endedBy,
  }) =>
      CallModel(
        accepted: accepted ?? this.accepted,
        active: active ?? this.active,
        ended: ended ?? this.ended,
        availableCoin: availableCoin ?? this.availableCoin,
        callToken: callToken ?? this.callToken,
        hostId: hostId ?? this.hostId,
        userId: userId ?? this.userId,
        coinPerSec: coinPerSec ?? this.coinPerSec,
        coinUsed: coinUsed ?? this.coinUsed,
        connected: connected ?? this.connected,
        id: id ?? this.id,
        rejected: rejected ?? this.rejected,
        rejectedBy: rejectedBy ?? this.rejectedBy,
        response: response ?? this.response,
        status: status ?? this.status,
        title: title ?? this.title,
        tokens: tokens ?? this.tokens,
        username: username ?? this.username,
        acceptedTime: acceptedTime ?? this.acceptedTime,
        endTime: endTime ?? this.endTime,
        createdDate: createdDate ?? this.createdDate,
        rejectedTime: rejectedTime ?? this.rejectedTime,
        reference: reference ?? this.reference,
        silver: silver ?? this.silver,
        isVideo: isVideo ?? this.isVideo,
        endReason: endReason ?? this.endReason,
        endBy: endBy ?? this.endBy,
        endedBy: endedBy ?? this.endedBy,
        );

  factory CallModel.fromJson(Map<String, dynamic> json) {
    // Map<String, dynamic> mapData = {
    //   "accepted": false,
    //   "active": false,
    //   "ended": false,
    //   "availableCoin": 0,
    //   "callToken": "",
    //   "hostId": "",
    //   "userId": "",
    //   "coinPerSec": 0,
    //   "coinUsed": 0,
    //   "connected": false,
    //   "id": "",
    //   "rejected": false,
    //   "rejectedBy": "",
    //   "response": "",
    //   "status": "",
    //   "title": "",
    //   "tokens": [],
    //   "username": "",
    //   "createdDate": DateTime.now(),
    //   "acceptedTime": DateTime.now(),
    //   "endTime": DateTime.now(),
    //   "rejectedTime": DateTime.now(),
    //   "reference": "",
    //   "silver": false,
    // };
    // for (var a in mapData.keys) {
    //   if (!json.keys.contains(a)) {
    //     json["reference"].update({
    //       a: mapData[a],
    //     });
    //   }
    // }

    return CallModel(
      accepted: json["accepted"],
      active: json["active"],
      ended: json["ended"],
      availableCoin: int.tryParse(json["availableCoin"].toString()) ?? 0,
      callToken: json["callToken"],
      hostId: json["hostId"],
      userId: json["userId"],
      coinPerSec: int.tryParse(json["coinPerSec"].toString()) ?? 0,
      coinUsed: int.tryParse(json["coinUsed"].toString()) ?? 0,
      connected: json["connected"],
      id: json["id"],
      rejected: json["rejected"],
      rejectedBy: json["rejectedBy"],
      response: json["response"],
      status: json["status"],
      title: json["title"],
      tokens: List.from(json["tokens"] ?? []),
      username: json["username"],
      createdDate: json["createdDate"].toDate(),
      acceptedTime: json["acceptedTime"] != null
          ? json["acceptedTime"].toDate()
          : DateTime.now(),
      endTime:
          json["endTime"] != null ? json["endTime"].toDate() : DateTime.now(),
      rejectedTime: json["rejectedTime"] != null
          ? json["rejectedTime"].toDate()
          : DateTime.now(),
      reference: json["reference"],
      silver: json["silver"],
      isVideo: json["isVideo"],
      endReason: json["endReason"] ?? "",
      endBy: json["endBy"] ?? "",
      endedBy: json["endedBy"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "accepted": accepted,
        "active": active,
        "ended": ended,
        "availableCoin": availableCoin,
        "callToken": callToken,
        "hostId": hostId,
        "userId": userId,
        "coinPerSec": coinPerSec,
        "coinUsed": coinUsed,
        "connected": connected,
        "id": id,
        "rejected": rejected,
        "rejectedBy": rejectedBy,
        "response": response,
        "status": status,
        "title": title,
        "tokens": tokens,
        "username": username,
        "createdDate": createdDate,
        "acceptedTime": acceptedTime,
        "endTime": endTime,
        "rejectedTime": rejectedTime,
        "reference": reference,
        "silver": silver,
        "isVideo": isVideo,
        "endReason": endReason,
        "endBy": endBy,
        "endedBy": endedBy,
      };
}
