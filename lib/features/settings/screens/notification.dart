/*import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';
import 'package:hello_talk_admin/models/notification_model.dart';

import '../../../core/commens/palette.dart';
import '../../../main.dart';
import '../controller/settings_controller.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  const NotificationScreen({super.key});

  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {
  TextEditingController notificationController = TextEditingController();
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
  final selectActiveProvider = StateProvider<String>((ref) => "Active");
  final selectedOptionProvider = StateProvider<String>((ref) => "Host");

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(left: width * 0.03, top: height * 0.02),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: height * 0.1,
              width: width * 0.8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Send Notification',
                    style: GoogleFonts.philosopher(
                        color: Palette.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.015),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: height * 0.05,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: width * (0.3),
                  child: TextFormField(
                    controller: notificationController,
                    keyboardType: TextInputType.name,
                    focusNode: f1,
                    cursorColor: Palette.primaryColor,
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(f2);
                    },
                    style: const TextStyle(color: Palette.primaryColor),
                    decoration: InputDecoration(
                      labelText: 'Notification',
                      labelStyle: const TextStyle(color: Palette.primaryColor),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.01),
                        borderSide:
                            const BorderSide(color: Palette.primaryColor),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.01),
                        borderSide:
                            const BorderSide(color: Palette.primaryColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(width * 0.01),
                          borderSide:
                              const BorderSide(color: Palette.primaryColor)),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: height * 0.1,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                    width: width * 0.05,
                    child: Column(
                      children: [
                        Radio(
                          value: 'Host',
                          groupValue: ref.watch(selectedOptionProvider),
                          onChanged: (value) {
                            ref.read(selectedOptionProvider.notifier).update(
                                  (state) => value!,
                                );
                          },
                        ),
                        const Text("Host"),
                      ],
                    )),
                SizedBox(
                    width: width * 0.05,
                    child: Column(
                      children: [
                        Radio(
                          value: 'user',
                          groupValue: ref.watch(selectedOptionProvider),
                          onChanged: (value) {
                            ref.read(selectedOptionProvider.notifier).update(
                                  (state) => value!,
                                );
                          },
                        ),
                        const Text("Customer"),
                      ],
                    )),
                SizedBox(
                    width: width * 0.05,
                    child: Column(
                      children: [
                        Radio(
                          value: 'All',
                          groupValue: ref.watch(selectedOptionProvider),
                          onChanged: (value) {
                            ref.read(selectedOptionProvider.notifier).update(
                                  (state) => value!,
                                );
                            print("FFFFFFFFFF");
                            print(value);
                            print(ref.read(selectedOptionProvider));
                          },
                        ),
                        const Text("All"),
                      ],
                    ))
              ],
            ),
            SizedBox(
              height: height * 0.1,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: width * 0.3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          notificationController.clear();
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(width * 0.14, height * 0.08),
                          backgroundColor: Palette.white,
                          shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(height * 0.02),
                              side: const BorderSide(color: Palette.red)),
                        ),
                        child: Text(
                          'Clear',
                          style: TextStyle(
                              fontSize: width * 0.0125,
                              fontWeight: FontWeight.bold,
                              color: Palette.red),
                        ),
                      ),
                      Consumer(builder: (context, ref, child) {
                        var data = ref.watch(getSettingsProvider);
                        return data.when(
                          data: (data) {
                            return ElevatedButton(
                              focusNode: f2,
                              onPressed: () async {
                                if (notificationController.text.isEmpty) {
                                  showSnackBarOfFailure(context,
                                      'Notification should not be empty');
                                } else {
                                  bool proceed = await alert(context,
                                      'Do you want to send this notification?');
                                  if (proceed) {
                                    DocumentReference refr = ref
                                        .watch(fireStoreProvider)
                                        .collection(FirebaseConstants
                                            .notificationCollections)
                                        .doc();
                                    NotificationModel not = NotificationModel(
                                        reference: refr,
                                        createdTime: DateTime.now(),
                                        message:
                                            notificationController.text.trim(),
                                        delete: false,
                                        search: setSearchParam(
                                            notificationController.text.trim()),
                                        seen: [],
                                        id: refr.id,
                                        topic:
                                            ref.watch(selectedOptionProvider));
                                    await not.reference.set(not.toJson());
                                    notificationController.clear();
                                    showSnackBarOfSuccess(
                                        context, 'Send Successfully');
                                  }
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(width * 0.14, height * 0.08),
                                backgroundColor: Palette.primaryColor,
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(height * 0.02),
                                    side: const BorderSide(
                                        color: Palette.primaryColor)),
                              ),
                              child: Text(
                                'Send',
                                style: TextStyle(
                                    fontSize: width * 0.0125,
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              ),
                            );
                          },
                          error: (error, stackTrace) {
                            log("error in get settings $error");
                            return const SizedBox();
                          },
                          loading: () => const SizedBox(),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}*/

