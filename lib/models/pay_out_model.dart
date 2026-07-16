import 'package:cloud_firestore/cloud_firestore.dart';

class BatchModel {
  final DocumentReference? reference;
  final DateTime createdTime;
  final int status;
  final int amountStatus;
  final String batchId;
  final double amount;
  // final List<PayOutModel> payOutModel;

  BatchModel({
    this.reference,
    required this.createdTime,
    required this.status,
    required this.amountStatus,
    required this.amount,
    required this.batchId,
    // required this.payOutModel,
  });

  BatchModel copyWith({
    DocumentReference? reference,
    DateTime? createdTime,
    int? status,
    int? amountStatus,
    String? batchId,
    double? amount,
    // List<PayOutModel>? payOutModel,
  }) {
    return BatchModel(
      reference: reference ?? this.reference,
      createdTime: createdTime ?? this.createdTime,
      status: status ?? this.status,
      amountStatus: amountStatus ?? this.amountStatus,
      amount: amount ?? this.amount,
      batchId: batchId ?? this.batchId,
      // payOutModel: payOutModel ?? this.payOutModel,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reference': reference,
      'createdTime': createdTime,
      'status': status,
      'amountStatus': amountStatus,
      'amount': amount,
      'batchId': batchId,
      // 'payOutModel': payOutModel,
    };
  }

  factory BatchModel.fromMap(dynamic map) {
    return BatchModel(
      reference: map['reference'],
      amount: double.tryParse(map['amount'].toString()) ?? 0,
      batchId: map['batchId'],
      createdTime: map['createdTime'] != null
          ? map['createdTime'].toDate()
          : DateTime.now(),
      status: map['status'] ?? 0,
      amountStatus: map['amountStatus'] ?? 0,
      // payOutModel: (map["payOutModel"] as List<dynamic>)
      //     .map((e) => PayOutModel.fromMap(e))
      //     .toList(),
    );
  }
}

class PayOutModel {
  final DateTime createdTime;
  final int status;
  final double amount;
  final double totalAmount;
  final String hostName;
  final String hostId;
  final String payOutRef;
  final String agentCode;
  final String phone;

  final double videoWallet;
  final double videoCallAmountPerMinute;
  final double voiceCallAmountPerMinute;
  final double wallet;

  final double coinPerSecond;
  final double videoCoinPerSecond;
  // final List<String> search;

  PayOutModel({
    required this.createdTime,
    required this.status,
    required this.amount,
    required this.totalAmount,
    required this.hostName,
    required this.hostId,
    required this.payOutRef,
    required this.agentCode,
    required this.videoWallet,
    required this.videoCallAmountPerMinute,
    required this.voiceCallAmountPerMinute,
    required this.wallet,
    required this.coinPerSecond,
    required this.videoCoinPerSecond,
    required this.phone,
    // required this.search,
  });

  PayOutModel copyWith({
    DateTime? createdTime,
    int? status,
    double? amount,
    double? totalAmount,
    String? hostName,
    String? hostId,
    String? payOutRef,
    String? agentCode,
    String? phone,
    double? videoWallet,
    double? videoCallAmountPerMinute,
    double? voiceCallAmountPerMinute,
    double? wallet,
    double? coinPerSecond,
    double? videoCoinPerSecond,
    // List<String>? search,
  }) {
    return PayOutModel(
      createdTime: createdTime ?? this.createdTime,
      status: status ?? this.status,
      amount: amount ?? this.amount,
      totalAmount: totalAmount ?? this.totalAmount,
      hostName: hostName ?? this.hostName,
      hostId: hostId ?? this.hostId,
      payOutRef: payOutRef ?? this.payOutRef,
      agentCode: agentCode ?? this.agentCode,
      videoWallet: videoWallet ?? this.videoWallet,
      videoCallAmountPerMinute:
          videoCallAmountPerMinute ?? this.videoCallAmountPerMinute,
      voiceCallAmountPerMinute:
          voiceCallAmountPerMinute ?? this.voiceCallAmountPerMinute,
      wallet: wallet ?? this.wallet,
      coinPerSecond: coinPerSecond ?? this.coinPerSecond,
      videoCoinPerSecond: videoCoinPerSecond ?? this.videoCoinPerSecond,
      phone: phone ?? this.phone,
      // search: search ?? this.search,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'createdTime': createdTime,
      'status': status,
      'amount': amount,
      'totalAmount': totalAmount,
      'hostName': hostName,
      'hostId': hostId,
      'payOutRef': payOutRef,
      'agentCode': agentCode,
      'videoWallet': videoWallet,
      'videoCallAmountPerMinute': videoCallAmountPerMinute,
      'voiceCallAmountPerMinute': voiceCallAmountPerMinute,
      'wallet': wallet,
      'coinPerSecond': coinPerSecond,
      'videoCoinPerSecond': videoCoinPerSecond,
      'phone': phone,
      // 'search': search,
    };
  }

  factory PayOutModel.fromMap(dynamic map) {
    return PayOutModel(
      amount: double.tryParse(map['amount'].toString()) ?? 0,
      totalAmount: double.tryParse(map['totalAmount'].toString()) ?? 0,
      hostName: map['hostName'],
      agentCode: map['agentCode'],
      hostId: map['hostId'].toString(),
      phone: map['phone'] ?? '',
      payOutRef: map['payOutRef'],
      // search: map['search'] ?? [],
      createdTime: map['createdTime'] != null
          ? map['createdTime'].toDate()
          : DateTime.now(),
      status: map['status'] ?? 0,
      videoWallet: double.tryParse(map["videoWallet"].toString()) ?? 0,
      videoCallAmountPerMinute:
          double.tryParse(map["videoCallAmountPerMinute"].toString()) ?? 0,
      voiceCallAmountPerMinute:
          double.tryParse(map["voiceCallAmountPerMinute"].toString()) ?? 0,
      wallet: double.tryParse(map["wallet"].toString()) ?? 0,
      coinPerSecond: double.tryParse(map["coinPerSecond"].toString()) ?? 0,
      videoCoinPerSecond:
          double.tryParse(map["videoCoinPerSecond"].toString()) ?? 0,
    );
  }
}
