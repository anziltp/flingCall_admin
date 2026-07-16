import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hello_talk_admin/core/commens/fialure.dart';
import 'package:hello_talk_admin/core/commens/typedef.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';
import 'package:hello_talk_admin/models/host_model.dart';
import 'package:hello_talk_admin/models/setting_model.dart';
import 'package:hello_talk_admin/models/userModel.dart';

final hostRepositoryProvider = Provider((ref) {
  return HostRepository(firestore: ref.watch(fireStoreProvider), ref: ref);
});

class HostRepository {
  final FirebaseFirestore _firestore;
  HostRepository(
      {required FirebaseFirestore firestore, required ProviderRef ref})
      : _firestore = firestore;

  FutureEither addHost({
    required HostModel host,
  }) async {
    try {
      return FirebaseFirestore.instance.runTransaction((transaction) async {
        try {
          var a = await _host.where('email', isEqualTo: host.email).get();
          if (a.docs.isNotEmpty) {
            return left(Failure("Email already exist"));
          } else {
            int count = 0;
            DocumentSnapshot settings = await transaction.get(_settings);
            // DocumentSnapshot settings = await _settings.get();
            SettingsModel settingsModel =
                SettingsModel.fromJson(settings.data() as Map<String, dynamic>);
            SettingsModel set =
                settingsModel.copyWith(hostId: settingsModel.hostId + 1);
            transaction.update(_settings, set.toJson());
            count = int.tryParse(settingsModel.hostId.toString()) ?? 0;
            DocumentReference newref = _firestore
                .collection(FirebaseConstants.hostCollections)
                .doc('H$count-${DateTime.now().millisecondsSinceEpoch}');
            HostModel hostModel =
                host.copyWith(id: newref.id, reference: newref);
            print("1111111111111111111111111111");
            log("hostmodel ${hostModel.toJson()}");
            log("111111111 $newref");
            transaction.set(newref, hostModel.toJson());

            return right(hostModel);
          }
        } catch (e) {
          rethrow;
        }
      });
    } catch (e) {
      print(e.toString());
      return left(Failure(e.toString()));
    }
  }

