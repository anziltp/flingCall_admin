import 'dart:developer';
import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hello_talk_admin/core/commens/fialure.dart';
import 'package:hello_talk_admin/core/commens/typedef.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';
import 'package:hello_talk_admin/models/coin_wallet_model.dart';
import 'package:excel/excel.dart' as ex;
import 'dart:html' as html;

import '../../../models/call_model.dart';
import '../../../models/host_model.dart';
import '../../../models/userModel.dart';

final userRepositoryProvider = Provider((ref) {
  return UserRepository(firestore: ref.watch(fireStoreProvider), ref: ref);
});

class UserRepository {
  final FirebaseFirestore _firestore;
  UserRepository(
      {required FirebaseFirestore firestore, required ProviderRef ref})
      : _firestore = firestore;

  Stream<QuerySnapshot<Object?>> getUsers({required String search}) {
    return _user
        .where('delete', isEqualTo: false)
        .where('status', isEqualTo: 1)
        .orderBy("createDate", descending: true)
        .where("search",
            arrayContains: search.isEmpty ? null : search.toUpperCase().trim())
        .snapshots();
  }

  Future<int> getUsersCount() async {
    var data = _user
        .where('delete', isEqualTo: false)
        .where('status', isEqualTo: 1)
        .where(Filter.or(Filter("appName", isEqualTo: ''),
            Filter("appName", isEqualTo: 'Koottukaari')));

    AggregateQuerySnapshot query = await data.count().get();
    return query.count ?? 0;
  }

  Future<int> getCoolTalkUsersCount() async {
    var data = _user
        .where('delete', isEqualTo: false)
        .where('status', isEqualTo: 1)
        .where('appName', isEqualTo: 'CoolTalk');

    AggregateQuerySnapshot query = await data.count().get();
    return query.count ?? 0;
  }

  Future<int> getTimePassUsersCount() async {
    var data = _user
        .where('delete', isEqualTo: false)
        .where('status', isEqualTo: 1)
        .where('appName', isEqualTo: 'TimePass');

    AggregateQuerySnapshot query = await data.count().get();
    return query.count ?? 0;
  }
 Future<int> getCuteKaariUsersCount() async {
    var data = _user
        .where('delete', isEqualTo: false)
        .where('status', isEqualTo: 1)
        .where('appName', isEqualTo: 'cutekaari');

    AggregateQuerySnapshot query = await data.count().get();
    return query.count ?? 0;
  }

  Future<int> getRelaxCallUsersCount() async {
    var data = _user
        .where('delete', isEqualTo: false)
        .where('status', isEqualTo: 1)
        .where('appName', isEqualTo: 'relaxCall');

    AggregateQuerySnapshot query = await data.count().get();
    return query.count ?? 0;
  }

  Stream<QuerySnapshot<Object?>> getInactiveUsers({required String search}) {
    return _user
        .where('delete', isEqualTo: false)
        .where('status', isEqualTo: 0)
        .where("search",
            arrayContains: search.isEmpty ? null : search.toUpperCase().trim())
        .snapshots();
  }

  Stream<UserModel?> getUserData({required String uid}) {
    return _user.doc(uid).snapshots().map(
          (event) => UserModel.fromMap(event.data() as Map<String, dynamic>),
        );
  }

  Stream<QuerySnapshot<Object?>> getUserWallet(
      {required String uid, required int? status}) {
    if (status == null) {
      return FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(uid)
          .collection(FirebaseConstants.userWalletCollection)
          .orderBy("createdDate", descending: true)
          .snapshots();
    } else {
      return FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(uid)
          .collection(FirebaseConstants.userWalletCollection)
          .where('status', isEqualTo: status)
          .orderBy("createdDate", descending: true)
          .snapshots();
    }
  }

  Stream<QuerySnapshot<Object?>> getHostWallet(
      {required String hid, required int? status}) {
    if (status == null) {
      return FirebaseFirestore.instance
          .collection(FirebaseConstants.hostCollections)
          .doc(hid)
          .collection(FirebaseConstants.hostWalletCollection)
          .orderBy("createdDate", descending: true)
          .snapshots();
    } else {
      return FirebaseFirestore.instance
          .collection(FirebaseConstants.hostCollections)
          .doc(hid)
          .collection(FirebaseConstants.hostWalletCollection)
          .where('status', isEqualTo: status)
          .orderBy("createdDate", descending: true)
          .snapshots();
    }
  }

