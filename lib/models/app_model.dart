import 'package:cloud_firestore/cloud_firestore.dart';

class AppModel {
  final DateTime createdTime;
  final String appName;
  final String androidVersion;
  final String iosVersion;
  final String releaseVersion;
  final String releaseVersionIOS;
  final bool androidUpdate;
  final bool iosUpdate;
  final List<String> banners;
  final String playStoreUrl;
  final String appStoreUrl;
  final String privacyPolicyUrl;
  final String termsAndConditionsUrl;
  final String refundPolicyUrl;
  final bool videoCall;
  final String supportNumber;
  final int welcomeBonus;
  final int welcomeBonusIOS;
  final int paymentGateway;
  final int paymentGatewayIOS;
  final DocumentReference reference;
  final String supportNumberIOS;
  final bool agora;
  final bool hideCoin;

  AppModel({
    required this.reference,
    required this.createdTime,
    required this.androidUpdate,
    required this.androidVersion,
    required this.appName,
    required this.appStoreUrl,
    required this.banners,
    required this.playStoreUrl,
    required this.privacyPolicyUrl,
    required this.refundPolicyUrl,
    required this.releaseVersion,
    required this.supportNumber,
    required this.termsAndConditionsUrl,
    required this.welcomeBonus,
    required this.welcomeBonusIOS,
    required this.paymentGateway,
    required this.paymentGatewayIOS,
    required this.videoCall,
    required this.iosVersion,
    required this.iosUpdate,
    required this.supportNumberIOS,
    required this.agora,
    required this.hideCoin,
    required this.releaseVersionIOS,
  });

  AppModel copyWith({
    DateTime? createdTime,
    String? appName,
    String? androidVersion,
    String? releaseVersion,
    bool? androidUpdate,
    bool? videoCall,
    List<String>? banners,
    String? playStoreUrl,
    String? appStoreUrl,
    String? privacyPolicyUrl,
    String? termsAndConditionsUrl,
    String? refundPolicyUrl,
    String? supportNumber,
    int? welcomeBonus,
    int? welcomeBonusIOS,
    int? paymentGateway,
    int? paymentGatewayIOS,
    DocumentReference? reference,
    String? iosVersion,
    bool? iosUpdate,
    String? supportNumberIOS,
    bool? agora,
    bool? hideCoin,
    String? releaseVersionIOS,
  }) {
    return AppModel(
      createdTime: createdTime ?? this.createdTime,
      androidUpdate: androidUpdate ?? this.androidUpdate,
      androidVersion: androidVersion ?? this.androidVersion,
      reference: reference ?? this.reference,
      appName: appName ?? this.appName,
      appStoreUrl: appStoreUrl ?? this.appStoreUrl,
      banners: banners ?? this.banners,
      playStoreUrl: playStoreUrl ?? this.playStoreUrl,
      privacyPolicyUrl: privacyPolicyUrl ?? this.privacyPolicyUrl,
      refundPolicyUrl: refundPolicyUrl ?? this.refundPolicyUrl,
      releaseVersion: releaseVersion ?? this.releaseVersion,
      supportNumber: supportNumber ?? this.supportNumber,
      termsAndConditionsUrl:
          termsAndConditionsUrl ?? this.termsAndConditionsUrl,
      welcomeBonus: welcomeBonus ?? this.welcomeBonus,
      welcomeBonusIOS: welcomeBonusIOS ?? this.welcomeBonusIOS,
      paymentGateway: paymentGateway ?? this.paymentGateway,
      paymentGatewayIOS: paymentGatewayIOS ?? this.paymentGatewayIOS,
      videoCall: videoCall ?? this.videoCall,
      iosVersion: iosVersion ?? this.iosVersion,
      iosUpdate: iosUpdate ?? this.iosUpdate,
      supportNumberIOS: supportNumberIOS ?? this.supportNumberIOS,
      agora: agora ?? this.agora,
      hideCoin: hideCoin ?? this.hideCoin,
      releaseVersionIOS: releaseVersionIOS ?? this.releaseVersionIOS,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "reference": reference,
      "createdTime": createdTime,
      "androidUpdate": androidUpdate,
      "androidVersion": androidVersion,
      "appName": appName,
      "appStoreUrl": appStoreUrl,
      "banners": banners,
      "playStoreUrl": playStoreUrl,
      "privacyPolicyUrl": privacyPolicyUrl,
      "refundPolicyUrl": refundPolicyUrl,
      "releaseVersion": releaseVersion,
      "supportNumber": supportNumber,
      "termsAndConditionsUrl": termsAndConditionsUrl,
      "welcomeBonus": welcomeBonus,
      "welcomeBonusIOS": welcomeBonusIOS,
      "paymentGateway": paymentGateway,
      "paymentGatewayIOS": paymentGatewayIOS,
      "videoCall": videoCall,
      "iosVersion": iosVersion,
      "iosUpdate": iosUpdate,
      "supportNumberIOS": supportNumberIOS,
      "agora": agora,
      "hideCoin": hideCoin,
      "releaseVersionIOS": releaseVersionIOS,
    };
  }

  factory AppModel.fromMap(dynamic map) {
    return AppModel(
      androidUpdate: map['androidUpdate'] ?? false,
      androidVersion: map['androidVersion'] ?? "",
      appName: map['appName'] ?? '',
      createdTime: map['createdTime'] != null
          ? map['createdTime'].toDate()
          : DateTime.now(),
      reference: map['reference'],
      banners: List<String>.from((map['banners'])),
      appStoreUrl: map['appStoreUrl'] ?? "",
      videoCall: map['videoCall'] ?? false,
      playStoreUrl: map['playStoreUrl'] ?? "",
      privacyPolicyUrl: map['privacyPolicyUrl'] ?? "",
      refundPolicyUrl: map['refundPolicyUrl'] ?? "",
      releaseVersion: map['releaseVersion'] ?? "",
      supportNumber: map['supportNumber'] ?? "",
      termsAndConditionsUrl: map['termsAndConditionsUrl'] ?? "",
      welcomeBonus: map['welcomeBonus'] ?? 0,
      welcomeBonusIOS: map['welcomeBonusIOS'] ?? 0,
      paymentGateway: map['paymentGateway'] ?? 0,
      paymentGatewayIOS: map['paymentGatewayIOS'] ?? 0,
      iosVersion: map['iosVersion'] ?? '',
      iosUpdate: map['iosUpdate'] ?? '',
      supportNumberIOS: map["supportNumberIOS"] ?? '',
      agora: map["agora"] ?? true,
      hideCoin: map["hideCoin"] ?? false,
      releaseVersionIOS: map["releaseVersionIOS"] ?? '',
    );
  }
}
