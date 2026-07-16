import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';

import '../../../models/call_model.dart';
import '../../../models/host_model.dart';
import '../../../models/userModel.dart';
import '../repository/user_repository.dart';

final userControllerProvider =
    StateNotifierProvider<UserController, bool>((ref) {
  final userRepository = ref.watch(userRepositoryProvider);
  return UserController(
      userRepository: userRepository, firebase: ref.watch(fireStoreProvider));
});

final getActiveUserProvider =
    StreamProvider.family.autoDispose<QuerySnapshot<Object?>, String>(
  (ref, data) {
    return ref
        .watch(userControllerProvider.notifier)
        .getActiveUser(search: data);
  },
);
final getActiveUsersContProvider = FutureProvider<int>(
  (ref) {
    return ref.watch(userControllerProvider.notifier).getUsersCount();
  },
);
final getCoolTalkActiveUsersContProvider = FutureProvider<int>(
  (ref) {
    return ref.watch(userControllerProvider.notifier).getCoolTalkUsersCount();
  },
);
final getTimePassUsersCountProvider = FutureProvider<int>(
  (ref) {
    return ref.watch(userControllerProvider.notifier).getTimePassUsersCount();
  },
);
final getCuteKaariUsersCountProvider = FutureProvider<int>(
  (ref) {
    return ref.watch(userControllerProvider.notifier).getCuteKaariUsersCount();
  },
);
final getRelaxCallUsersCountProvider = FutureProvider<int>(
  (ref) {
    return ref.watch(userControllerProvider.notifier).getRelaxCallUsersCount();
  },
);

final getUserWalletProvider =
    StreamProvider.family.autoDispose<QuerySnapshot<Object?>, String>(
  (ref, data) {
    return ref.watch(userControllerProvider.notifier).getUserWallet(
          data: data,
        );
  },
);

final getHostWalletProvider =
    StreamProvider.family.autoDispose<QuerySnapshot<Object?>, String>(
  (ref, data) {
    return ref.watch(userControllerProvider.notifier).getHostWallet(
          data: data,
        );
  },
);

final getUserCallHistoryProvider =
    StreamProvider.family<List<CallModel>, String>(
  (ref, data) =>
      ref.watch(userControllerProvider.notifier).getCallHistory(userId: data),
);

final getHostCallHistoryProvider =
    StreamProvider.family<List<CallModel>, String>(
  (ref, data) =>
      ref.watch(userControllerProvider.notifier).getHostCallHistory(hid: data),
);
final getHostDataProvider = StreamProvider.family<HostModel, String>(
  (ref, data) =>
      ref.watch(userControllerProvider.notifier).getHostData(userId: data),
);

final getIactiveUserProvider =
    StreamProvider.family.autoDispose<QuerySnapshot<Object?>, String>(
  (ref, data) {
    return ref
        .watch(userControllerProvider.notifier)
        .getInactiveUser(search: data);
  },
);

final getUserDataProvider = StreamProvider.family<UserModel?, String>(
  (ref, data) {
    return ref.watch(userControllerProvider.notifier).getUserData(uid: data);
  },
);

class UserController extends StateNotifier<bool> {
  final UserRepository _userRepository;
  final FirebaseFirestore _firebase;

  UserController(
      {required UserRepository userRepository,
      required FirebaseFirestore firebase})
      : _userRepository = userRepository,
        _firebase = firebase,
        super(false);

  Stream<QuerySnapshot<Object?>> getActiveUser({required String search}) {
    return _userRepository.getUsers(search: search);
  }

  Future<int> getUsersCount() {
    return _userRepository.getUsersCount();
  }

  Future<int> getCoolTalkUsersCount() {
    return _userRepository.getCoolTalkUsersCount();
  }

  Future<int> getTimePassUsersCount() {
    return _userRepository.getTimePassUsersCount();
  }
Future<int> getCuteKaariUsersCount() {
    return _userRepository.getCuteKaariUsersCount();
  }

  Future<int> getRelaxCallUsersCount() {
    return _userRepository.getRelaxCallUsersCount();
  }

  Stream<QuerySnapshot<Object?>> getInactiveUser({required String search}) {
    return _userRepository.getInactiveUsers(search: search);
  }

  Stream<UserModel?> getUserData({required String uid}) {
    return _userRepository.getUserData(uid: uid);
  }