  Stream<List<CallModel>> getUserCallHistory({required String userId}) {
    return _voiceCall
        .where("userId", isEqualTo: userId)
        .orderBy("createdDate", descending: true)
        .snapshots()
        .map(
      (event) {
        List<CallModel> callData = [];
        if (event.docs.isNotEmpty) {
          for (var a in event.docs) {
            callData.add(CallModel.fromJson(a.data() as Map<String, dynamic>));
          }

          // ============================================
          // ✅ STEP 1: GROUP DATA BY HOST
          // ============================================
          Map<String, Map<String, dynamic>> groupedData = {};

          for (var call in event.docs) {
            final hostId = call["hostId"];
            final hostName = call["hostName"]; // ✅ using username

            if (groupedData.containsKey(hostId)) {
              groupedData[hostId]!['count'] += 1;
            } else {
              groupedData[hostId] = {
                'hostName': hostName,
                'count': 1,
              };
            }
          }

          // ============================================
          // ✅ STEP 2: CREATE EXCEL
          // ============================================
          var excel = ex.Excel.createExcel();
          var sheet = excel['Call Report'];

          // ============================================
          // ✅ STEP 3: HEADER
          // ============================================
          sheet.appendRow([
            ex.TextCellValue("Sl No"),
            ex.TextCellValue("Host ID"),
            ex.TextCellValue("Host Name"),
            ex.TextCellValue("Total Calls"),
          ]);

          // ============================================
          // ✅ STEP 4: DATA
          // ============================================
          // int index = 1;

          // groupedData.forEach((hostId, data) {
          //   sheet.appendRow([
          //     ex.IntCellValue(index),
          //     ex.TextCellValue(hostId),
          //     ex.TextCellValue(data['hostName']),
          //     ex.IntCellValue(data['count']),
          //   ]);
          //   index++;
          // });
          final sortedList = groupedData.entries.toList()
            ..sort((a, b) =>
                (b.value['count'] as int).compareTo(a.value['count'] as int));
          // int index = 1;

          // for (var entry in sortedList) {
          //   // sheet.appendRow([
          //   //   ex.IntCellValue(index),
          //   //   ex.TextCellValue(entry.key),
          //   //   ex.TextCellValue(entry.value['hostName']),
          //   //   ex.IntCellValue(entry.value['count']),
          //   // ]);

          //   index++;
          // }
          for (var entry in sortedList) {
            final hostId = entry.key;
            final hostName = entry.value['hostName'];
            final count = entry.value['count'];

            print("$hostId    $hostName    $count");
          }
          // ============================================
          // ✅ STEP 5: CONVERT TO BYTES
          // ============================================
          // final bytes = excel.encode();

          // // ============================================
          // // ✅ STEP 6: DOWNLOAD FILE (WEB)
          // // ============================================
          // final blob = html.Blob([bytes]);
          // final url = html.Url.createObjectUrlFromBlob(blob);

          // final anchor = html.AnchorElement(href: url)
          //   ..setAttribute("download", "call_history.xlsx")
          //   ..click();

          // html.Url.revokeObjectUrl(url);

          // print("Excel Download Triggered");
        }
        return callData;
      },
    );
  }

  Stream<List<CallModel>> getHostCallHistory({required String hid}) {
    return _voiceCall
        .where('hostId', isEqualTo: hid)
        // .where('createdDate',
        //     isGreaterThanOrEqualTo: DateTime(DateTime.now().year,
        //         DateTime.now().month, DateTime.now().day, 1, 0, 0, 0))
        // .where('createdDate',
        //     isLessThanOrEqualTo: DateTime(DateTime.now().year,
        //         DateTime.now().month, DateTime.now().day, 23, 59, 59))
        .where(Filter.or(Filter('ended', isEqualTo: true),
            Filter('rejected', isEqualTo: true)))
        .orderBy("createdDate", descending: true)
        .snapshots()
        .map((event) {
      List<CallModel> callData = [];

      if (event.docs.isNotEmpty) {
        for (var a in event.docs) {
          final data = a.data() as Map<String, dynamic>?;
          if (data != null) {
            try {
              callData.add(CallModel.fromJson(data));
            } catch (e) {
              print("Error parsing document: $e  ${data["id"]}");
            }
          } else {
            print("Document data is null");
          }
        }
      }

      return callData;
    });
  }

  Stream<HostModel> getHostData({required String hostId}) {
    return _host.doc(hostId).snapshots().map(
          (event) => HostModel.fromJson(event.data() as Map<String, dynamic>),
        );
  }

  editUser({required UserModel userModel}) {
    try {
      // UserModel user=userModel.copyWith(name: userModel.name,phoneNumber: userModel.phoneNumber,coins: userModel.coins );
      _user.doc(userModel.uid).set(userModel.toMap());
      print("qqqqqqqqqqqq");

      return right(userModel);
    } catch (e) {
      left(Failure(e.toString()));
    }
  }

