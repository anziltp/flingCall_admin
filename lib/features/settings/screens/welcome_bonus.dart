import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/features/admin/controller/admin_controller.dart';
import 'package:hello_talk_admin/features/settings/controller/settings_controller.dart';
import 'package:hello_talk_admin/main.dart';

class WelcomeBonus extends StatefulWidget {
  final String selectedApp;
  final String selectedPlatform;
  const WelcomeBonus(
      {super.key, required this.selectedApp, required this.selectedPlatform});

  @override
  State<WelcomeBonus> createState() => _WelcomeBonusState();
}

class _WelcomeBonusState extends State<WelcomeBonus> {
  @override
  Widget build(BuildContext context) {

    

    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10), // 10px spacing
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // TITLE
            Text(
              "Welcome Bonus Settings",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fadeIn().slideY(begin: -0.2, duration: 400.ms),

            const Gap(20),
            Consumer(builder: (context, ref, _) {
              String appData = jsonEncode({
                'appName': widget.selectedApp,
                'platform': widget.selectedPlatform,
                'fieldAndroid': 'welcomeBonus',
                'fieldIOS': 'welcomeBonusIOS',
              });
              return ref.watch(getAppProvider(appData)).when(
                    data: (data) {
                      log("platform ${widget.selectedPlatform}");
                      TextEditingController bonusController =
                          TextEditingController(text: data);
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(
                            width: width * (0.3),
                            child: TextFormField(
                              controller: bonusController,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              // focusNode: f1,
                              cursorColor: Palette.primaryColor,
                              onFieldSubmitted: (value) {
                                // FocusScope.of(context).requestFocus(f2);
                              },
                              style:
                                  const TextStyle(color: Palette.primaryColor),
                              decoration: InputDecoration(
                                labelText: 'Bonus',
                                labelStyle: const TextStyle(
                                    color: Palette.primaryColor),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.circular(width * 0.01),
                                  borderSide: const BorderSide(
                                      color: Palette.primaryColor),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.circular(width * 0.01),
                                  borderSide: const BorderSide(
                                      color: Palette.primaryColor),
                                ),
                                enabledBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.circular(width * 0.01),
                                    borderSide: const BorderSide(
                                        color: Palette.primaryColor)),
                              ),
                            ),
                          ),
                          const Gap(20),
                          SizedBox(
                            width: width * 0.3,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    // bonusController.clear();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize:
                                        Size(width * 0.14, height * 0.08),
                                    backgroundColor: Palette.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            height * 0.02),
                                        side: const BorderSide(
                                            color: Palette.red)),
                                  ),
                                  child: Text(
                                    'Clear',
                                    style: TextStyle(
                                        fontSize: width * 0.0125,
                                        fontWeight: FontWeight.bold,
                                        color: Palette.red),
                                  ),
                                ),
                                ElevatedButton(
                                  // focusNode: f2,
                                  onPressed: () async {
                                    if (bonusController.text.isEmpty ||
                                        bonusController.text == '0') {
                                      showSnackBarOfFailure(context,
                                          'Please Enter The Welcome Bonus');
                                    } else {
                                      bool proceed = await alert(context,
                                          'Do You Want To Update Welcome Bonus?');
                                      if (proceed) {
                                        Map appData = {
                                          "appName": widget.selectedApp,
                                          "bonus": int.tryParse(
                                              bonusController.text),
                                          "platform": widget.selectedPlatform,
                                        };
                                        await ref
                                            .read(settingsControllerProvider
                                                .notifier)
                                            .updateWelcomeBonus(
                                                jsonEncode(appData));
                                        // data.reference.update(set.toJson());
                                        bonusController.clear();
                                        showSnackBarOfSuccess(context,
                                            'Bonus Added Successfully');
                                      }
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize:
                                        Size(width * 0.14, height * 0.08),
                                    backgroundColor: Palette.primaryColor,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            height * 0.02),
                                        side: const BorderSide(
                                            color: Palette.primaryColor)),
                                  ),
                                  child: Text(
                                    'Update',
                                    style: TextStyle(
                                        fontSize: width * 0.0125,
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      );
                    },
                    error: (error, stackTrace) {
                      log("get settings error $error ");
                      return const SizedBox();
                    },
                    loading: () => const SizedBox(),
                  );
            }),
          ]),
        ));
  }
}
/*
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';

import '../../../core/commens/palette.dart';
import '../../../core/commens/utils.dart';
import '../../../main.dart';
import '../../../models/setting_model.dart';
import '../controller/settings_controller.dart';

class WelcomeBonus extends StatefulWidget {
  const WelcomeBonus({super.key});

  @override
  State<WelcomeBonus> createState() => _WelcomeBonusState();
}

class _WelcomeBonusState extends State<WelcomeBonus> {
  TextEditingController bonusController = TextEditingController();
  final dropDownProvider = StateProvider<String?>((ref) {
    return null;
  });
  Map<String, dynamic> pgs = {
    "ZOMOCUSTOM": {"displayName": "ZOMOCUSTOM", "password": "u&Qe!eTMhVr2"},
    "ZAPPYGROUP": {"displayName": "ZAPPYGROUP", "password": "Vh6a8%Q3KA6o"},
    "SOFTCODEIT": {"displayName": "SOFTCODEIT", "password": "O1xkjF8ph*\$X"},
    "NKGROUP": {"displayName": "NKGROUP", "password": "V^Q33rx#0L58"},
    "MSNYMITSOL": {"displayName": "MSNYMITSOL", "password": "B\$EEdhL8IEIH"},
    "NKGROUP2": {"displayName": "NKGROUPX6NY", "password": "3nIMixZ@Df@Z"},
    "cashfree": {"cashfree": "NKGROUP2", "password": "0"},
    "phonePe": {"phonePe": "NKGROUP2", "password": "2"},

    // "ZOMOCUSTOM": "u&Qe!eTMhVr2",
    // "ZAPPYGROUP": "Vh6a8%Q3KA6o",
    // "SOFTCODEIT": "O1xkjF8ph*\$X",
    // "NKGROUP": "V^Q33rx#0L58",
    // "MSNYMITSOL": "B\$EEdhL8IEIH",
    // "cashfree": "0"
  };
  // Map<String, dynamic> pgs = {
  //   "ZOMOCUSTOM": "u&Qe!eTMhVr2",
  //   "ZAPPYGROUP": "Vh6a8%Q3KA6o",
  //   "SOFTCODEIT": "O1xkjF8ph*\$X",
  //   "NKGROUP": "V^Q33rx#0L58",
  //   "MSNYMITSOL": "B\$EEdhL8IEIH",
  //   "cashfree": "0"
  // };
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
  TextEditingController contactController = TextEditingController();
  TextEditingController hostSupportController = TextEditingController();
  FocusNode f3 = FocusNode();
  FocusNode f4 = FocusNode();
  FocusNode f5 = FocusNode();

  String? singleImgProvider;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: height * 0.1,
            width: width * 0.8,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Banners',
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
          Consumer(builder: (context, ref, child) {
            var data = ref.watch(getSettingsProvider);

            return data.when(
              data: (data) {
                return Row(
                  children: [
                    Column(
                      children: [
                        InkWell(
                          hoverColor: Colors.transparent,
                          onTap: () async {
                            var imgs = await fileFromGallery(
                                context: context,
                                ref: ref,
                                storeFolder: 'banners');
                            log("bbbb");
                            if (imgs != null || imgs!.isNotEmpty) {
                              singleImgProvider = imgs;
                            }
                            if (singleImgProvider != null) {
                              setState(() {});
                              log("singleImgProvider $singleImgProvider");
                            }
                          },
                          child: singleImgProvider == null
                              ? Container(
                                  height: height * (0.13),
                                  width: width * (0.1),
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                      border: Border.all(
                                          color: Palette.secondaryColor,
                                          width: 1)),
                                  child: const ClipRRect(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
                                      child: Center(
                                        child: Text(
                                          'Image',
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold),
                                        ),
                                      )),
                                )
                              : Stack(clipBehavior: Clip.none, children: [
                                  Builder(builder: (context) {
                                    log("singleImg $singleImgProvider");
                                    return Container(
                                      height: height * (0.13),
                                      width: width * (0.1),
                                      decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image:
                                                // CachedNetworkImageProvider(
                                                //     singleImgProvider)
                                                Image.network(
                                                        singleImgProvider!)
                                                    .image,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(10)),
                                          border: Border.all(
                                              color: Palette.black, width: 1)),
                                    );
                                  }),
                                  Positioned(
                                    left: width * 0.09,
                                    bottom: height * 0.11,
                                    child: InkWell(
                                      hoverColor: Colors.transparent,
                                      onTap: () {
                                        showDialog(
                                          barrierDismissible: false,
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            contentTextStyle: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                color: Palette.white,
                                                fontSize: width * 0.015),
                                            actionsAlignment:
                                                MainAxisAlignment.center,
                                            backgroundColor:
                                                Palette.secondaryColor,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        width * 0.01)),
                                            actionsPadding: EdgeInsets.only(
                                                bottom: height * 0.05),
                                            title: const Center(
                                              child: Text('Delete this Image? ',
                                                  style: TextStyle(
                                                      color: Palette.white,
                                                      fontWeight:
                                                          FontWeight.bold)),
                                            ),
                                            actions: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    style: ElevatedButton
                                                        .styleFrom(
                                                      minimumSize: Size(
                                                          width * 0.08,
                                                          height * 0.06),
                                                      backgroundColor: Palette
                                                          .secondaryColor,
                                                      shape: RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      height *
                                                                          0.02),
                                                          side:
                                                              const BorderSide(
                                                                  color: Palette
                                                                      .white)),
                                                    ),
                                                    child: Text(
                                                      'Cancel',
                                                      style: TextStyle(
                                                          fontSize:
                                                              width * 0.0125,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Palette.white),
                                                    ),
                                                  ),
                                                  ElevatedButton(
                                                    onPressed: () {
                                                      singleImgProvider = null;
                                                      setState(() {});
                                                      Navigator.pop(context);
                                                    },
                                                    style: ElevatedButton
                                                        .styleFrom(
                                                      minimumSize: Size(
                                                          width * 0.08,
                                                          height * 0.06),
                                                      backgroundColor:
                                                          Palette.white,
                                                      shape: RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      height *
                                                                          0.02),
                                                          side: const BorderSide(
                                                              color: Palette
                                                                  .secondaryColor)),
                                                    ),
                                                    child: Text(
                                                      'Delete',
                                                      style: TextStyle(
                                                          fontSize:
                                                              width * 0.0125,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Palette
                                                              .secondaryColor),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        );
                                      },
                                      child: const Icon(
                                        Icons.remove_circle_outline,
                                        color: Palette.red,
                                      ),
                                    ),
                                  ),
                                ]),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        if (singleImgProvider != null)
                          SizedBox(
                            width: width * 0.15,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    singleImgProvider = null;
                                    setState(() {});
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize:
                                        Size(width * 0.07, height * 0.06),
                                    backgroundColor: Palette.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            height * 0.02),
                                        side: const BorderSide(
                                            color: Palette.red)),
                                  ),
                                  child: Text(
                                    'Clear',
                                    style: TextStyle(
                                        fontSize: width * 0.0125,
                                        fontWeight: FontWeight.bold,
                                        color: Palette.red),
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    ref
                                        .watch(fireStoreProvider)
                                        .collection(FirebaseConstants
                                            .settingsCollections)
                                        .doc(FirebaseConstants
                                            .settingsCollections)
                                        .update({
                                      'banner': FieldValue.arrayUnion(
                                          [singleImgProvider])
                                    }).then(
                                      (value) {
                                        singleImgProvider = null;
                                        setState(() {});
                                      },
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize:
                                        Size(width * 0.07, height * 0.06),
                                    backgroundColor: Palette.primaryColor,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            height * 0.02),
                                        side: const BorderSide(
                                            color: Palette.primaryColor)),
                                  ),
                                  child: Text(
                                    'Update',
                                    style: TextStyle(
                                        fontSize: width * 0.0125,
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                    const SizedBox(width: 20),
                    if (data.banner.isNotEmpty)
                      SizedBox(
                        width: width * 0.6,
                        height: height * (0.15),
                        child: ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          itemCount: data.banner.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.only(
                                  right: width * 0.01, left: width * 0.01),
                              child: Stack(clipBehavior: Clip.none, children: [
                                Builder(builder: (context) {
                                  return Container(
                                    height: height * (0.13),
                                    width: width * (0.1),
                                    decoration: BoxDecoration(
                                        image: DecorationImage(
                                            image: Image.network(
                                                    data.banner[index])
                                                .image,
                                            fit: BoxFit.cover),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(10)),
                                        border: Border.all(
                                            color: Palette.primaryColor,
                                            width: 1)),
                                  );
                                }),
                                Positioned(
                                  left: width * 0.09,
                                  bottom: height * 0.13,
                                  child: InkWell(
                                    hoverColor: Colors.transparent,
                                    onTap: () {
                                      showDialog(
                                        barrierDismissible: false,
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          contentTextStyle: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              color: Palette.white,
                                              fontSize: width * 0.015),
                                          actionsAlignment:
                                              MainAxisAlignment.center,
                                          backgroundColor:
                                              Palette.secondaryColor,
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01)),
                                          actionsPadding: EdgeInsets.only(
                                              bottom: height * 0.05),
                                          title: const Center(
                                            child: Text('Delete this Image? ',
                                                style: TextStyle(
                                                    color: Palette.white,
                                                    fontWeight:
                                                        FontWeight.bold)),
                                          ),
                                          actions: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                ElevatedButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                    minimumSize: Size(
                                                        width * 0.08,
                                                        height * 0.06),
                                                    backgroundColor:
                                                        Palette.secondaryColor,
                                                    shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    height *
                                                                        0.02),
                                                        side: const BorderSide(
                                                            color:
                                                                Palette.white)),
                                                  ),
                                                  child: Text(
                                                    'Cancel',
                                                    style: TextStyle(
                                                        fontSize:
                                                            width * 0.0125,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Palette.white),
                                                  ),
                                                ),
                                                ElevatedButton(
                                                  onPressed: () {
                                                    ref
                                                        .watch(
                                                            fireStoreProvider)
                                                        .collection(
                                                            FirebaseConstants
                                                                .settingsCollections)
                                                        .doc(FirebaseConstants
                                                            .settingsCollections)
                                                        .update({
                                                      'banner': FieldValue
                                                          .arrayRemove([
                                                        data.banner[index]
                                                      ])
                                                    }).then(
                                                      (value) => Navigator.pop(
                                                          context),
                                                    );
                                                  },
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                    minimumSize: Size(
                                                        width * 0.08,
                                                        height * 0.06),
                                                    backgroundColor:
                                                        Palette.white,
                                                    shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    height *
                                                                        0.02),
                                                        side: const BorderSide(
                                                            color: Palette
                                                                .secondaryColor)),
                                                  ),
                                                  child: Text(
                                                    'Delete',
                                                    style: TextStyle(
                                                        fontSize:
                                                            width * 0.0125,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Palette
                                                            .secondaryColor),
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      );
                                    },
                                    child: const Icon(
                                      Icons.remove_circle_outline,
                                      color: Palette.red,
                                    ),
                                  ),
                                ),
                              ]),
                            );
                          },
                        ),
                      )
                  ],
                );
              },
              error: (error, stackTrace) => const SizedBox(),
              loading: () => const SizedBox(),
            );
          }),
          SizedBox(
            height: height * 0.1,
            width: width * 0.8,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Payment Gateway',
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
          Consumer(builder: (context, ref3, child) {
            return Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: width * (0.26),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                      ),
                      child: DropdownButtonFormField(
                        focusNode: f5,
                        decoration: InputDecoration(
                          hintText: 'Payment Gateway',
                          hintStyle:
                              const TextStyle(color: Palette.primaryColor),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(height * 0.015),
                            borderSide:
                                const BorderSide(color: Palette.primaryColor),
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(width * 0.01),
                              borderSide: const BorderSide(
                                  color: Palette.primaryColor)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(height * 0.015),
                            borderSide: const BorderSide(
                              color: Palette.primaryColor,
                            ),
                          ),
                        ),
                        dropdownColor: Palette.white,
                        value: ref3.watch(dropDownProvider),
                        onChanged: (String? newValue) async {
                          var settings = await ref3
                              .read(fireStoreProvider)
                              .collection(FirebaseConstants.settingsCollections)
                              .doc(FirebaseConstants.settingsCollections)
                              .get();
                          if (newValue == "cashfree") {
                            await settings.reference
                                .update({"paymentGateway": 1});
                          } else if (newValue == "phonePe") {
                            await settings.reference
                                .update({"paymentGateway": 2});
                          } else {
                            var mid = pgs[newValue]["displayName"];
                            var pas = pgs[newValue]["password"];

                            log("message $mid");
                            log("message $pas");
                            await settings.reference.update({
                              "paymentGateway": 0,
                              "payGicPassword": pas,
                              "payGicMID": mid,
                            });
                          }
                          ref3.read(dropDownProvider.notifier).update(
                                (state) => newValue,
                              );
                        },
                        items: pgs.keys
                            .toList()
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: TextStyle(
                                  fontSize: width * 0.011,
                                  color: Palette.primaryColor),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  )
                ]);
          }),
          SizedBox(
            height: height * 0.1,
            width: width * 0.8,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Welcome Bonus',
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
          Consumer(builder: (context, ref, _) {
            return ref.watch(getSettingsProvider).when(
                  data: (data) {
                    bonusController = TextEditingController(
                        text: data.welcomeBonus.toString());
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: width * (0.3),
                          child: TextFormField(
                            controller: bonusController,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            focusNode: f1,
                            cursorColor: Palette.primaryColor,
                            onFieldSubmitted: (value) {
                              FocusScope.of(context).requestFocus(f2);
                            },
                            style: const TextStyle(color: Palette.primaryColor),
                            decoration: InputDecoration(
                              labelText: 'Bonus',
                              labelStyle:
                                  const TextStyle(color: Palette.primaryColor),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(width * 0.01),
                                borderSide: const BorderSide(
                                    color: Palette.primaryColor),
                              ),
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(width * 0.01),
                                borderSide: const BorderSide(
                                    color: Palette.primaryColor),
                              ),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.circular(width * 0.01),
                                  borderSide: const BorderSide(
                                      color: Palette.primaryColor)),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: width * 0.3,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  bonusController.clear();
                                },
                                style: ElevatedButton.styleFrom(
                                  minimumSize:
                                      Size(width * 0.14, height * 0.08),
                                  backgroundColor: Palette.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(height * 0.02),
                                      side:
                                          const BorderSide(color: Palette.red)),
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
                                        if (bonusController.text.isEmpty ||
                                            bonusController.text == '0') {
                                          showSnackBarOfFailure(context,
                                              'Please Enter The Welcome Bonus');
                                        } else {
                                          bool proceed = await alert(context,
                                              'Do You Want To Update Welcome Bonus?');
                                          if (proceed) {
                                            SettingsModel set = data.copyWith(
                                                welcomeBonus: int.tryParse(
                                                    bonusController.text
                                                        .trim()));
                                            data.reference.update(set.toJson());
                                            bonusController.clear();
                                            showSnackBarOfSuccess(context,
                                                'Bonus Added Successfully');
                                          }
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        minimumSize:
                                            Size(width * 0.14, height * 0.08),
                                        backgroundColor: Palette.primaryColor,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                height * 0.02),
                                            side: const BorderSide(
                                                color: Palette.primaryColor)),
                                      ),
                                      child: Text(
                                        'Update',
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
                        )
                      ],
                    );
                  },
                  error: (error, stackTrace) {
                    log("get settings error $error ");
                    return const SizedBox();
                  },
                  loading: () => const SizedBox(),
                );
          }),
          SizedBox(
            height: height * 0.05,
          ),
          SizedBox(
            height: height * 0.1,
            width: width * 0.8,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Support Number',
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
          Consumer(builder: (context, ref, _) {
            return ref.watch(getSettingsProvider).when(
                  data: (data) {
                    contactController = TextEditingController(
                        text: data.supportNumber.toString());
                    contactController = TextEditingController(
                        text: data.supportNumber.toString());
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SizedBox(
                                width: width * (0.3),
                                child: TextFormField(
                                  controller: hostSupportController,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  focusNode: f3,
                                  cursorColor: Palette.primaryColor,
                                  onFieldSubmitted: (value) {
                                    FocusScope.of(context).requestFocus(f4);
                                  },
                                  style: const TextStyle(
                                      color: Palette.primaryColor),
                                  decoration: InputDecoration(
                                    labelText: 'Host Support Number',
                                    labelStyle: const TextStyle(
                                        color: Palette.primaryColor),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(width * 0.01),
                                      borderSide: const BorderSide(
                                          color: Palette.primaryColor),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(width * 0.01),
                                      borderSide: const BorderSide(
                                          color: Palette.primaryColor),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(width * 0.01),
                                        borderSide: const BorderSide(
                                            color: Palette.primaryColor)),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width * (0.3),
                                child: TextFormField(
                                  controller: contactController,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  focusNode: f4,
                                  cursorColor: Palette.primaryColor,
                                  onFieldSubmitted: (value) {
                                    FocusScope.of(context).requestFocus(f5);
                                  },
                                  style: const TextStyle(
                                      color: Palette.primaryColor),
                                  decoration: InputDecoration(
                                    labelText: 'Support Number',
                                    labelStyle: const TextStyle(
                                        color: Palette.primaryColor),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(width * 0.01),
                                      borderSide: const BorderSide(
                                          color: Palette.primaryColor),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(width * 0.01),
                                      borderSide: const BorderSide(
                                          color: Palette.primaryColor),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(width * 0.01),
                                        borderSide: const BorderSide(
                                            color: Palette.primaryColor)),
                                  ),
                                ),
                              ),
                            ]),
                        const SizedBox(
                          height: 50,
                        ),
                        SizedBox(
                          width: width * 0.3,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  contactController.clear();
                                },
                                style: ElevatedButton.styleFrom(
                                  minimumSize:
                                      Size(width * 0.14, height * 0.08),
                                  backgroundColor: Palette.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(height * 0.02),
                                      side:
                                          const BorderSide(color: Palette.red)),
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
                                      focusNode: f5,
                                      onPressed: () async {
                                        if (contactController.text.isEmpty ||
                                            contactController.text.length !=
                                                10 ||
                                            hostSupportController
                                                .text.isEmpty ||
                                            hostSupportController.text.length !=
                                                10) {
                                          showSnackBarOfFailure(context,
                                              'Please Enter Valid Contact Number');
                                        } else {
                                          bool proceed = await alert(context,
                                              'Do You Want To Update Contact Number?');
                                          if (proceed) {
                                            SettingsModel set = data.copyWith(
                                                supportNumber:
                                                    contactController.text);
                                            data.reference.update(set.toJson());
                                            contactController.clear();
                                            showSnackBarOfSuccess(context,
                                                'Contact Number Updated Successfully');
                                          }
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        minimumSize:
                                            Size(width * 0.14, height * 0.08),
                                        backgroundColor: Palette.primaryColor,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                height * 0.02),
                                            side: const BorderSide(
                                                color: Palette.primaryColor)),
                                      ),
                                      child: Text(
                                        'Update',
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
                        )
                      ],
                    );
                  },
                  error: (error, stackTrace) {
                    log("get settings error $error ");
                    return const SizedBox();
                  },
                  loading: () => const SizedBox(),
                );
          }),
        ],
      ),
    );
  }
}*/
