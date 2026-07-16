import 'package:cloud_firestore/cloud_firestore.dart';

class HostModel {
  final String name;
  final String email;
  final String password;
  final String phoneNumber;
  final String id;
  final bool delete;
  final bool available;
  final bool videoCall;
  final bool voiceCall;
  final bool inCall;
  final double withdrawn;
  final double wallet;
  final double silverWallet;
  final double videoWallet;
  final double videoSilverWallet;
  final double coinPerSecond;
  final double videoCoinPerSecond;
  final double amount;
  final bool block;
  final DateTime createdDate;
  final DocumentReference reference;
  final Map proof;
  final int status;
  final int oneStar;
  final int twoStar;
  final int threeStar;
  final int fourStar;
  final int fiveStar;
  final String profession;
  final String image;
  final List<String> search;
  final List<String> token;
  final List<String> language;

  final String ifscCode;
  final String gender;
  final String branch;
  final String accountNumber;
  final String accountType;
  final String accountHolderName;
  final String agentCode;

  HostModel({
    required this.name,
    required this.email,
    required this.password,
    required this.phoneNumber,
    required this.search,
    required this.id,
    required this.available,
    required this.videoCall,
    required this.voiceCall,
    required this.inCall,
    required this.delete,
    required this.gender,
    required this.withdrawn,
    required this.wallet,
    required this.silverWallet,
    required this.videoWallet,
    required this.videoSilverWallet,
    required this.coinPerSecond,
    required this.videoCoinPerSecond,
    required this.block,
    required this.createdDate,
    required this.reference,
    required this.proof,
    required this.status,
    required this.oneStar,
    required this.twoStar,
    required this.threeStar,
    required this.fourStar,
    required this.fiveStar,
    required this.profession,
    required this.image,
    required this.token,
    required this.language,
    required this.branch,
    required this.ifscCode,
    required this.accountNumber,
    required this.accountType,
    required this.accountHolderName,
    required this.amount,
    required this.agentCode,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "search": search,
      "email": email,
      "available": available,
      "videoCall": videoCall,
      "voiceCall": voiceCall,
      "inCall": inCall,
      "password": password,
      "phoneNumber": phoneNumber,
      "id": id,
      "delete": delete,
      "withdrawn": withdrawn,
      "wallet": wallet,
      "silverWallet": silverWallet,
      "videoWallet": videoWallet,
      "videoSilverWallet": videoSilverWallet,
      "coinPerSecond": coinPerSecond,
      "videoCoinPerSecond": videoCoinPerSecond,
      "block": block,
      "createdDate": createdDate,
      "reference": reference,
      "proof": proof,
      "status": status,
      "oneStar": oneStar,
      "twoStar": twoStar,
      "threeStar": threeStar,
      "fourStar": fourStar,
      "fiveStar": fiveStar,
      "profession": profession,
      "image": image,
      "token": token,
      "language": language,
      "branch": branch,
      "ifscCode": ifscCode,
      "accountNumber": accountNumber,
      "accountType": accountType,
      "accountHolderName": accountHolderName,
      "gender": gender,
      "amount": amount,
      "agentCode": agentCode,
    };
  }

