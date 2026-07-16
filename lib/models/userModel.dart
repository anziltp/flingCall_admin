import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String name;
  final String nickName;
  final String photoUrl;
  final String email;
  final String uid;
  final String password;
  final bool delete;
  final bool silver;
  final List search;
  final DocumentReference reference;
  final int status;
  final String authId;
  final String phoneNumber;
  final String version;
  final int coins;
  final String userMood;
  final String gender;
  final DateTime createDate;
  final bool emailVerified;
  final String appName;

  UserModel({
    required this.name,
    required this.nickName,
    required this.photoUrl,
    required this.uid,
    required this.reference,
    required this.email,
    required this.password,
    required this.search,
    required this.delete,
    required this.silver,
    required this.status,
    required this.authId,
    required this.phoneNumber,
    required this.version,
    required this.coins,
    required this.userMood,
    required this.gender,
    required this.createDate,
    required this.emailVerified,
    required this.appName,
  });

  UserModel copyWith({
    String? name,
    String? photoUrl,
    String? uid,
    List? search,
    String? email,
    String? password,
    bool? delete,
    bool? silver,
    DocumentReference? reference,
    int? status,
    String? authId,
    String? phoneNumber,
    String? version,
    int? coins,
    String? userMood,
    String? nickName,
    String? gender,
    DateTime? createDate,
    bool? emailVerified,
    String? appName,
  }) {
    return UserModel(
      name: name ?? this.name,
      photoUrl: photoUrl ?? this.photoUrl,
      uid: uid ?? this.uid,
      search: search ?? this.search,
      email: email ?? this.email,
      password: password ?? this.password,
      delete: delete ?? this.delete,
      silver: silver ?? this.silver,
      reference: reference ?? this.reference,
      status: status ?? this.status,
      authId: authId ?? this.authId,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      version: version ?? this.version,
      coins: coins ?? this.coins,
      userMood: userMood ?? this.userMood,
      nickName: nickName ?? this.nickName,
      gender: gender ?? this.gender,
      createDate: createDate ?? this.createDate,
      emailVerified: emailVerified ?? this.emailVerified,
      appName: appName ?? this.appName,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "photoUrl": photoUrl,
      "uid": uid,
      "search": search,
      "email": email,
      "password": password,
      "reference": reference,
      "delete": delete,
      "silver": silver,
      "version": version,
      "phoneNumber": phoneNumber,
      "authId": authId,
      "status": status,
      "coins": coins,
      "userMood": userMood,
      "nickName": nickName,
      "gender": gender,
      "createDate": createDate,
      "emailVerified": emailVerified,
      "appName": appName,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    Map<String, dynamic> mapData = {
      "name": "",
      "photoUrl": "",
      "uid": "",
      "email": "",
      "search": [],
      "password": "",
      "reference": "",
      "delete": false,
      "silver": false,
      "version": "",
      "phoneNumber": "",
      "authId": "",
      "status": 0,
      "coins": 0,
      "userMood": "",
      "nickName": "",
      "gender": "",
      "emailVerified": false,
      "createDate": DateTime.now(),
      "appName": "",
    };
    for (var a in mapData.keys) {
      if (!map.keys.contains(a)) {
        map["reference"].update({
          a: mapData[a],
        });
      }
    }
    return UserModel(
      name: map['name'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      search: map['search'] ?? "",
      password: map['password'] ?? "",
      reference: map["reference"],
      delete: map["delete"] ?? false,
      silver: map["silver"] ?? true,
      version: map["version"] ?? "",
      phoneNumber: map["phoneNumber"] ?? "",
      authId: map["authId"] ?? "",
      status: map["status"] ?? 0,
      coins: map["coins"] ?? 0,
      userMood: map["userMood"] ?? "",
      nickName: map["nickName"] ?? "",
      gender: map["gender"] ?? "",
      emailVerified: map["emailVerified"] ?? false,
      createDate: map["createDate"].toDate(),
      appName: map.containsKey("appName") ? map["appName"] : "Koottukaari",
    );
  }
}
