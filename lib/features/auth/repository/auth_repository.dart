import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/commens/fialure.dart';
import '../../../core/commens/typedef.dart';
import '../../../core/constants/firebase_constants.dart';
import '../../../core/firebase_providers.dart';
import '../../../models/admin_model.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) {
    return AuthRepository(
        firestore: ref.watch(fireStoreProvider), auth: ref.watch(authProvider));
  },
);

class AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthRepository(
      {required FirebaseFirestore firestore, required FirebaseAuth auth})
      : _firestore = firestore,
        _auth = auth;

  FutureEither<AdminModel> signInAdmin(
      {required String email, required String password}) async {
    log("aaaaaaqqq");
    try {
      log("bbbb");
      // await _auth.signInWithEmailAndPassword(email: email, password: password);
      var adminDoc = await FirebaseFirestore.instance
          .collection("adminUser")
          .where('email', isEqualTo: email)
          .where('password', isEqualTo: password)
          .limit(1)
          .get();
      log("cccc");
      if (adminDoc.docs.isNotEmpty) {
        AdminModel adminModel = AdminModel.fromMap(adminDoc.docs.first.data());
        log("dddd");
        if (!adminModel.delete) {
          log("eeeeeeeee");
          if (adminModel.email == email && adminModel.password == password) {
            log("ffffffff");
            return right(adminModel);
          } else {
            log("gggggg");
            throw "Invalid Email or Password";
          }
        } else {
          log("hhhhhhhhh");
          throw 'Your Blocked';
        }

        // var userData = await _auth.createUserWithEmailAndPassword(
        //     email: email, password: password);
        // log("aaaa");
        // if (userData.user != null) {
        //   log(userData.user.toString());
        //   DocumentReference adminref = FirebaseFirestore.instance
        //       .collection(FirebaseConstants.adminCollections)
        //       .doc();
        //   AdminModel adminData = AdminModel(
        //     name: "",
        //     password: password,
        //     email: email,
        //     id: adminref.id,
        //     role: "",
        //     createdTime: DateTime.now(),
        //     status: 1,
        //     delete: false,
        //     search: setSearchParam(email),
        //   );
        //   adminref.set(adminData.toJson());
        //   return right(adminData);
        // } else {
        //   return left(Failure("user null"));
        // }
      } else {
        return left(Failure('Incorrect password or email'));
      }
    } on FirebaseException catch (em) {
      log("11 $em");
      return left(Failure(em.message.toString()));
      // throw em.message!;
    } on SocketException {
      return left(Failure('Check your Connection'));
    } catch (e) {
      log("11 $e");
      return left(Failure(e.toString()));
    }
  }

  getAdmin({required String email, required String password}) async {
    var adminSnapshot = await _admin
        .where('email', isEqualTo: email)
        .where('password', isEqualTo: password)
        .get();
    DocumentSnapshot admin = adminSnapshot.docs.first;
    AdminModel adminModel =
        AdminModel.fromMap(admin.data() as Map<String, dynamic>);

    return adminModel;
  }

  getLoggedAdmin(String aid) async {
    log("uid $aid");
    DocumentSnapshot admin = await _admin.doc(aid).get();
    AdminModel adminModel =
        AdminModel.fromMap(admin.data() as Map<String, dynamic>);
    return adminModel;
  }

  void logout() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.remove('uid');
  }

  CollectionReference get _admin =>
      _firestore.collection(FirebaseConstants.adminCollections);
}
