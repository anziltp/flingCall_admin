// To parse this JSON data, do
//
//     final settingsModel = settingsModelFromJson(jsonString);

import 'package:cloud_firestore/cloud_firestore.dart';

class SettingsModel {
  final DocumentReference reference;
  final int planId;
  final int hostId;
  final int adminId;
  final int welcomeBonus;
  final int paymentGateway;
  final List<String> language;
  final List<String> banner;
  final List<String> gender;
  final String version;
  final int userId;
  final bool dummy;
  final String dummyHostId;
  final String ktAndroidAppVersion;
  final String appAndroidAppVersion;
  final String ktIosAppVersion;
  final String appIosAppVersion;
  final bool ktIosUpdate;
  final bool appIosUpdate;
  final bool ktAndroidUpdate;
  final bool appAndroidUpdate;
  final bool hideCoin;
  final bool isPayment;
  final String paymentVersion;
  final String hostPrivacyPolicy;
  final String customerPrivacyPolicy;
  final String refundPolicy;
  final String termsAndCondition;
  final String supportNumber;
  final String hostSupport;
  // List<PayGicModel> payGic;
  // List<PhonePeModel> phonePe;
  // List<CashFreeModel> cashFree;

  SettingsModel({
    required this.reference,
    required this.planId,
    required this.gender,
    required this.hostId,
    required this.adminId,
    required this.userId,
    required this.version,
    required this.language,
    required this.banner,
    required this.welcomeBonus,
    required this.paymentGateway,
    required this.dummy,
    required this.dummyHostId,
    required this.ktAndroidAppVersion,
    required this.appAndroidAppVersion,
    required this.ktIosAppVersion,
    required this.appIosAppVersion,
    required this.ktIosUpdate,
    required this.appIosUpdate,
    required this.ktAndroidUpdate,
    required this.appAndroidUpdate,
    required this.hideCoin,
    required this.hostPrivacyPolicy,
    required this.customerPrivacyPolicy,
    required this.termsAndCondition,
    required this.supportNumber,
    required this.hostSupport,
    required this.refundPolicy,
    required this.isPayment,
    required this.paymentVersion,
    // required this.payGic,
    // required this.phonePe,
    // required this.cashFree,
  });

  SettingsModel copyWith({
    DocumentReference? reference,
    int? planId,
    int? userId,
    String? version,
    int? hostId,
    int? adminId,
    int? welcomeBonus,
    int? paymentGateway,
    bool? dummy,
    String? dummyHostId,
    String? ktAndroidAppVersion,
    String? appAndroidAppVersion,
    String? ktIosAppVersion,
    String? appIosAppVersion,
    bool? ktAndroidUpdate,
    bool? appAndroidUpdate,
    bool? hideCoin,
    bool? ktIosUpdate,
    bool? isPayment,
    bool? appIosUpdate,
    String? hostPrivacyPolicy,
    String? customerPrivacyPolicy,
    String? refundPolicy,
    String? paymentVersion,
    String? termsAndCondition,
    String? supportNumber,
    String? hostSupport,
    List<String>? language,
    List<String>? banner,
    List<String>? gender,
    // List<PayGicModel>? payGic,
    // List<PhonePeModel>? phonePe,
    // List<CashFreeModel>? cashFree,
  }) =>
      SettingsModel(
        reference: reference ?? this.reference,
        planId: planId ?? this.planId,
        hostId: hostId ?? this.hostId,
        adminId: adminId ?? this.adminId,
        version: version ?? this.version,
        language: language ?? this.language,
        banner: banner ?? this.banner,
        gender: gender ?? this.gender,
        userId: userId ?? this.userId,
        dummy: dummy ?? this.dummy,
        dummyHostId: dummyHostId ?? this.dummyHostId,
        ktAndroidAppVersion: ktAndroidAppVersion ?? this.ktAndroidAppVersion,
        appAndroidAppVersion: appAndroidAppVersion ?? this.appAndroidAppVersion,
        ktIosAppVersion: ktIosAppVersion ?? this.ktIosAppVersion,
        appIosAppVersion: appIosAppVersion ?? this.appIosAppVersion,
        ktIosUpdate: ktIosUpdate ?? this.ktIosUpdate,
        appIosUpdate: appIosUpdate ?? this.appIosUpdate,
        ktAndroidUpdate: ktAndroidUpdate ?? this.ktAndroidUpdate,
        appAndroidUpdate: appAndroidUpdate ?? this.appAndroidUpdate,
        hideCoin: hideCoin ?? this.hideCoin,
        hostPrivacyPolicy: hostPrivacyPolicy ?? this.hostPrivacyPolicy,
        customerPrivacyPolicy:
            customerPrivacyPolicy ?? this.customerPrivacyPolicy,
        welcomeBonus: welcomeBonus ?? this.welcomeBonus,
        paymentGateway: paymentGateway ?? this.paymentGateway,
        refundPolicy: refundPolicy ?? this.refundPolicy,
        termsAndCondition: termsAndCondition ?? this.termsAndCondition,
        supportNumber: supportNumber ?? this.supportNumber,
        hostSupport: hostSupport ?? this.hostSupport,
        isPayment: isPayment ?? this.isPayment,
        paymentVersion: paymentVersion ?? this.paymentVersion,
        // payGic: payGic ?? this.payGic,
        // phonePe: phonePe ?? this.phonePe,
        // cashFree: cashFree ?? this.cashFree,
      );

