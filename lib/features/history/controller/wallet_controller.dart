import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/features/history/repository/wallet_repository.dart';

final walletControllerProvider =
    StateNotifierProvider<WalletController, bool>((ref) {
  final walletRepository = ref.watch(walletRepositoryProvider);
  return WalletController(walletRepository: walletRepository);
});

final getWalletHistoryProvider =
    StreamProvider.family<QuerySnapshot<Object?>, String>(
  (ref, data) {
    return ref
        .watch(walletControllerProvider.notifier)
        .getWalletHistory(data: data);
  },
);
final getPayOutHistoryProvider =
    StreamProvider.family<QuerySnapshot<Object?>, String>(
  (ref, data) {
    return ref
        .watch(walletControllerProvider.notifier)
        .getPayOutHistory(data: data);
  },
);
final getCallHistoryProvider =
    StreamProvider.family<QuerySnapshot<Object?>, String>(
  (ref, data) {
    return ref
        .watch(walletControllerProvider.notifier)
        .getCallHistory(data: data);
  },
);
final getRingingCallsProvider = StreamProvider<QuerySnapshot<Object?>>(
  (ref) {
    return ref.watch(walletControllerProvider.notifier).getRingingCalls();
  },
);
final getInCallCallsProvider = StreamProvider<QuerySnapshot<Object?>>(
  (ref) {
    return ref.watch(walletControllerProvider.notifier).getInCallCalls();
  },
);
final getTodaysCallCountProvider = FutureProvider<int>(
  (ref) {
    return ref.watch(walletControllerProvider.notifier).getTodaysCallCount();
  },
);

final getTotalAmountProvider = FutureProvider.family<double, String>(
  (ref, data) {
    return ref
        .watch(walletControllerProvider.notifier)
        .getTotalAmount(data: data);
  },
);

final getPaymentByAppProvider = FutureProvider.family<double, String>(
  (ref, data) {
    return ref.watch(walletControllerProvider.notifier).getPaymentByApp(data);
  },
);

final getCashFreeTotalAmountProvider = FutureProvider.family<double, String>(
  (ref, data) {
    return ref
        .watch(walletControllerProvider.notifier)
        .getCashFreeTotalAmount(data: data);
  },
);

class WalletController extends StateNotifier<bool> {
  final WalletRepository _walletRepository;

  WalletController({required WalletRepository walletRepository})
      : _walletRepository = walletRepository,
        super(false);

  Stream<QuerySnapshot<Object?>> getWalletHistory({required String data}) {
    Map<String, dynamic> mapData = jsonDecode(data);
    DateTime? startDat = mapData["startDat"] == null
        ? null
        : DateTime.parse(mapData["startDat"]);
    DateTime? endDate =
        mapData["endDate"] == null ? null : DateTime.parse(mapData["endDate"]);
    int status = mapData["status"];
    String search = mapData["search"];
    return _walletRepository.getWalletHistory(
        endDate: endDate, startDat: startDat, status: status, search: search);
  }

  Stream<QuerySnapshot<Object?>> getPayOutHistory({required String data}) {
    Map<String, dynamic> mapData = jsonDecode(data);
    DateTime? startDat = mapData["startDat"] == null
        ? null
        : DateTime.parse(mapData["startDat"]);
    DateTime? endDate =
        mapData["endDate"] == null ? null : DateTime.parse(mapData["endDate"]);
    int status = mapData["status"];
    return _walletRepository.getPayOutHistory(
      endDate: endDate,
      startDat: startDat,
      status: status,
    );
  }

  Stream<QuerySnapshot<Object?>> getRingingCalls() {
    return _walletRepository.getRingingCalls();
  }

  Stream<QuerySnapshot<Object?>> getInCallCalls() {
    return _walletRepository.getInCallCalls();
  }

  Stream<QuerySnapshot<Object?>> getCallHistory({required String data}) {
    Map<String, dynamic> mapData = jsonDecode(data);
    DateTime? startDat = mapData["startDat"] == null
        ? null
        : DateTime.parse(mapData["startDat"]);
    DateTime? endDate =
        mapData["endDate"] == null ? null : DateTime.parse(mapData["endDate"]);
    String status = mapData["status"];
    String search = mapData["search"];
    String appName = mapData["appName"];
    return _walletRepository.getCallHistory(
        appName: appName,
        endDate: endDate,
        startDat: startDat,
        status: status,
        search: search);
  }

  Future<int> getTodaysCallCount() {
    return _walletRepository.getTodaysCallCount();
  }

  Future<double> getTotalAmount({required String data}) {
    Map dates = jsonDecode(data);
    DateTime now = DateTime.now();
    DateTime startDate = dates['startDate'] == null
        ? DateTime(now.year, now.month, now.day, 0, 0, 0)
        : DateTime.parse(dates['startDate']);
    DateTime endDate = dates['endDate'] == null
        ? DateTime(now.year, now.month, now.day, 23, 59, 59)
        : DateTime.parse(dates['endDate']);
    return _walletRepository.getTotalAmount(
        endDate: endDate, startDate: startDate);
  }

  Future<double> getPaymentByApp(String appName) {
    Map mapData=jsonDecode(appName);
    return _walletRepository.getPaymentByApp(mapData["appName"],mapData["appPackageName"]);
  }

  Future<double> getCashFreeTotalAmount({required String data}) {
    Map dates = jsonDecode(data);
    DateTime now = DateTime.now();
    DateTime startDate = dates['startDate'] == null
        ? DateTime(now.year, now.month, now.day, 0, 0, 0)
        : DateTime.parse(dates['startDate']);
    DateTime endDate = dates['endDate'] == null
        ? DateTime(now.year, now.month, now.day, 23, 59, 59)
        : DateTime.parse(dates['endDate']);
    return _walletRepository.getCashFreeTotalAmount(
        endDate: endDate, startDate: startDate);
  }
}