  Stream<QuerySnapshot<Object?>> getUserWallet({required String data}) {
    Map<String, dynamic> mapData = jsonDecode(data);
    String uid = mapData["uid"];
    int? status = mapData["status"];

    return _userRepository.getUserWallet(uid: uid, status: status);
  }

  Stream<QuerySnapshot<Object?>> getHostWallet({required String data}) {
    Map<String, dynamic> mapData = jsonDecode(data);
    String hid = mapData["hid"];
    int? status = mapData["status"];

    return _userRepository.getHostWallet(hid: hid, status: status);
  }

  editUser({required BuildContext context, required UserModel userModel}) {
    var data = _userRepository.editUser(userModel: userModel);
    data.fold((l) {
      showSnackBarOfFailure(context, l.message);
    }, (r) {
      showSnackBarOfSuccess(context, 'User Edited SuccessFully');
      Navigator.pop(context);
    });
  }

  Stream<List<CallModel>> getCallHistory({required String userId}) {
    return _userRepository.getUserCallHistory(userId: userId);
  }

  Stream<List<CallModel>> getHostCallHistory({required String hid}) {
    return _userRepository.getHostCallHistory(hid: hid);
  }

  Stream<HostModel> getHostData({required String userId}) {
    return _userRepository.getHostData(hostId: userId);
  }

  addCoin(
      {required BuildContext context,
      required UserModel userModel,
      required int newCoin,
      required String adminId}) {
    var data = _userRepository.addCoin(
        userModel: userModel, newCoin: newCoin, adminId: adminId);
    data.fold((l) {
      showSnackBarOfFailure(context, l.message);
    }, (r) {
      Navigator.pop(context);
      Navigator.pop(context);
      showSnackBarOfSuccess(context, 'Coin Added SuccessFully');
    });
  }

  removeCoin(
      {required BuildContext context,
      required UserModel userModel,
      required int oldCoin,
      required String adminId}) {
    var data = _userRepository.removeCoins(
        userModel: userModel, adminId: adminId, oldCoin: oldCoin);
    data.fold((l) {
      showSnackBarOfFailure(context, l.message);
    }, (r) {
      Navigator.pop(context);
      Navigator.pop(context);
      showSnackBarOfSuccess(context, 'Coin Added SuccessFully');
    });
  }

  withdrawCoin(
      {required BuildContext context,
      required HostModel hostData,
      required int withdrawCoin,
      required String narration,
      required String adminId}) async {
    var data = await _userRepository.withdrawCoin(
        narration: narration,
        hostData: hostData,
        withdrawCoin: withdrawCoin,
        adminId: adminId);
    data.fold((l) {
      showSnackBarOfFailure(context, l.message);
    }, (r) {
      showSnackBarOfSuccess(context, 'Coin withdrawn SuccessFully');
      // Navigator.pop(context);
    });
  }

  // Future<void> downloadAllUsersAndSplitExcel(BuildContext context) async {
  //   DocumentSnapshot? lastDoc;
  //   int batchIndex = 1;
  //   const int batchSize = 1000;

  //   while (true) {
  //     final snapshot = await _userRepository.getUsersSnapshotPaginated(
  //       lastDoc: lastDoc,
  //       limit: batchSize,
  //     );

  //     if (snapshot.docs.isEmpty) break;

  //     final users =
  //         snapshot.docs.map((doc) => UserModel.fromMap(doc.data())).toList();

  //      createExcelFile(users, context, batchIndex);

  //     lastDoc = snapshot.docs.last;
  //     batchIndex++;
  //   }

  //   Navigator.pop(context);
  // }

  // Future<void> downloadAllUsersToSingleExcel(BuildContext context) async {
  //   List<UserModel> allUsers = [];
  //   DocumentSnapshot? lastDoc;
  //   const int batchSize = 1000;

  //   while (true) {
  //     final snapshot = await _userRepository.getUsersSnapshotPaginated(
  //       lastDoc: lastDoc,
  //       limit: batchSize,
  //     );

  //     if (snapshot.docs.isEmpty) break;

  //     final users =
  //         snapshot.docs.map((doc) => UserModel.fromMap(doc.data())).toList();

  //     allUsers.addAll(users);
  //     lastDoc = snapshot.docs.last;
  //   }

  //   // ✅ Now generate a single Excel file from all users
  //   createSingleExcelFile(allUsers, context);

  //   Navigator.pop(context);
  // }
}