  factory HostModel.fromJson(Map<String, dynamic> json) {
    //!never use this
    // Map<String, dynamic> mapData = {
    //   "name": "",
    //   "search": [],
    //   "email": "",
    //   "password": "",
    //   "available": false,
    //   "videoCall": false,
    //   "voiceCall": false,
    //   "inCall": false,
    //   "phoneNumber": "",
    //   "id": "",
    //   "delete": false,
    //   "withdrawn": 0,
    //   "wallet": 0,
    //   "silverWallet": 0,
    //   "videoWallet": 0,
    //   "videoSilverWallet": 0,
    //   "coinPerSecond": 0,
    //   "videoCoinPerSecond": 0,
    //   "block": false,
    //   "createdDate": DateTime.now(),
    //   "reference": "",
    //   "proof": {},
    //   "status": "",
    //   "token": "",
    //   "language": "",
    //   "ifscCode": "",
    //   "branch": "",
    //   "accountNumber": "",
    //   "gender": "",
    //   "oneStar": "",
    //   "twoStar": "",
    //   "threeStar": "",
    //   "fourStar": "",
    //   "fiveStar": "",
    //   "profession": "",
    //   "image": "",
    // };
    // for (var a in mapData.keys) {
    //   if (!json.keys.contains(a)) {
    //     json["reference"].update({
    //       a: mapData[a],
    //     });
    //   }
    // }
    return HostModel(
      name: json["name"] ?? '',
      email: json["email"] ?? '',
      password: json["password"] ?? '',
      phoneNumber: json["phoneNumber"] ?? '',
      search: List.from(json["search"]),
      token: List.from(json["token"]),
      language: List.from(json["language"]),
      id: json["id"] ?? '',
      available: json["available"] ?? false,
      videoCall: json["videoCall"] ?? false,
      voiceCall: json["voiceCall"] ?? false,
      inCall: json["inCall"] ?? false,
      delete: json["delete"] ?? false,
      withdrawn: double.tryParse(json["withdrawn"].toString()) ?? 0,
      wallet: double.tryParse(json["wallet"].toString()) ?? 0,
      silverWallet: double.tryParse(json["silverWallet"].toString()) ?? 0,
      videoWallet: double.tryParse(json["videoWallet"].toString()) ?? 0,
      videoSilverWallet:
          double.tryParse(json["videoSilverWallet"].toString()) ?? 0,
      amount: double.tryParse(json["amount"].toString()) ?? 0,
      coinPerSecond: double.tryParse(json["coinPerSecond"].toString()) ?? 0,
      videoCoinPerSecond:
          double.tryParse(json["videoCoinPerSecond"].toString()) ?? 0,
      block: json["block"] ?? false,
      createdDate: json["createdDate"].toDate() ?? DateTime.now(),
      reference: json["reference"],
      proof: json["proof"] ?? '',
      status: int.tryParse(json["status"]?.toString() ?? '0') ?? 0,
      oneStar: int.tryParse(json["oneStar"]?.toString() ?? '0') ?? 0,
      twoStar: int.tryParse(json["twoStar"]?.toString() ?? '0') ?? 0,
      threeStar: int.tryParse(json["threeStar"]?.toString() ?? '0') ?? 0,
      fourStar: int.tryParse(json["fourStar"]?.toString() ?? '0') ?? 0,
      fiveStar: int.tryParse(json["fiveStar"]?.toString() ?? '0') ?? 0,
      profession: json["profession"] ?? '',
      image: json["image"] ?? '',
      ifscCode: json["ifscCode"] ?? '',
      branch: json["branch"] ?? '',
      accountNumber: json["accountNumber"] ?? '',
      accountType: json["accountType"] ?? '',
      accountHolderName: json["accountHolderName"] ?? '',
      gender: json["gender"] ?? '',
      agentCode: json["agentCode"] ?? '',
    );
  }

  HostModel copyWith({
    String? name,
    String? email,
    String? password,
    String? phoneNumber,
    List<String>? search,
    List<String>? token,
    List<String>? language,
    String? id,
    bool? delete,
    bool? available,
    bool? videoCall,
    bool? voiceCall,
    bool? inCall,
    double? withdrawn,
    double? wallet,
    double? silverWallet,
    double? videoWallet,
    double? videoSilverWallet,
    double? coinPerSecond,
    double? videoCoinPerSecond,
    double? amount,
    bool? block,
    DateTime? createdDate,
    DocumentReference? reference,
    Map? proof,
    int? status,
    int? oneStar,
    int? twoStar,
    int? threeStar,
    int? fourStar,
    int? fiveStar,
    String? profession,
    String? image,
    String? branch,
    String? ifscCode,
    String? accountNumber,
    String? accountType,
    String? accountHolderName,
    String? gender,
    String? agentCode,
  }) =>
      HostModel(
        name: name ?? this.name,
        email: email ?? this.email,
        password: password ?? this.password,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        search: search ?? this.search,
        token: token ?? this.token,
        id: id ?? this.id,
        available: available ?? this.available,
        videoCall: videoCall ?? this.videoCall,
        voiceCall: voiceCall ?? this.voiceCall,
        inCall: inCall ?? this.inCall,
        delete: delete ?? this.delete,
        withdrawn: withdrawn ?? this.withdrawn,
        wallet: wallet ?? this.wallet,
        silverWallet: silverWallet ?? this.silverWallet,
        videoWallet: videoWallet ?? this.videoWallet,
        videoSilverWallet: videoSilverWallet ?? this.videoSilverWallet,
        coinPerSecond: coinPerSecond ?? this.coinPerSecond,
        videoCoinPerSecond: videoCoinPerSecond ?? this.videoCoinPerSecond,
        block: block ?? this.block,
        createdDate: createdDate ?? this.createdDate,
        reference: reference ?? this.reference,
        proof: proof ?? this.proof,
        status: status ?? this.status,
        oneStar: oneStar ?? this.oneStar,
        twoStar: twoStar ?? this.twoStar,
        threeStar: threeStar ?? this.threeStar,
        fourStar: fourStar ?? this.fourStar,
        fiveStar: fiveStar ?? this.fiveStar,
        profession: profession ?? this.profession,
        image: image ?? this.image,
        language: language ?? this.language,
        branch: branch ?? this.branch,
        gender: gender ?? this.gender,
        ifscCode: ifscCode ?? this.ifscCode,
        accountNumber: accountNumber ?? this.accountNumber,
        accountType: accountType ?? this.accountType,
        accountHolderName: accountHolderName ?? this.accountHolderName,
        agentCode: agentCode ?? this.agentCode,
        amount: amount ?? this.amount,
      );
}
