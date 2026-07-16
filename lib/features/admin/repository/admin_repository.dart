import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hello_talk_admin/core/commens/fialure.dart';
import 'package:hello_talk_admin/core/commens/typedef.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';
import 'package:hello_talk_admin/models/admin_model.dart';
import 'package:hello_talk_admin/models/app_model.dart';
import 'package:hello_talk_admin/models/setting_model.dart';

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(
      fireStor: ref.watch(fireStoreProvider), auth: ref.watch(authProvider));
});

class AdminRepository {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  AdminRepository(
      {required FirebaseFirestore fireStor, required FirebaseAuth auth})
      : _firestore = fireStor,
        _auth = auth;
  CollectionReference get _admin =>
      _firestore.collection(FirebaseConstants.adminCollections);
  DocumentReference get _settings => _firestore
      .collection(FirebaseConstants.settingsCollections)
      .doc(FirebaseConstants.settingsCollections);

  Stream<SettingsModel> getSettings() {
    return _firestore
        .collection(FirebaseConstants.settingsCollections)
        .doc(FirebaseConstants.settingsCollections)
        .snapshots()
        .map(
          (event) =>
              SettingsModel.fromJson(event.data() as Map<String, dynamic>),
        );
  }

  Stream<String> getApp(
      {required String appName,
      required String platform,
      required String fieldIOS,
      required String fieldAndroid}) {
    final docRef = appName == "cutekaari"
        ? _firestore.collection("koottukaariFl").doc("koottukaariFl")
        : _firestore
            .collection(FirebaseConstants.settingsCollections)
            .doc(appName);
    return docRef.snapshots().map(
      (event) {
        if (!event.exists || event.data() == null) {
          return "";
        }
        Map<String, dynamic> data = event.data() as Map<String, dynamic>;
        if (platform == 'Android') {
          return (data[fieldAndroid] ?? "").toString();
        } else {
          return (data[fieldIOS] ?? "").toString();
        }
      },
      // (event) => event.data() as Map<String, dynamic> ,
    );
  }

  FutureEither<AdminModel> createAdmin(
      {required String userName,
      required String password,
      required String role,
      required String email}) async {
    try {
      //check if the admin already exist
      var adminSnapshot = await _admin
          .where('name', isEqualTo: userName)
          .where("delete", isEqualTo: false)
          .get();
      if (adminSnapshot.docs.isNotEmpty) {
        throw 'Admin Already Exist';
      } else {
        int count = 0;
        DocumentSnapshot settings = await _settings.get();
        SettingsModel settingsModel =
            SettingsModel.fromJson(settings.data() as Map<String, dynamic>);
        SettingsModel set =
            settingsModel.copyWith(adminId: settingsModel.adminId + 1);
        await _settings.update(set.toJson());
        count = int.tryParse(settingsModel.adminId.toString())!;

        //add Admin
        var i = Timestamp.now().millisecondsSinceEpoch;
        String docId = 'A$count-$i'.toString();
        String id = docId.substring(0, 15);
        DocumentReference reference = _admin.doc(id);
        await _auth.createUserWithEmailAndPassword(
            email: email, password: password);
        AdminModel adminModel = AdminModel(
          name: userName,
          password: password,
          email: email,
          search: setSearchParam(
              '${userName.toUpperCase().trim()}  ${email.toUpperCase().trim()}'),
          delete: false,
          createdTime: DateTime.now(),
          reference: reference,
          id: id,
          role: role,
          status: 0,
        );
        await _admin.doc(id).set(adminModel.toJson());

        return right(adminModel);
      }
    } on FirebaseException catch (em) {
      throw em.message!;
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  /// Unblock
  FutureVoid unBlockAdmin({required AdminModel adminModel}) async {
    try {
      AdminModel block = adminModel.copyWith(delete: false);
      return right(await adminModel.reference!.update(block.toJson()));
    } on FirebaseException catch (e) {
      throw e.message!;
    } catch (error) {
      return left(Failure(error.toString()));
    }
  }

  /// block
  FutureVoid blockAdmin({required AdminModel adminModel}) async {
    try {
      AdminModel block = adminModel.copyWith(delete: true);
      return right(await adminModel.reference!.update(block.toJson()));
    } on FirebaseException catch (e) {
      throw e.message!;
    } catch (error) {
      return left(Failure(error.toString()));
    }
  }

  Stream<QuerySnapshot<Object?>> getAdmin({required String search}) {
    return _admin
        .where('delete', isEqualTo: false)
        .where('search',
            arrayContains: search.isEmpty ? null : search.toUpperCase().trim())
        .orderBy('createdTime', descending: true)
        .snapshots();
  }

  Stream<AdminModel> getSingleAdmin({required String id}) {
    return _admin.doc(id).snapshots().map(
          (event) => AdminModel.fromMap(event.data()),
        );
  }

  Stream<QuerySnapshot<Object?>> getBlockedAdmin({required String search}) {
    log(search);
    return _admin
        .where('delete', isEqualTo: true)
        .where('search',
            arrayContains: search.isEmpty ? null : search.toUpperCase().trim())
        .orderBy('createdTime', descending: true)
        .snapshots();
  }

  FutureVoid editAdmin(
      {required String existName,
      required String name,
      required String email,
      required String password,
      required String adminId,
      required String role}) async {
    try {
      //check if the admin already exist
      QuerySnapshot adminSnap = await _admin
          .where('name', isEqualTo: name)
          .where("delete", isEqualTo: false)
          .get();

      if (adminSnap.docs.isEmpty || name == existName) {
        DocumentSnapshot adminModel = await _admin.doc(adminId).get();
        AdminModel admin =
            AdminModel.fromMap(adminModel.data() as Map<String, dynamic>);
        AdminModel edit = admin.copyWith(
            name: name,
            email: email,
            password: password,
            role: role,
            search: setSearchParam(
                '  ${email.toUpperCase().trim()} ${name.toUpperCase().trim()} '));
        return right(_admin.doc(adminId).update(edit.toJson()));
      } else {
        throw 'Admin Already Exist';
      }
    } on FirebaseException catch (em) {
      throw em.message!;
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }
}