  addCoin(
      {required UserModel userModel,
      required int newCoin,
      required String adminId}) {
    try {
      // FirebaseFirestore.instance.runTransaction(
      //   (transaction) {
      //     try {
      DocumentReference coinRef = FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(userModel.uid)
          .collection(FirebaseConstants.userWalletCollection)
          .doc();
      CoinWallet walletData = CoinWallet(
        amount: 0,
        invoiceNo: 10000 + math.Random().nextInt(999999 - 10000 + 1),
        // amount: 0,
        // planId: '',
        reference: coinRef,
        hostId: "",
        userId: userModel.uid,
        coin: newCoin,
        docId: coinRef.id,
        createdDate: DateTime.now(),
        status: 2,
        narration: "Get Coin From Admin",
        adminId: adminId,
        search: setSearchParam(userModel.name),
      );
      coinRef.set(walletData.toJson());
      userModel.reference.update(userModel.toMap());

      return right(userModel);
      //     } catch (e) {
      //       rethrow;
      //     }
      //   },
      // );
    } catch (e) {
      left(Failure(e.toString()));
    }
  }

  removeCoins(
      {required UserModel userModel,
      required String adminId,
      required int oldCoin}) {
    try {
      DocumentReference coinRef = FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(userModel.uid)
          .collection(FirebaseConstants.userWalletCollection)
          .doc();
      CoinWallet walletData = CoinWallet(
        amount: 0,
        invoiceNo: 10000 + math.Random().nextInt(999999 - 10000 + 1),
        // amount: 0,
        // planId: '',
        reference: coinRef,
        hostId: "",
        userId: userModel.uid,
        coin: oldCoin,
        docId: coinRef.id,
        createdDate: DateTime.now(),
        status: 1,
        narration: "Coins are Removed From Admin",
        adminId: adminId,
        search: setSearchParam(userModel.name),
      );
      coinRef.set(walletData.toJson());
      userModel.reference.update(userModel.toMap());

      return right(userModel);
      //     } catch (e) {
      //       rethrow;
      //     }
      //   },
      // );
    } catch (e) {
      left(Failure(e.toString()));
    }
  }

  FutureEither withdrawCoin(
      {required HostModel hostData,
      required int withdrawCoin,
      required String narration,
      required String adminId}) async {
    try {
      // FirebaseFirestore.instance.runTransaction(
      //   (transaction) {
      //     try {
      DocumentReference coinRef = FirebaseFirestore.instance
          .collection(FirebaseConstants.hostCollections)
          .doc(hostData.id)
          .collection(FirebaseConstants.hostWalletCollection)
          .doc();
      CoinWallet walletData = CoinWallet(
        amount: hostData.amount,
        invoiceNo: 10000 + math.Random().nextInt(999999 - 10000 + 1),
        // planId: '',
        reference: coinRef,
        hostId: hostData.id,
        userId: '',
        coin: withdrawCoin,
        docId: coinRef.id,
        createdDate: DateTime.now(),
        status: 1,
        narration: narration,
        adminId: adminId,
        search: setSearchParam(hostData.name),
      );
      coinRef.set(walletData.toJson());
      hostData.reference.update(hostData.copyWith(amount: 0).toJson());

      return right(hostData);
      //     } catch (e) {
      //       rethrow;
      //     }
      //   },
      // );
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Future<List<UserModel>> getUsersDataPaginated({
    required DocumentSnapshot? lastDoc,
    int limit = 1000,
  }) async {
    try {
      Query query = _user
          .where("delete", isEqualTo: false)
          .orderBy('coins', descending: true)
          .limit(limit);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => UserModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      log('Firestore error: $e');
      return [];
    }
  }

  Future<QuerySnapshot<Map<String, dynamic>>> getUsersSnapshotPaginated({
    required DocumentSnapshot? lastDoc,
    int limit = 1000,
  }) {
    Query<Map<String, dynamic>> query = _user
        .withConverter<Map<String, dynamic>>(
          fromFirestore: (snapshot, _) => snapshot.data()!,
          toFirestore: (data, _) => data,
        )
        .where("delete", isEqualTo: false)
        .orderBy('coins', descending: true)
        .limit(limit);

    if (lastDoc != null) {
      query = query.startAfterDocument(lastDoc);
    }

    return query.get();
  }

  CollectionReference get _voiceCall =>
      _firestore.collection(FirebaseConstants.voiceCallCollections);
  CollectionReference get _host =>
      _firestore.collection(FirebaseConstants.hostCollections);

  CollectionReference get _user =>
      _firestore.collection(FirebaseConstants.usersCollection);
  CollectionReference get _userWallet =>
      _firestore.collection(FirebaseConstants.userWalletCollection);
  DocumentReference get _settings => _firestore
      .collection(FirebaseConstants.settingsCollections)
      .doc(FirebaseConstants.settingsCollections);
}