  factory SettingsModel.fromJson(dynamic json) => SettingsModel(
        reference: json["reference"],
        version: json["version"] ?? "",
        planId: json["planId"] ?? "",
        hostId: json["hostId"] ?? "",
        adminId: json["adminId"] ?? "",
        userId: json["userId"] ?? "",
        welcomeBonus: json["welcomeBonus"] ?? 0,
        paymentGateway: json["paymentGateway"] ?? 0,
        dummy: json["dummy"] ?? false,
        dummyHostId: json["dummyHostId"] ?? "",
        ktAndroidAppVersion: json["ktAndroidAppVersion"] ?? "",
        appAndroidAppVersion: json["appAndroidAppVersion"] ?? "",
        ktIosAppVersion: json["ktIosAppVersion"] ?? "",
        appIosAppVersion: json["appIosAppVersion"] ?? "",
        ktIosUpdate: json["ktIosUpdate"] ?? "",
        appIosUpdate: json["appIosUpdate"] ?? "",
        ktAndroidUpdate: json["ktAndroidUpdate"] ?? "",
        appAndroidUpdate: json["appAndroidUpdate"] ?? "",
        hideCoin: json["hideCoin"] ?? "",
        hostPrivacyPolicy: json["hostPrivacyPolicy"] ?? "",
        customerPrivacyPolicy: json["customerPrivacyPolicy"] ?? "",
        termsAndCondition: json["termsAndCondition"] ?? "",
        supportNumber: json["supportNumber"] ?? "",
        hostSupport: json["hostSupport"] ?? "",
        refundPolicy: json["refundPolicy"] ?? "",
        paymentVersion: json["paymentVersion"] ?? "",
        isPayment: json["isPayment"] ?? false,
        language: List<String>.from(json["language"].map((x) => x)),
        banner: List<String>.from(json["banner"].map((x) => x)),
        gender: List<String>.from(json["gender"].map((x) => x)),
        // payGic: (json["payGic"] as List<dynamic>)
        //     .map((e) => PayGicModel.fromMap(e))
        //     .toList(),
        // phonePe: (json["phonePe"] as List<dynamic>)
        //     .map((e) => PhonePeModel.fromMap(e))
        //     .toList(),
        // cashFree: (json["cashFree"] as List<dynamic>)
        //     .map((e) => CashFreeModel.fromMap(e))
        //     .toList(),
      );

  Map<String, dynamic> toJson() => {
        "reference": reference,
        "version": version,
        "planId": planId,
        "welcomeBonus": welcomeBonus,
        "paymentGateway": paymentGateway,
        "userId": userId,
        "dummy": dummy,
        "dummyHostId": dummyHostId,
        "ktAndroidAppVersion": ktAndroidAppVersion,
        "appAndroidAppVersion": appAndroidAppVersion,
        "ktIosAppVersion": ktIosAppVersion,
        "appIosAppVersion": appIosAppVersion,
        "ktAndroidUpdate": ktAndroidUpdate,
        "appAndroidUpdate": appAndroidUpdate,
        "hideCoin": hideCoin,
        "ktIosUpdate": ktIosUpdate,
        "appIosUpdate": appIosUpdate,
        "hostPrivacyPolicy": hostPrivacyPolicy,
        "customerPrivacyPolicy": customerPrivacyPolicy,
        "termsAndCondition": termsAndCondition,
        "supportNumber": supportNumber,
        "hostSupport": hostSupport,
        "refundPolicy": refundPolicy,
        "hostId": hostId,
        "adminId": adminId,
        "isPayment": isPayment,
        "paymentVersion": paymentVersion,
        // "payGic": payGic,
        // "phonePe": phonePe,
        // "cashFree": cashFree,
        "language": List<dynamic>.from(language.map((x) => x)),
        "banner": List<dynamic>.from(banner.map((x) => x)),
        "gender": List<dynamic>.from(gender.map((x) => x)),
      };
}

