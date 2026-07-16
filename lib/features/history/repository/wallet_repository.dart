import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';

final walletRepositoryProvider = Provider((ref) {
  return WalletRepository(firestore: ref.watch(fireStoreProvider), ref: ref);
});

class WalletRepository {
  final FirebaseFirestore _firestore;
  WalletRepository(
      {required FirebaseFirestore firestore, required ProviderRef ref})
      : _firestore = firestore;

  Stream<QuerySnapshot<Object?>> getWalletHistory(
      {required DateTime? startDat,
      required String search,
      required DateTime? endDate,
      required int status}) {
    // if (status == 0) {
    //   return _purchase
    //       .where("createdDate", isGreaterThanOrEqualTo: startDat)
    //       .where("createdDate", isLessThanOrEqualTo: endDate)
    //       .where("search",
    //           arrayContains:
    //               search.isEmpty ? null : search.toUpperCase().trim())
    //       .orderBy("createdDate", descending: true)
    //       .snapshots();
    // } else {
    return _wallet
        // .where('delete', isEqualTo: false)
        .where('status', isEqualTo: status)
        .where("search",
            arrayContains: search.isEmpty ? null : search.toUpperCase().trim())
        .where("createdDate", isGreaterThanOrEqualTo: startDat)
        .where("createdDate", isLessThanOrEqualTo: endDate)
        .orderBy('createdDate', descending: true)
        .snapshots();
    // }
  }

  Stream<QuerySnapshot<Object?>> getPayOutHistory(
      {required DateTime? startDat,
      required DateTime? endDate,
      required int status}) {
    // if (status == 0) {
    //   return _purchase
    //       .where("createdDate", isGreaterThanOrEqualTo: startDat)
    //       .where("createdDate", isLessThanOrEqualTo: endDate)
    //       .where("search",
    //           arrayContains:
    //               search.isEmpty ? null : search.toUpperCase().trim())
    //       .orderBy("createdDate", descending: true)
    //       .snapshots();
    // } else {
    return _payOut
        // .where('delete', isEqualTo: false)
        .where('status', isEqualTo: status)
        .where("createdTime", isGreaterThanOrEqualTo: startDat)
        .where("createdTime", isLessThanOrEqualTo: endDate)
        .orderBy('createdTime', descending: true)
        .snapshots();
    // }
  }