// ==================================================================
// ADVANCED NOTIFICATION SCREEN
// Supports: Host / Koottukaari / CoolTalk + Android / iOS selection
// ==================================================================
// ⭐ NEW ⭐ – Multi-level target selection
// ==================================================================

import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';
import 'package:hello_talk_admin/models/notification_model.dart';

import '../../../core/commens/palette.dart';
import '../../../main.dart';
import '../controller/settings_controller.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  const NotificationScreen({super.key});

  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {
  sendNotificationFromSavedMsg({required NotificationModel model}) async {
    Map<String, dynamic> targetDatas = model.topic;
    DocumentReference docRefs = ref
        .watch(fireStoreProvider)
        .collection(FirebaseConstants.notificationCollections)
        .doc();

    NotificationModel models = NotificationModel(
      reference: docRefs,
      createdTime: DateTime.now(),
      message: model.message,
      delete: false,
      search: setSearchParam(model.message),
      seen: [],
      id: docRefs.id,
      topic: targetDatas,
    );
    await models.reference.set(models.toJson());

    showSnackBarOfSuccess(
      context,
      "Notification sended",
    );
  }

  sendNotification({required bool isSave}) async {
    String main = ref.read(targetMainProvider);
    String app = ref.read(targetCustomerAppProvider);
    String platform = ref.read(targetPlatformProvider);

    Map<String, dynamic> targetDatas = {
      "main": main,
      "app": app,
      "platform": platform,
    };
    if (isSave) {
      DocumentReference docRef =
          FirebaseFirestore.instance.collection("savedNotification").doc();

      NotificationModel model = NotificationModel(
        reference: docRef,
        createdTime: DateTime.now(),
        message: messageCtrl.text.trim(),
        delete: false,
        search: setSearchParam(messageCtrl.text.trim()),
        seen: [],
        id: docRef.id,
        topic: targetDatas,
      );
      await model.reference.set(model.toJson());

      // Save to Firestore
    }
    DocumentReference docRefs = ref
        .watch(fireStoreProvider)
        .collection(FirebaseConstants.notificationCollections)
        .doc();

    NotificationModel models = NotificationModel(
      reference: docRefs,
      createdTime: DateTime.now(),
      message: messageCtrl.text.trim(),
      delete: false,
      search: setSearchParam(messageCtrl.text.trim()),
      seen: [],
      id: docRefs.id,
      topic: targetDatas, // ⭐ NEW ⭐
    );
    await models.reference.set(models.toJson());
    messageCtrl.clear();

    Navigator.pop(context);
    showSnackBarOfSuccess(
      context,
      "Notification send ${isSave ? 'and Saved' : ''} ",
    );
  }

  Future<bool> savedAlert(
    BuildContext context,
    String message, {
    FocusNode? focusNode,
  }) async {
    bool result = await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Palette.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0),
        ),
        title: Text(
          'Do you want to save this notification?',
          style: TextStyle(
            fontSize: width < 800 ? 18 : width * 0.0125,
            fontWeight: FontWeight.bold,
            color: Palette.white,
          ),
        ),
        content: Text(
          message,
          style: const TextStyle(color: Palette.white),
        ),
        actions: [
          ElevatedButton(
            onPressed: () async {
              sendNotification(isSave: false);
            },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(width < 800 ? 100 : width * 0.11,
                  width < 800 ? 45 : height * 0.06),
              backgroundColor: Palette.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(width < 800 ? 12 : height * 0.02),
                side: const BorderSide(color: Palette.white),
              ),
            ),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontSize: width < 800 ? 14 : width * 0.0125,
                fontWeight: FontWeight.bold,
                color: Palette.white,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              sendNotification(isSave: true);
            },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(width < 800 ? 100 : width * 0.11,
                  width < 800 ? 45 : height * 0.06),
              backgroundColor: Palette.white,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(width < 800 ? 12 : height * 0.02),
              ),
            ),
            child: Text(
              'Save',
              style: TextStyle(
                fontSize: width < 800 ? 14 : width * 0.0125,
                fontWeight: FontWeight.bold,
                color: Palette.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );

    return result;
  }

  Stream<QuerySnapshot> notificationStream() {
    return FirebaseFirestore.instance
        .collection("savedNotification")
        .orderBy("createdTime", descending: true)
        .where('delete', isEqualTo: false)
        .snapshots();
  }

  TextEditingController messageCtrl = TextEditingController();
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();

  // ⭐ NEW ⭐ – Main target: Host or Customer
  final targetMainProvider = StateProvider<String>((ref) => "Host");

  // ⭐ NEW ⭐ – Customer App (Koottukaari / CoolTalk / Both)
  final targetCustomerAppProvider =
      StateProvider<String>((ref) => "Koottukaari");

  // ⭐ NEW ⭐ – Platform (Android / iOS / Both)
  final targetPlatformProvider = StateProvider<String>((ref) => "Both");

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final bool isMobile = constraints.maxWidth < 800;
      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
              left: isMobile ? 16 : width * 0.03,
              right: isMobile ? 16 : width * 0.03,
              top: height * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TITLE
              SizedBox(
                height: isMobile ? 60 : height * 0.1,
                child: Text(
                  'Send Notification',
                  style: GoogleFonts.philosopher(
                    color: Palette.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: isMobile ? 24 : width * 0.015,
                  ),
                ),
              ),

              SizedBox(height: height * 0.03),

              // MESSAGE INPUT
              Row(
                mainAxisAlignment: isMobile
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: isMobile ? constraints.maxWidth * 0.9 : width * 0.35,
                    child: TextFormField(
                      controller: messageCtrl,
                      focusNode: f1,
                      cursorColor: Palette.primaryColor,
                      decoration: InputDecoration(
                        labelText: 'Notification Message',
                        labelStyle:
                            const TextStyle(color: Palette.primaryColor),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(width * 0.01),
                          borderSide:
                              const BorderSide(color: Palette.primaryColor),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(width * 0.01),
                          borderSide:
                              const BorderSide(color: Palette.primaryColor),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.05),

              Text(
                "Saved Notifications",
                style: _titleStyle(isMobile: isMobile),
              ),

              SizedBox(height: height * 0.02),

              SizedBox(
                height: height * 0.55,
                child: StreamBuilder<QuerySnapshot>(
                  stream: notificationStream(),
                  builder: (context, snapshot) {
                    // ⭐ IMPORTANT CHECKS
                    log(snapshot.hasError.toString());
                    // if (!snapshot.hasData) {
                    //   return const Center(
                    //     child: CircularProgressIndicator(),
                    //   );
                    // }
                    if (snapshot.hasError) {
                      log(snapshot.error.toString());
                      return Center(
                        child: Text("Error: ${snapshot.error}"),
                      );
                    }

                    var docs = snapshot.data!.docs;

                    if (docs.isEmpty) {
                      return const Center(
                        child: Text("No Notifications"),
                      );
                    }

                    return GridView.builder(
                      itemCount: docs.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isMobile
                            ? 1
                            : (constraints.maxWidth < 1100 ? 4 : 4),
                        crossAxisSpacing: isMobile ? 16 : width * 0.01,
                        mainAxisSpacing: isMobile ? 16 : height * 0.015,

                        // ⭐ FIXED (MORE HEIGHT → NO OVERFLOW)
                        childAspectRatio: isMobile ? 1.8 : 1.5,
                      ),
                      itemBuilder: (context, index) {
                        var data = docs[index].data() as Map<String, dynamic>;
                        NotificationModel notificationModel =
                            NotificationModel.fromMap(data);
                        Map<String, dynamic> topic = data["topic"] ?? {};

                        String main = topic["main"] ?? "";
                        String app = topic["app"] ?? "";
                        String platform = topic["platform"] ?? "";

                        return Container(
                          padding: EdgeInsets.all(width * 0.008),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),

                          // ⭐ PREVENT OVERFLOW
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // MESSAGE
                                Text(
                                  data["message"] ?? "",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: isMobile ? 18 : width * 0.015,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),

                                SizedBox(height: height * 0.008),

                                Text(
                                  "Target : $main",
                                  style: TextStyle(
                                      fontSize: isMobile ? 14 : width * 0.011),
                                ),
                                if (main != 'Host')
                                  Text(
                                    "App : $app",
                                    style: TextStyle(
                                        fontSize:
                                            isMobile ? 14 : width * 0.011),
                                  ),
                                Text(
                                  "Platform : $platform",
                                  style: TextStyle(
                                    fontSize: isMobile ? 14 : width * 0.011,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: height * 0.015),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    IconButton(
                                      onPressed: () async {
                                        bool proceed = await alert(context,
                                            "Are you sure you want to remove this notification?");
                                        if (proceed) {
                                          FirebaseFirestore.instance
                                              .collection("savedNotification")
                                              .doc(docs[index].id)
                                              .update({"delete": true});
                                        }
                                      },
                                      icon: const Icon(Icons.delete,
                                          color: Colors.red),
                                    ),
                                    SizedBox(width: width * 0.01),
                                    ElevatedButton(
                                      onPressed: () async {
                                        bool proceed = await alert(context,
                                            "Are you sure you want to send this notification?");
                                        if (proceed) {
                                          // sendNotification(isSave: false);
                                          sendNotificationFromSavedMsg(
                                              model: notificationModel);
                                        }
                                        // await showDialog(
                                        //   context: context,
                                        //   builder: (context) {
                                        //     return AlertDialog(
                                        //       content: StatefulBuilder(
                                        //         builder:
                                        //             (context, setStateDialog) {
                                        //           return SingleChildScrollView(
                                        //             child: Column(
                                        //               crossAxisAlignment:
                                        //                   CrossAxisAlignment
                                        //                       .start,
                                        //               children: [
                                        //                 // ⭐ NEW ⭐ MAIN TARGET SELECTION
                                        //                 Text("Select Target",
                                        //                     style: _titleStyle()),

                                        //                 Row(
                                        //                   children: [
                                        //                     _radio(
                                        //                       ref,
                                        //                       targetMainProvider,
                                        //                       "Host",
                                        //                       "Host",
                                        //                       refreshDialog: () =>
                                        //                           setStateDialog(
                                        //                               () {}),
                                        //                     ),
                                        //                     _radio(
                                        //                       ref,
                                        //                       targetMainProvider,
                                        //                       "Customer",
                                        //                       "Customer",
                                        //                       refreshDialog: () =>
                                        //                           setStateDialog(
                                        //                               () {}),
                                        //                     ),
                                        //                     _radio(
                                        //                       ref,
                                        //                       targetMainProvider,
                                        //                       "All",
                                        //                       "All",
                                        //                       refreshDialog: () =>
                                        //                           setStateDialog(
                                        //                               () {}),
                                        //                     )
                                        //                   ],
                                        //                 ),

                                        //                 // ⭐ CUSTOMER APP OPTIONS
                                        //                 Consumer(builder:
                                        //                     (context, ref, _) {
                                        //                   String main = ref.watch(
                                        //                       targetMainProvider);

                                        //                   if (main == "Host")
                                        //                     return const SizedBox();

                                        //                   return Column(
                                        //                     crossAxisAlignment:
                                        //                         CrossAxisAlignment
                                        //                             .start,
                                        //                     children: [
                                        //                       SizedBox(
                                        //                           height: height *
                                        //                               0.03),
                                        //                       Text("Customer App",
                                        //                           style:
                                        //                               _titleStyle()),
                                        //                       Row(
                                        //                         children: [
                                        //                           _radio(
                                        //                               ref,
                                        //                               targetCustomerAppProvider,
                                        //                               "Koottukaari",
                                        //                               "Koottukaari"),
                                        //                           _radio(
                                        //                               ref,
                                        //                               targetCustomerAppProvider,
                                        //                               "CoolTalk",
                                        //                               "CoolTalk"),
                                        //                           _radio(
                                        //                               ref,
                                        //                               targetCustomerAppProvider,
                                        //                               "TimePass",
                                        //                               "TimePass"),
                                        //                           _radio(
                                        //                               ref,
                                        //                               targetCustomerAppProvider,
                                        //                               "Both",
                                        //                               "Both"),
                                        //                         ],
                                        //                       ),
                                        //                     ],
                                        //                   );
                                        //                 }),

                                        //                 // ⭐ PLATFORM
                                        //                 SizedBox(
                                        //                     height:
                                        //                         height * 0.03),
                                        //                 Text("Platform",
                                        //                     style: _titleStyle()),

                                        //                 Row(
                                        //                   children: [
                                        //                     _radio(
                                        //                       ref,
                                        //                       targetPlatformProvider,
                                        //                       "Android",
                                        //                       "Android",
                                        //                       refreshDialog: () =>
                                        //                           setStateDialog(
                                        //                               () {}),
                                        //                     ),
                                        //                     _radio(
                                        //                       ref,
                                        //                       targetPlatformProvider,
                                        //                       "iOS",
                                        //                       "iOS",
                                        //                       refreshDialog: () =>
                                        //                           setStateDialog(
                                        //                               () {}),
                                        //                     ),
                                        //                     _radio(
                                        //                       ref,
                                        //                       targetPlatformProvider,
                                        //                       "Both",
                                        //                       "Both",
                                        //                       refreshDialog: () =>
                                        //                           setStateDialog(
                                        //                               () {}),
                                        //                     ),
                                        //                   ],
                                        //                 ),

                                        //                 SizedBox(
                                        //                     height:
                                        //                         height * 0.08),

                                        //                 // ⭐ BUTTONS
                                        //                 Row(
                                        //                   mainAxisAlignment:
                                        //                       MainAxisAlignment
                                        //                           .center,
                                        //                   children: [
                                        //                     SizedBox(
                                        //                       width: width * 0.35,
                                        //                       child: Row(
                                        //                         mainAxisAlignment:
                                        //                             MainAxisAlignment
                                        //                                 .spaceBetween,
                                        //                         children: [
                                        //                           // Clear Button
                                        //                           ElevatedButton(
                                        //                             onPressed:
                                        //                                 () {
                                        //                               messageCtrl
                                        //                                   .clear();
                                        //                               setStateDialog(
                                        //                                   () {});
                                        //                             },
                                        //                             style:
                                        //                                 _clearBtn(),
                                        //                             child:
                                        //                                 _clearText(),
                                        //                           ),

                                        //                           // SAVE BUTTON
                                        //                           ElevatedButton(
                                        //                             onPressed:
                                        //                                 () async {
                                        //                               String
                                        //                                   main =
                                        //                                   ref.read(
                                        //                                       targetMainProvider);
                                        //                               String app =
                                        //                                   ref.read(
                                        //                                       targetCustomerAppProvider);
                                        //                               String
                                        //                                   platform =
                                        //                                   ref.read(
                                        //                                       targetPlatformProvider);

                                        //                               Map<String,
                                        //                                       dynamic>
                                        //                                   targetData =
                                        //                                   {
                                        //                                 "main":
                                        //                                     main,
                                        //                                 "app":
                                        //                                     app,
                                        //                                 "platform":
                                        //                                     platform,
                                        //                               };

                                        //                               DocumentReference docRef = ref
                                        //                                   .watch(
                                        //                                       fireStoreProvider)
                                        //                                   .collection(
                                        //                                       FirebaseConstants.notificationCollections)
                                        //                                   .doc();

                                        //                               NotificationModel
                                        //                                   models =
                                        //                                   NotificationModel(
                                        //                                 reference:
                                        //                                     docRef,
                                        //                                 createdTime:
                                        //                                     DateTime
                                        //                                         .now(),
                                        //                                 message: data[
                                        //                                         "message"]
                                        //                                     .trim(),
                                        //                                 delete:
                                        //                                     false,
                                        //                                 search: setSearchParam(
                                        //                                     data["message"]
                                        //                                         .trim()),
                                        //                                 seen: [],
                                        //                                 id: docRef
                                        //                                     .id,
                                        //                                 topic:
                                        //                                     targetData,
                                        //                               );
                                        //                               await FirebaseFirestore
                                        //                                   .instance
                                        //                                   .collection(
                                        //                                       "sajad")
                                        //                                   .doc(models
                                        //                                       .id)
                                        //                                   .set(models
                                        //                                       .toJson());

                                        //                               await models
                                        //                                   .reference
                                        //                                   .set(models
                                        //                                       .toJson());

                                        //                               Navigator.pop(
                                        //                                   context);
                                        //                             },
                                        //                             style:
                                        //                                 _sendBtn(),
                                        //                             child:
                                        //                                 _sendText(),
                                        //                           ),
                                        //                         ],
                                        //                       ),
                                        //                     ),
                                        //                   ],
                                        //                 ),
                                        //               ],
                                        //             ),
                                        //           );
                                        //         },
                                        //       ),
                                        //     );
                                        //   },
                                        // );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Palette.primaryColor,
                                        minimumSize: Size(
                                            isMobile ? 80 : width * 0.06,
                                            isMobile ? 40 : height * 0.06),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: width * 0.025,
                                        ),
                                      ),
                                      child: Text(
                                        "Send",
                                        style: TextStyle(
                                          fontSize:
                                              isMobile ? 12 : width * 0.0085,
                                          color: Palette.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              SizedBox(height: height * 0.05),

              // ==================================================================
              // ⭐ NEW ⭐ MAIN TARGET SELECTION
              // ==================================================================
              Text("Select Target", style: _titleStyle(isMobile: isMobile)),

              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  _radio(ref, targetMainProvider, "Host", "Host",
                      isMobile: isMobile),
                  _radio(ref, targetMainProvider, "Customer", "Customer",
                      isMobile: isMobile),
                  _radio(ref, targetMainProvider, "All", "All",
                      isMobile: isMobile),
                ],
              ),

              // ==================================================================
              // ⭐ NEW ⭐ SHOW CUSTOMER APP OPTIONS ONLY IF Customer or All selected
              // ==================================================================
              Consumer(builder: (context, ref, _) {
                String main = ref.watch(targetMainProvider);

                if (main == "Host") return const SizedBox();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: height * 0.03),
                    Text("Customer App",
                        style: _titleStyle(isMobile: isMobile)),
                    Wrap(
                      spacing: 16,
                      runSpacing: 8,
                      children: [
                        _radio(ref, targetCustomerAppProvider, "Koottukaari",
                            "Koottukaari",
                            isMobile: isMobile),
                        _radio(ref, targetCustomerAppProvider, "CoolTalk",
                            "CoolTalk",
                            isMobile: isMobile),
                        _radio(ref, targetCustomerAppProvider, "TimePass",
                            "TimePass",
                            isMobile: isMobile),
                        _radio(ref, targetCustomerAppProvider, "Cutekaari",
                            "Cutekaari",
                            isMobile: isMobile),
                        _radio(ref, targetCustomerAppProvider, "RelaxCall",
                            "RelaxCall",
                            isMobile: isMobile),
                        _radio(ref, targetCustomerAppProvider, "Both", "Both",
                            isMobile: isMobile),
                      ],
                    ),
                  ],
                );
              }),

              // ==================================================================
              // ⭐ NEW ⭐ PLATFORM OPTIONS SHOWN ALWAYS
              // ==================================================================
              SizedBox(height: height * 0.03),
              Text("Platform", style: _titleStyle(isMobile: isMobile)),

              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  _radio(ref, targetPlatformProvider, "Android", "Android",
                      isMobile: isMobile),
                  _radio(ref, targetPlatformProvider, "iOS", "iOS",
                      isMobile: isMobile),
                  _radio(ref, targetPlatformProvider, "Both", "Both",
                      isMobile: isMobile),
                ],
              ),

              SizedBox(height: height * 0.08),

              // BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: isMobile ? constraints.maxWidth * 0.9 : width * 0.35,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Clear Button
                        ElevatedButton(
                          onPressed: () => messageCtrl.clear(),
                          style: _clearBtn(isMobile: isMobile),
                          child: _clearText(isMobile: isMobile),
                        ),

                        // Send Button
                        Consumer(builder: (context, ref, child) {
                          var settings = ref.watch(getSettingsProvider);
                          return settings.when(
                            data: (data) {
                              return ElevatedButton(
                                focusNode: f2,
                                onPressed: () async {
                                  if (messageCtrl.text.trim().isEmpty) {
                                    return showSnackBarOfFailure(
                                        context, 'Message Field Is Empty');
                                  }

                                  await savedAlert(
                                    context,
                                    "Save this notification?",
                                  );
                                },
                                style: _sendBtn(isMobile: isMobile),
                                child: _sendText(isMobile: isMobile),
                              );
                            },
                            loading: () => const SizedBox(),
                            error: (e, s) => const SizedBox(),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }

  // 🔹 Title Text Style
  TextStyle _titleStyle({bool isMobile = false}) => TextStyle(
        fontSize: isMobile ? 18 : width * 0.012,
        fontWeight: FontWeight.bold,
        color: Palette.primaryColor,
      );

  Widget _radio(
    WidgetRef ref,
    StateProvider provider,
    String label,
    String value, {
    VoidCallback? refreshDialog,
    bool isMobile = false,
  }) {
    return SizedBox(
      width: isMobile ? 120 : width * 0.12,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio(
            value: value,
            groupValue: ref.watch(provider),
            onChanged: (v) {
              ref.read(provider.notifier).state = v!;
              // messageCtrl.clear();

              if (refreshDialog != null) {
                refreshDialog();
              }
            },
          ),
          Flexible(child: Text(label)),
        ],
      ),
    );
  }

  // 🔹 Button Styling
  ButtonStyle _clearBtn({bool isMobile = false}) => ElevatedButton.styleFrom(
        minimumSize:
            Size(isMobile ? 120 : width * 0.14, isMobile ? 50 : height * 0.08),
        backgroundColor: Palette.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(isMobile ? 12 : height * 0.02),
          side: const BorderSide(color: Palette.red),
        ),
      );

  Text _clearText({bool isMobile = false}) => Text(
        'Clear',
        style: TextStyle(
          fontSize: isMobile ? 16 : width * 0.0125,
          fontWeight: FontWeight.bold,
          color: Palette.red,
        ),
      );

  ButtonStyle _sendBtn({bool isMobile = false}) => ElevatedButton.styleFrom(
        minimumSize:
            Size(isMobile ? 120 : width * 0.14, isMobile ? 50 : height * 0.08),
        backgroundColor: Palette.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(isMobile ? 12 : height * 0.02),
        ),
      );

  Text _sendText({bool isMobile = false}) => Text(
        'Send',
        style: TextStyle(
            fontSize: isMobile ? 16 : width * 0.0125,
            fontWeight: FontWeight.bold,
            color: Palette.white),
      );
}