class PayGicModel {
  // final List<PayOutModel> payOutModel;
  final String name;
  final String displayName;
  final String password;
  final bool selected;
  final bool deleted;
  final bool selected_android;
  final bool selected_ios;

  PayGicModel({
    // required this.payOutModel,
    required this.displayName,
    required this.name,
    required this.password,
    required this.selected,
    required this.deleted,
    required this.selected_android,
    required this.selected_ios,
  });

  PayGicModel copyWith({
    // List<PayOutModel>? payOutModel,
    String? name,
    String? displayName,
    String? password,
    bool? selected,
    bool? deleted,
    bool? selected_android,
    bool? selected_ios,
  }) {
    return PayGicModel(
      // payOutModel: payOutModel ?? this.payOutModel,
      name: name ?? this.name,
      displayName: displayName ?? this.displayName,
      password: password ?? this.password,
      selected: selected ?? this.selected,
      deleted: deleted ?? this.deleted,
      selected_android: selected_android ?? this.selected_android,
      selected_ios: selected_ios ?? this.selected_ios,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'payOutModel': payOutModel,
      'password': password,
      'name': name,
      'displayName': displayName,
      'selected': selected,
      'deleted': deleted,
      'selected_android': selected_android,
      'selected_ios': selected_ios,
    };
  }

  factory PayGicModel.fromMap(dynamic map) {
    return PayGicModel(
      // payOutModel: (map["payOutModel"] as List<dynamic>)
      //     .map((e) => PayOutModel.fromMap(e))
      //     .toList(),
      displayName: map['displayName'],
      name: map['name'],
      password: map['password'],
      selected: map['selected'],
      deleted: map['deleted'],
      selected_android: map['selected_android'],
      selected_ios: map['selected_ios'],
    );
  }
}

class PhonePeModel {
  final String clientSecret;
  final String clientVersion;
  final String clintId;
  final String merchantId;
  final bool selected;
  final bool deleted;
  final bool selected_android;
  final bool selected_ios;

  PhonePeModel({
    required this.clientSecret,
    required this.clientVersion,
    required this.clintId,
    required this.merchantId,
    required this.selected,
    required this.deleted,
    required this.selected_android,
    required this.selected_ios,
  });

  PhonePeModel copyWith({
    // List<PayOutModel>? payOutModel,
    String? clientSecret,
    String? clientVersion,
    String? clintId,
    String? merchantId,
    bool? selected,
    bool? deleted,
    bool? selected_android,
    bool? selected_ios,
  }) {
    return PhonePeModel(
      // payOutModel: payOutModel ?? this.payOutModel,
      merchantId: merchantId ?? this.merchantId,
      clintId: clintId ?? this.clintId,
      clientVersion: clientVersion ?? this.clientVersion,
      clientSecret: clientSecret ?? this.clientSecret,
      selected: selected ?? this.selected,
      deleted: deleted ?? this.deleted,
      selected_android: selected_android ?? this.selected_android,
      selected_ios: selected_ios ?? this.selected_ios,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'payOutModel': payOutModel,
      'clientVersion': clientVersion,
      'clintId': clintId,
      'merchantId': merchantId,
      'clientSecret': clientSecret,
      'selected': selected,
      'deleted': deleted,
      'selected_android': selected_android,
      'selected_ios': selected_ios,
  };
  }

  factory PhonePeModel.fromMap(dynamic map) {
    return PhonePeModel(
      // payOutModel: (map["payOutModel"] as List<dynamic>)
      //     .map((e) => PayOutModel.fromMap(e))
      //     .toList(),
      clientVersion: map['clientVersion'],
      clientSecret: map['clientSecret'],
      clintId: map['clintId'],
      merchantId: map['merchantId'],
      selected: map['selected'],
      deleted: map['deleted'],
      selected_android: map['selected_android'],
      selected_ios: map['selected_ios'],
    );
  }
}

class RazorPeModel {
  final String clientSecret;
  final String clintId;
  final String testClientSecret;
  final String testClintId;
  final String phoneNumber;
  final String name;
  final bool selected;
  final bool deleted;
  final bool selected_android;
  final bool selected_ios;

