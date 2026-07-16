import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hello_talk_admin/core/commens/fialure.dart';
import 'package:hello_talk_admin/core/commens/typedef.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';
import 'package:hello_talk_admin/models/setting_model.dart';

final settingsRepositoryProvider = Provider((ref) {
  return SettingsRepository(firestore: ref.watch(fireStoreProvider), ref: ref);
});

class SettingsRepository {
  final FirebaseFirestore _firestore;
  SettingsRepository(
      {required FirebaseFirestore firestore, required ProviderRef ref})
      : _firestore = firestore;

  Stream<SettingsModel> getSettings() {
    return _settings.snapshots().map(
          (event) =>
              SettingsModel.fromJson(event.data() as Map<String, dynamic>),
        );
  }

  FutureEither uploadPickedImageToFirebase({
    required List<PickedImageResult> images,
    required String storeFolder,
    required String appName,
  }) async {
    try {
      List<String> downloadUrl = [];
      for (var image in images) {
// -------------------------------
        // 1️⃣ Create storage reference
        // -------------------------------
        final storageRef = FirebaseStorage.instance.ref().child(
              "$appName/$storeFolder/${DateTime.now().millisecondsSinceEpoch}.${image.extension}",
            );

        // -------------------------------
        // 2️⃣ Upload based on platform
        // -------------------------------

        // 🌐 WEB → upload bytes
        await storageRef.putData(
          image.bytes!,
          SettableMetadata(
            contentType: "image/${image.extension}",
          ),
        );
        // -------------------------------
        // 3️⃣ Get download URL
        // -------------------------------
        downloadUrl.add(await storageRef.getDownloadURL());
      }

      return Right(downloadUrl);
    } catch (e, s) {
      debugPrint("Upload error: $e");
      debugPrint("StackTrace: $s");
      return Left(Failure(e.toString()));
    }
  }

  Future<void> updateBanner({
    required List<String> banners,
    required String appName,
    required List<String> platform,
  }) async {
    // await _settings.update({
    //   'banner': FieldValue.arrayUnion(banner),
    // });

    for (var a in banners) {
      final docRef = appName == "cutekaari"
          ? _firestore.collection("koottukaariFl").doc("koottukaariFl")
          : _firestore
              .collection(FirebaseConstants.settingsCollections)
              .doc(appName);
      await docRef.collection("banners").add({

        "url": a,
        "createdDate": DateTime.now(),
        "selectedIos": platform.contains("IOS"),
        "selectedAndroid": platform.contains("Android"),
        "deleted": false,
      }).then(
        (value) {
          value.update({
            "id": value.id,
          });
        },
      );
    }
  }

