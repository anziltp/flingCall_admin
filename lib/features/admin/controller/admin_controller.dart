import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/models/admin_model.dart';
import 'package:hello_talk_admin/models/setting_model.dart';

import '../repository/admin_repository.dart';

final adminControllerProvider =
    NotifierProvider<AdminController, bool>(() => AdminController());

final getAdminProvider =
    StreamProvider.family.autoDispose((ref, String search) {
  return ref.watch(adminControllerProvider.notifier).getAdmin(search: search);
});
final getSingleAdminProvider =
    StreamProvider.family.autoDispose((ref, String search) {
  return ref.watch(adminControllerProvider.notifier).getSingleAdmin(id: search);
});
// final getSettingsProvider = StreamProvider.autoDispose<SettingsModel>((ref) {
//   return ref.watch(adminControllerProvider.notifier).getSettings();
// });
final getAppProvider = StreamProvider.family.autoDispose((ref, String appData) {
  return ref.watch(adminControllerProvider.notifier).getApp(appData);
});
final getBlockedAdminProvider =
    StreamProvider.family.autoDispose((ref, String search) {
  return ref
      .watch(adminControllerProvider.notifier)
      .getBlockedAdmin(search: search);
});

class AdminController extends Notifier<bool> {
  @override
  build() {
    return false;
  }

  AdminRepository get _adminRepository => ref.read(adminRepositoryProvider);

  createAdmin(
      {required BuildContext context,
      required String userName,
      required String password,
      required String role,
      required String email}) async {
    state = true;
    final admin = await _adminRepository.createAdmin(
        userName: userName, password: password, role: role, email: email);
    state = false;
    admin.fold((l) => showSnackBarOfFailure(context, l.message), (r) {
      showSnackBarOfSuccess(context, 'Admin Created Successfully');
    });
  }

  unBlockAdmin(
      {required BuildContext context, required AdminModel adminModel}) async {
    state = true;
    final admin = await _adminRepository.unBlockAdmin(adminModel: adminModel);
    state = false;
    admin.fold((l) => showSnackBarOfFailure(context, l.message), (r) {
      showSnackBarOfSuccess(context, 'Admin UnBlocked Successfully');
    });
  }

  Stream<SettingsModel> getSettings() {
    return _adminRepository.getSettings();
  }

  Stream<String> getApp(String app) {
    Map<String, dynamic> appData = jsonDecode(app);
    String appName = appData['appName'];
    String platform = appData['platform'];
    String fieldAndroid = appData['fieldAndroid'];
    String fieldIOS = appData['fieldIOS'];
    return _adminRepository.getApp(
      fieldAndroid: fieldAndroid,
      fieldIOS: fieldIOS,
      appName: appName,
      platform: platform,
    );
  }

  blockAdmin(
      {required BuildContext context, required AdminModel adminModel}) async {
    state = true;
    final admin = await _adminRepository.blockAdmin(adminModel: adminModel);
    state = false;
    admin.fold((l) => showSnackBarOfFailure(context, l.message), (r) {
      showSnackBarOfSuccess(context, 'Admin Blocked Successfully');
    });
  }

  Stream<QuerySnapshot<Object?>> getAdmin({required String search}) {
    return _adminRepository.getAdmin(search: search);
  }

  Stream<AdminModel> getSingleAdmin({required String id}) {
    return _adminRepository.getSingleAdmin(id: id);
  }

  Stream<QuerySnapshot<Object?>> getBlockedAdmin({required String search}) {
    return _adminRepository.getBlockedAdmin(search: search);
  }

  editAdmin(
      {required String name,
      required String password,
      required String email,
      required String role,
      required BuildContext context,
      required String existName,
      required String adminId}) async {
    state = true;
    final manager = await _adminRepository.editAdmin(
        password: password,
        email: email,
        name: name,
        adminId: adminId,
        role: role,
        existName: existName);
    state = false;
    manager.fold((l) => showSnackBarOfFailure(context, l.message), (r) {
      showSnackBarOfSuccess(context, 'Admin Edited Successfully');
      Navigator.pop(context);
    });
  }
}