  RazorPeModel({
    required this.clientSecret,
    required this.testClintId,
    required this.clintId,
    required this.phoneNumber,
    required this.testClientSecret,
    required this.selected,
    required this.name,
    required this.deleted,
    required this.selected_android,
    required this.selected_ios,
  });

  RazorPeModel copyWith({
    // List<PayOutModel>? payOutModel,
    String? clientSecret,
    String? testClintId,
    String? clintId,
    String? phoneNumber,
    String? testClientSecret,
    String? name,
    bool? selected,
    bool? deleted,
    bool? selected_android,
    bool? selected_ios,
  }) {
    return RazorPeModel(
      // payOutModel: payOutModel ?? this.payOutModel,
      clientSecret: clientSecret ?? this.clientSecret,
      clintId: clintId ?? this.clintId,
      testClintId: testClintId ?? this.testClintId,
      testClientSecret: testClientSecret ?? this.testClientSecret,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      selected: selected ?? this.selected,
      name: name ?? this.name,
      deleted: deleted ?? this.deleted,
      selected_android: selected_android ?? this.selected_android,
      selected_ios: selected_ios ?? this.selected_ios,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'payOutModel': payOutModel,
      'clientSecret': clientSecret,
      'clintId': clintId,
      'testClintId': testClintId,
      'testClientSecret': testClientSecret,
      'phoneNumber': phoneNumber,
      'selected': selected,
      'name': name,
      'deleted': deleted,
      'selected_android': selected_android,
      'selected_ios': selected_ios,
    };
  }

  factory RazorPeModel.fromMap(dynamic map) {
    return RazorPeModel(
      // payOutModel: (map["payOutModel"] as List<dynamic>)
      //     .map((e) => PayOutModel.fromMap(e))
      //     .toList(),
      clientSecret: map['clientSecret'],
      testClientSecret: map['testClientSecret'],
      clintId: map['clintId'],
      testClintId: map['testClintId'],
      phoneNumber: map['phoneNumber'],
      selected: map['selected'],
      deleted: map['deleted'],
      name: map['name'],
      selected_android: map['selected_android'],
      selected_ios: map['selected_ios'],
    );
  }
}

class CashFreeModel {
  final String clientSecret;
  final String clintId;
  final String email;
  final String password;
  final String testClintId;
  final String testClientSecret;
  final bool selected;
  final bool deleted;
  final bool selected_android;
  final bool selected_ios;

  CashFreeModel({
    required this.clientSecret,
    required this.email,
    required this.clintId,
    required this.password,
    required this.testClientSecret,
    required this.testClintId,
    required this.selected,
    required this.deleted,
    required this.selected_android,
    required this.selected_ios,
  });

  CashFreeModel copyWith({
    // List<PayOutModel>? payOutModel,
    String? clientSecret,
    String? email,
    String? clintId,
    String? password,
    String? testClientSecret,
    String? testClintId,
    bool? selected,
    bool? deleted,
    bool? selected_android,
    bool? selected_ios,
  }) {
    return CashFreeModel(
      // payOutModel: payOutModel ?? this.payOutModel,
      clientSecret: clientSecret ?? this.clientSecret,
      clintId: clintId ?? this.clintId,
      email: email ?? this.email,
      password: password ?? this.password,
      testClientSecret: testClientSecret ?? this.testClientSecret,
      testClintId: testClintId ?? this.testClintId,
      selected: selected ?? this.selected,
      deleted: deleted ?? this.deleted,
      selected_android: selected_android ?? this.selected_android,
      selected_ios: selected_ios ?? this.selected_ios,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'payOutModel': payOutModel,
      'testClintId': testClintId,
      'clintId': clintId,
      'testClientSecret': testClientSecret,
      'password': password,
      'email': email,
      'clientSecret': clientSecret,
      'selected': selected,
      'deleted': deleted,
      'selected_android': selected_android,
      'selected_ios': selected_ios,
    };
  }

  factory CashFreeModel.fromMap(dynamic map) {
    return CashFreeModel(
      // payOutModel: (map["payOutModel"] as List<dynamic>)
      //     .map((e) => PayOutModel.fromMap(e))
      //     .toList(),
      clientSecret: map['clientSecret'],
      testClientSecret: map['testClientSecret'],
      clintId: map['clintId'],
      testClintId: map['testClintId'],
      password: map['password'],
      email: map['email'],
      selected: map['selected'],
      deleted: map['deleted'],
      selected_android: map['selected_android'],
      selected_ios: map['selected_ios'],
    );
  }
}