  Stream<List<Map<String, dynamic>>> getBanners({
    required String appName,
    required String platforms, // 🔹 CHANGE
  }) {
    log('getBanners $appName');
    log('getBanners $platforms');
    String field = platforms == "IOS" ? "selectedIos" : "selectedAndroid";
    final docRef = appName == "cutekaari"
        ? _firestore.collection("koottukaariFl").doc("koottukaariFl")
        : _firestore
            .collection(FirebaseConstants.settingsCollections)
            .doc(appName);
    return docRef
        .collection("banners")

        .where(
          field,
          isEqualTo: true,
        )
        .where("deleted", isEqualTo: false)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((e) {
            log("getBanners ${e.id}");
            return e.data();
          }).toList(),
        );
  }

  Future<String> selectedPaymentGateway(String appName, bool isAndroid) async {
    log("appName $appName");

    DocumentReference appDoc = appName == "cutekaari"
        ? _firestore.collection("koottukaariFl").doc("koottukaariFl")
        : _firestore
            .collection(FirebaseConstants.settingsCollections)
            .doc(appName);


    var pgData = await appDoc.get();
    int pgIndex =
        pgData.get(isAndroid ? 'paymentGateway' : 'paymentGatewayIOS');
    String field = isAndroid ? "selected_android" : "selected_ios";
    // ================================
    // COOLTALK
    if (appName == "CoolTalk") {
      switch (pgIndex) {
        case 0:
          return appDoc
              .collection(FirebaseConstants.razorPayCollections)
              .where(field, isEqualTo: true)
              .where("deleted", isEqualTo: false)
              .limit(1)
              .get()
              .then((value) {
            if (value.docs.isEmpty) return "razorPay NONE";
            return "razorPay ${value.docs.first["name"]}";
          });

        case 1:
          return appDoc
              .collection(FirebaseConstants.cashFreeCollections)
              .where(field, isEqualTo: true)
              .where("deleted", isEqualTo: false)
              .limit(1)
              .get()
              .then((value) {
            if (value.docs.isEmpty) return "cashFree NONE";
            return "cashFree ${value.docs.first["email"]}";
          });

        case 2:
          return appDoc
              .collection(FirebaseConstants.payGicCollections)
              .where(field, isEqualTo: true)
              .where("deleted", isEqualTo: false)
              .limit(1)
              .get()
              .then((value) {
            if (value.docs.isEmpty) return "payGic NONE";
            return "payGic ${value.docs.first["name"]}";
          });
      }

      // Fallback for unknown pgIndex
      return "Unknown PG Index";
    }

    // ================================
    // KOOTTUKAARI (settings)
    // ================================
    // if (appName == "settings") {
    else {
      switch (pgIndex) {
        case 0:
          return appDoc
              .collection(FirebaseConstants.payGicCollections)
              .where(field, isEqualTo: true)
              .where("deleted", isEqualTo: false)
              .limit(1)
              .get()
              .then((value) {
            if (value.docs.isEmpty) return "payGic NONE";
            return "payGic ${value.docs.first["name"]}";
          });

        case 1:
          return appDoc
              .collection(FirebaseConstants.cashFreeCollections)
              .where(field, isEqualTo: true)
              .where("deleted", isEqualTo: false)
              .limit(1)
              .get()
              .then((value) {
            if (value.docs.isEmpty) return "cashFree NONE";
            return "cashFree ${value.docs.first["email"]}";
          });

        case 2:
          return appDoc
              .collection(FirebaseConstants.cashFreeCollections)
              .where(field, isEqualTo: true)
              .where("deleted", isEqualTo: false)
              .limit(1)
              .get()
              .then((value) {
            if (value.docs.isEmpty) return "cashFree NONE";
            return "cashFree ${value.docs.first["merchantId"]}";
          });
      }

      // fallback for unknown index
      return "Unknown PG Index";
    }

    // ================================
    // FALLBACK: Unknown appName
    // ================================
    // return "Unknown App";
  }

  Future<void> updatePGIndex({
    required String appName,
    required String pgIndex,
    required String pgId,
    required String platform, // ios / android
  }) async {
    DocumentReference appDoc = appName == "cutekaari"
        ? _firestore.collection("koottukaariFl").doc("koottukaariFl")
        : _firestore
            .collection(FirebaseConstants.settingsCollections)
            .doc(appName);

    final platformField =

        platform == "IOS" ? "selected_ios" : "selected_android";

    try {
      // 1️⃣ DETERMINE COLLECTION
      CollectionReference? pgCollection;
      int pgStatus = 0;
      if (appName == "CoolTalk") {
        switch (pgIndex) {
          case "razorPay":
            pgCollection =
                appDoc.collection(FirebaseConstants.razorPayCollections);
            pgStatus = 0;
            break;
          case "cashFree":
            pgCollection =
                appDoc.collection(FirebaseConstants.cashFreeCollections);
            pgStatus = 1;
            break;
          case 'payGic':
            pgCollection =
                appDoc.collection(FirebaseConstants.payGicCollections);
            pgStatus = 2;
            break;
        }
        // } else if (appName == "settings") {
      } else {
        switch (pgIndex) {
          case "payGic":
            pgCollection =
                appDoc.collection(FirebaseConstants.payGicCollections);
            pgStatus = 0;
            break;
          case "cashFree":
            pgCollection =
                appDoc.collection(FirebaseConstants.cashFreeCollections);
            pgStatus = 1;
            break;
          case "phonePe":
            pgCollection =
                appDoc.collection(FirebaseConstants.phonePeCollections);
            pgStatus = 2;
            break;
        }
      }

      if (pgCollection == null) return;

      // 2️⃣ LOAD ALL DOCS OUTSIDE TRANSACTION
      QuerySnapshot allDocs = await pgCollection.get();

      // 3️⃣ TRANSACTION: update only platform-specific field
      await FirebaseFirestore.instance.runTransaction((transaction) async {
        // Update the main PG Index
        if (platform == 'IOS') {
          transaction.update(appDoc, {'paymentGatewayIOS': pgStatus});
        } else {
          transaction.update(appDoc, {'paymentGateway': pgStatus});
        }

        // Reset platform-specific selection for ALL docs
        for (var doc in allDocs.docs) {
          transaction.update(doc.reference,
              {platformField: false, if (platform != "IOS") "selected": false});
        }

        // Set chosen doc selected
        transaction.update(pgCollection!.doc(pgId),
            {platformField: true, if (platform != "IOS") "selected": true});
      });

      log("PG updated for $platform successfully.");
    } catch (e, s) {
      log("ERROR updatePGIndex: $e");
      log(s.toString());
    }
  }

  updateWelcomeBonus(
      {required String appName,
      required String platform,
      required int bonus}) async {
    DocumentReference appDoc = appName == "cutekaari"
        ? _firestore.collection("koottukaariFl").doc("koottukaariFl")
        : _firestore
            .collection(FirebaseConstants.settingsCollections)
            .doc(appName);

    final platformField =

        platform == "IOS" ? "welcomeBonusIOS" : "welcomeBonus";

    await appDoc.update({platformField: bonus});
  }

  updateAgora({
    required String appName,
    required String platform,
    required bool agora,
  }) async {
    DocumentReference appDoc = appName == "cutekaari"
        ? _firestore.collection("koottukaariFl").doc("koottukaariFl")
        : _firestore
            .collection(FirebaseConstants.settingsCollections)
            .doc(appName);
    final updateAgora = platform == "IOS" ? "agoraIOS" : "agora";

    await appDoc.update({updateAgora: agora});
  }

  Future<bool> getAgora({
    required String appName,
    required String platform,
  }) async {
    try {
      log("appName getAgora $appName");
      String updateAgora = platform == "IOS" ? "agoraIOS" : "agora";
      var appDoc = await (appName == "cutekaari"
              ? _firestore.collection("koottukaariFl").doc("koottukaariFl")
              : _firestore
                  .collection(FirebaseConstants.settingsCollections)
                  .doc(appName))
          .get();
      bool agora = appDoc.get(updateAgora);

      return agora;
    } catch (e) {
      return false;
    }
  }

  updateSupportNumber(
      {required String appName,
      required String platform,
      required String number}) async {
    DocumentReference appDoc = appName == "cutekaari"
        ? _firestore.collection("koottukaariFl").doc("koottukaariFl")
        : _firestore
            .collection(FirebaseConstants.settingsCollections)
            .doc(appName);

    final platformField =

        platform == "IOS" ? "supportNumberIOS" : "supportNumber";

    await appDoc.update({platformField: number});
  }

  DocumentReference get _settings => _firestore
      .collection(FirebaseConstants.settingsCollections)
      .doc(FirebaseConstants.settingsCollections);
}