  Stream<QuerySnapshot> getAllAgents({
    required String status,
    required String search,
  }) {
    return _agent
        .where('deleted', isEqualTo: status != 'Active')
        .where('search',
            arrayContains: search.isEmpty ? null : search.toUpperCase().trim())
        .orderBy('createdDate', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot> getApprovedHost(
      {required String status, required String search, required bool active}) {
    if (status == 'Approved') {
      return _host
          .where('status', isEqualTo: 1)
          .where('search',
              arrayContains:
                  search.isEmpty ? null : search.toUpperCase().trim())
          .where('block', isEqualTo: active)
          .orderBy('createdDate', descending: true)
          .snapshots();
    } else if (status == 'Waiting') {
      return _host
          .where('status', isEqualTo: 0)
          .where('search',
              arrayContains:
                  search.isEmpty ? null : search.toUpperCase().trim())
          .orderBy('createdDate', descending: true)
          .snapshots();
    } else {
      return _host
          .where('status', isEqualTo: 2)
          .where('search',
              arrayContains:
                  search.isEmpty ? null : search.toUpperCase().trim())
          .orderBy('createdDate', descending: true)
          .snapshots();
    }

    // print('Requested Status: $status');
    //
    // Query query;
    // switch (status) {
    //   case 'Waiting':
    //     query = _host.where('status', isEqualTo: 0);
    //     break;
    //   case 'Approved':
    //     query = _host.where('status', isEqualTo: 1);
    //     break;
    //   case 'Rejected':
    //     query = _host.where('status', isEqualTo: 2);
    //     break;
    //   default:
    //     query = _host; // Return all data if the status is not recognized
    // }
    //
    // return query.snapshots();
  }

  // Future<Either<Failure, List<Map<String, dynamic>>>> getHostEarnings() async {
  //   try {
  //     log("function started");
  //     // Define date range
  //     final startDate = DateTime(2025, 8, 12, 7, 0, 0); // 12 Aug 2025 07:00
  //     final endDate = DateTime(2025, 8, 13, 7, 0, 0); // 13 Aug 2025 07:00

  //     final hostsSnapshot = await _firestore
  //         .collection('host')
  //         .where('status', isEqualTo: 1)
  //         .where('block', isEqualTo: false)
  //         .get();
  //     log("fits collection get");
  //     List<Map<String, dynamic>> results = [];

  //     for (final hostDoc in hostsSnapshot.docs) {
  //       final hostId = hostDoc.id;
  //       final hostname = hostDoc.data()['name'] ?? '';

  //       // Query hostWallet subcollection
  //       final walletSnapshot = await _firestore
  //           .collection('host')
  //           .doc(hostId)
  //           .collection('hostWallet')
  //           .where('createdDate',
  //               isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
  //           .where('createdDate', isLessThan: Timestamp.fromDate(endDate))
  //           .get();

  //       log("fits sub collection get");
  //       // Sum coins with narration filter
  //       int earnedCoins = 0;
  //       for (final walletDoc in walletSnapshot.docs) {
  //         final data = walletDoc.data();
  //         final coin = data['coin'];
  //         final narration = data['narration'];

  //         if (narration == "Coins Credited from Call" ||
  //             narration == "Coin Deducted for Video call") {
  //           if (coin is int) {
  //             earnedCoins += coin;
  //           } else if (coin is double) {
  //             earnedCoins += coin.toInt();
  //           }
  //         }
  //       }

  //       // ✅ Only add if earnedCoins > 0
  //       if (earnedCoins > 0) {
  //         results.add({
  //           'hostname': hostname,
  //           'hostId': hostId,
  //           'earnedCoins': earnedCoins,
  //         });
  //       }
  //     }

  //     log("return right");
  //     return Right(results);
  //   } catch (e) {
  //     log("return left");
  //     return Left(Failure(e.toString()));
  //   }
  // }
  Future<Either<Failure, List<UserModel>>> getHostEarnings() async {
    try {
      log("function started");
      // Define date range
      final startDate = DateTime(2025, 8, 12, 7, 0, 0); // 12 Aug 2025 07:00
      final endDate = DateTime(2025, 8, 13, 7, 0, 0); // 13 Aug 2025 07:00

      final hostsSnapshot = await _firestore
          .collection('users')
          .where('status', isEqualTo: 0)
          .get();
      log("fits collection get ${hostsSnapshot.docs.length}");
      List<UserModel> results = [];

      for (final hostDoc in hostsSnapshot.docs) {
        log("in loop ${hostDoc.id}");
        // final merchantReferenceId =
        //     jsonDecode(hostDoc.data()['data']['merchantReferenceId']);
        // log('merchantReferenceId $merchantReferenceId');
        // final hostId = merchantReferenceId['userId'];
        // final planId = merchantReferenceId['planId'];
        // final hostname = hostDoc.data()['data']['payerName'] ?? '';
        // final amount = hostDoc.data()['data']['amount'] ?? '';

        // Query hostWallet subcollection
        // final walletSnapshot = await _firestore
        //     .collection('host')
        //     .doc(hostId)
        //     .collection('hostWallet')
        //     .where('createdDate',
        //         isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
        //     .where('createdDate', isLessThan: Timestamp.fromDate(endDate))
        //     .get();

        // log("fits sub collection get");
        // // Sum coins with narration filter
        // int earnedCoins = 0;
        // for (final walletDoc in walletSnapshot.docs) {
        //   final data = walletDoc.data();
        //   final coin = data['coin'];
        //   final narration = data['narration'];

        //   if (narration == "Coins Credited from Call" ||
        //       narration == "Coin Deducted for Video call") {
        //     if (coin is int) {
        //       earnedCoins += coin;
        //     } else if (coin is double) {
        //       earnedCoins += coin.toInt();
        //     }
        //   }
        // }

        // ✅ Only add if earnedCoins > 0
        // if (earnedCoins > 0) {
        results.add(UserModel.fromMap(hostDoc.data()));
        // }
      }

      log("return right");
      return Right(results);
    } catch (e, s) {
      log("return left $s");
      log("return left");
      return Left(Failure(e.toString()));
    }
  }

  Stream<HostModel> getHostById(String id) {
    return _host.doc(id).snapshots().map((event) {
      return HostModel.fromJson(event.data() as Map<String, dynamic>);
    });
  }

  Future<int> getHostCount() async {
    var data =
        _host.where('status', isEqualTo: 1).where('block', isEqualTo: false);
    AggregateQuerySnapshot query = await data.count().get();
    return query.count ?? 0;
  }

  DocumentReference get _settings => _firestore
      .collection(FirebaseConstants.settingsCollections)
      .doc(FirebaseConstants.settingsCollections);
  CollectionReference get _host =>
      _firestore.collection(FirebaseConstants.hostCollections);
  CollectionReference get _agent =>
      _firestore.collection(FirebaseConstants.agentsCollections);
}