  Stream<QuerySnapshot<Object?>> getRingingCalls() {
    DateTime now = DateTime.now();
    return _voiceCall
        .where('accepted', isEqualTo: false)
        .where('ended', isEqualTo: false)
        .where('rejected', isEqualTo: false)
        .where("createdDate",
            isGreaterThanOrEqualTo:
                DateTime(now.year, now.month, now.day, 0, 0, 0, 0))
        .where("createdDate",
            isLessThanOrEqualTo: DateTime(
              now.year,
              now.month,
              now.day,
              23,
              59,
              59,
            ))
        .orderBy('createdDate', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot<Object?>> getInCallCalls() {
    DateTime now = DateTime.now();
    return _voiceCall
        .where('accepted', isEqualTo: true)
        .where('ended', isEqualTo: false)
        .where("createdDate",
            isGreaterThanOrEqualTo:
                DateTime(now.year, now.month, now.day, 0, 0, 0, 0))
        .where("createdDate",
            isLessThanOrEqualTo: DateTime(
              now.year,
              now.month,
              now.day,
              23,
              59,
              59,
            ))
        .orderBy('createdDate', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot<Object?>> getCallHistory({
    required DateTime? startDat,
    required DateTime? endDate,
    required String search,
    required String appName,
    required String status,
  }) {
    // 🔧 FIXED: Start base query
    Query query = _voiceCall
        .where(
          "createdDate",
          isGreaterThanOrEqualTo: startDat,
        )
        .where(
          "createdDate",
          isLessThanOrEqualTo: endDate,
        )
        .orderBy(
          'createdDate',
          descending: true,
        );

    // 🔧 FIXED: Apply search ONLY if not empty
    if (search.trim().isNotEmpty) {
      query = query.where(
        "search",
        arrayContains: search.toUpperCase().trim(),
      );
    }

    // 🔧 FIXED: Correct appName condition (AND instead of OR)
    if (appName.isNotEmpty && appName != "All") {
      query = query.where(
        'appName',
        isEqualTo: appName,
      );
    }

    // 🔧 FIXED: Status based filtering
    if (status == "Attend") {
      query = query.where(
        'accepted',
        isEqualTo: true,
      );
    } else if (status == "Missed") {
      query = query.where(
        'accepted',
        isEqualTo: false,
      );
    } else {
      // 🔧 FIXED: Default (All / Others)
      // No extra filter OR customize if needed
    }

    // 🔧 FIXED: Return final stream
    return query.snapshots();
  }

  Future<int> getTodaysCallCount() async {
    DateTime now = DateTime.now();
    DateTime start = DateTime(now.year, now.month, now.day, 0, 0, 0);
    DateTime end = DateTime(now.year, now.month, now.day, 23, 59, 59);
    AggregateQuerySnapshot query = await _voiceCall
        .where("createdDate", isGreaterThanOrEqualTo: start)
        .where("createdDate", isLessThanOrEqualTo: end)
        .count()
        .get();
    return query.count ?? 0;
  }

  Future<double> getTotalAmount(
      {required DateTime startDate, required DateTime endDate}) async {
    try {
      log("1");
      // Query Firestore for documents matching the conditions
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("paygic_webhooks")
          .where('statusCode', isEqualTo: 200)
          .where('txnStatus', isEqualTo: "SUCCESS")
          .where("receivedAt", isGreaterThanOrEqualTo: startDate)
          .where("receivedAt", isLessThanOrEqualTo: endDate)
          .get();
      double totalAmount = 0.0;
      for (var doc in querySnapshot.docs) {
        Map<String, dynamic>? dataList =
            doc.get('data') as Map<String, dynamic>?;
        if (dataList != null) {
          var item = dataList;
          var amount = item['amount'];
          if (amount != null) {
            if (amount is String) {
              totalAmount += double.tryParse(amount) ?? 0.0;
            } else if (amount is num) {
              totalAmount += amount.toDouble();
            }
          }
        }
      }
      return totalAmount;
    } catch (e) {
      print('Error calculating total amount: $e');
      return 0.0; // Return 0 in case of error
    }
  }

  // Future<double> getPaymentByApp(String appName) async {
  //   DateTime now = DateTime.now();
  //   DateTime startDate = DateTime(
  //     now.year,
  //     now.month,
  //     now.day,
  //     0,
  //     0,
  //     0,
  //   );

  //   DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
  //   try {
  //     QuerySnapshot querySnapshot = await FirebaseFirestore.instance
  //         .collection("paygic_webhooks")
  //         .where('statusCode', isEqualTo: 200)
  //         .where('appName', isEqualTo: appName)
  //         .where('txnStatus', isEqualTo: "SUCCESS")
  //         .where("receivedAt", isGreaterThanOrEqualTo: startDate)
  //         .where("receivedAt", isLessThanOrEqualTo: endDate)
  //         .get();
  //     double totalAmount = 0.0;
  //     for (var doc in querySnapshot.docs) {
  //       Map<String, dynamic>? dataList =
  //           doc.get('data') as Map<String, dynamic>?;
  //       if (dataList != null) {
  //         var item = dataList;
  //         var amount = item['amount'];
  //         if (amount != null) {
  //           if (amount is String) {
  //             totalAmount += double.tryParse(amount) ?? 0.0;
  //           } else if (amount is num) {
  //             totalAmount += amount.toDouble();
  //           }
  //         }
  //       }
  //     }
  //     QuerySnapshot querySnapshotCashFree = await FirebaseFirestore.instance
  //         .collection("newCashFreeOrders")
  //         .where('event', isEqualTo: "PAYMENT_SUCCESS_WEBHOOK")
  //         .where("appName", isEqualTo: appName)
  //         .where("date", isGreaterThanOrEqualTo: startDate)
  //         .where("date", isLessThanOrEqualTo: endDate)
  //         .get();
  //     for (var doc in querySnapshotCashFree.docs) {
  //       var amount = doc['amount'];
  //       if (amount != null) {
  //         if (amount is String) {
  //           totalAmount += double.tryParse(amount) ?? 0.0;
  //         } else if (amount is num) {
  //           totalAmount += amount.toDouble();
  //         }
  //       }
  //       // }
  //     }
  //     return totalAmount;
  //   } catch (e) {
  //     return 0;
  //   }
  // }

  /// 🔹 Helper method to safely parse amount
  /// 🆕 CHANGE: Centralized parsing logic
  double _parseAmount(dynamic amount) {
    if (amount == null) return 0.0;

    if (amount is String) {
      return double.tryParse(amount) ?? 0.0;
    } else if (amount is num) {
      return amount.toDouble();
    }
    return 0.0;
  }

  /// Get total payment amount by app for today
  Future<double> getPaymentByApp(String appName, String appPackageName) async {
    final DateTime now = DateTime.now();

    // 🕛 Start of today
    final DateTime startDate = DateTime(now.year, now.month, now.day);

    // 🕛 End of today
    final DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);

    double totalAmount = 0.0;

    try {
      /// ============================
      /// 🔹 PAYGIC WEBHOOK PAYMENTS
      /// ============================
      ///
      ///
      final paygicSnapshot = await FirebaseFirestore.instance
          .collection("paygic_webhooks")
          .where('statusCode', isEqualTo: 200)
          .where('appName', isEqualTo: appName)
          .where('txnStatus', isEqualTo: "SUCCESS")
          .where("appPackageName", isEqualTo: appPackageName)
          .where("receivedAt", isGreaterThanOrEqualTo: startDate)
          .where("receivedAt", isLessThanOrEqualTo: endDate)
          .get();
      log('paygicSnapshot ${paygicSnapshot.docs.length}');
      for (final doc in paygicSnapshot.docs) {
        final Map<String, dynamic>? data =
            doc.data()['data'] as Map<String, dynamic>?;

        // 🆕 CHANGE: using helper parser
        totalAmount += _parseAmount(data?['amount']);
      }

      /// ============================
      /// 🔹 CASHFREE PAYMENTS
      /// ============================
      final cashfreeSnapshot = await FirebaseFirestore.instance
          .collection("newCashFreeOrders")
          .where('event', isEqualTo: "PAYMENT_SUCCESS_WEBHOOK")
          .where("appName", isEqualTo: appName)
          .where("appPackageName", isEqualTo: appPackageName)
          .where("date", isGreaterThanOrEqualTo: startDate)
          .where("date", isLessThanOrEqualTo: endDate)
          .get();

      for (final doc in cashfreeSnapshot.docs) {
        // 🆕 CHANGE: using helper parser
        final Map<String, dynamic>? responseOrderData =
            doc.data()['response']['data']['order'] as Map<String, dynamic>?;
        totalAmount += _parseAmount(responseOrderData!['order_amount']);
      }

      final razorpaySnapshot = await FirebaseFirestore.instance
          .collection("razorpayOrder")
          .where('isproduction', isEqualTo: true)
          .where("appName", isEqualTo: appName)
          .where("appPackageName", isEqualTo: appPackageName)
          .where("receivedAt", isGreaterThanOrEqualTo: startDate)
          .where("receivedAt", isLessThanOrEqualTo: endDate)
          .get();
      for (var doc in razorpaySnapshot.docs) {
        //   log('razorpay amount get');
        totalAmount += _parseAmount(doc['amount'] / 100);
      }

      return totalAmount;
    } catch (e, stack) {
      debugPrint("❌ getPaymentByApp error: $e");
      debugPrintStack(stackTrace: stack);
      return 0.0;
    }
  }

  Future<double> getCashFreeTotalAmount(
      {required DateTime startDate, required DateTime endDate}) async {
    try {
      log("1");
      // Query Firestore for documents matching the conditions
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("newCashFreeOrders")
          .where('event', isEqualTo: "PAYMENT_SUCCESS_WEBHOOK")
          .where("date", isGreaterThanOrEqualTo: startDate)
          .where("date", isLessThanOrEqualTo: endDate)
          .get();
      double totalAmount = 0.0;
      for (var doc in querySnapshot.docs) {
        // Map<String, dynamic>? dataList =
        //     doc.get('data') as Map<String, dynamic>?;
        // if (dataList != null) {
        // var item = doc.data();
        var amount = doc['amount'];
        if (amount != null) {
          if (amount is String) {
            totalAmount += double.tryParse(amount) ?? 0.0;
          } else if (amount is num) {
            totalAmount += amount.toDouble();
          }
        }
        // }
      }
      return totalAmount;
    } catch (e) {
      print('Error calculating total amount: $e');
      return 0.0; // Return 0 in case of error
    }
  }

  Query<Map<String, dynamic>> get _wallet =>
      _firestore.collectionGroup(FirebaseConstants.userWalletCollection);
  Query<Map<String, dynamic>> get _payOut =>
      _firestore.collectionGroup(FirebaseConstants.payOutCollections);
  Query<Map<String, dynamic>> get _purchase =>
      _firestore.collectionGroup(FirebaseConstants.pendingPaymentCollection);

  CollectionReference get _voiceCall =>
      _firestore.collection(FirebaseConstants.voiceCallCollections);
}
