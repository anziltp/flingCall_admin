import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/features/auth/screens/homepage.dart';
import 'package:hello_talk_admin/models/admin_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../repository/auth_repository.dart';
import '../screens/login.dart';
import '../screens/sidemenu.dart';

final admiqwsnProvider = NotifierProvider<Admin, AdminModel?>(() => Admin());

final adminProvider = NotifierProvider<Admin, AdminModel?>(() => Admin());

final authControllerProvider =
    NotifierProvider<AuthController, bool>(() => AuthController());

class AuthController extends Notifier<bool> {
  @override
  bool build() {
    return false;
  }

  AuthRepository get _authRepository => ref.read(authRepositoryProvider);

  signInAdmin(
      {required String email,
      required String password,
      required BuildContext context}) async {
    final admin =
        await _authRepository.signInAdmin(email: email, password: password);
    admin.fold(
      (l) {
        log('error ${l.message.toString()}');
        return showSnackBarOfFailure(context, l.message.toString());
        // if (l.message != 'Your Blocked') {

        //   return showSnackBarOfFailure(context, l.message.toString());
        //   // context, 'Invalid Username/Password or Admin No Longer Exist');
        // } else {
        //   return showSnackBarOfFailure(context, l.message);
        // }
      },
      (adminModel) async {
        ref.watch(adminProvider.notifier).update(adminModel);
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('uid', adminModel.id);

        if (context.mounted) {
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const Homepage(),
              ),
              (route) => false);
        }
      },
    );
  }

  logOut(BuildContext context, WidgetRef ref) {
    ref.read(selectedIndexProvider.notifier).update((state) => 0);
    ref.read(subTabIndexProvider.notifier).update((state) => 0);
    _authRepository.logout();
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
        (route) => false);
  }

  getLoggedAdmin(String aid) {
    return _authRepository.getLoggedAdmin(aid);
  }
}

class Admin extends Notifier<AdminModel?> {
  @override
  AdminModel? build() {
    return null;
  }

  update(AdminModel adminModel) {
    state = adminModel;
  }
}
