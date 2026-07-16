import 'dart:convert';
import 'dart:developer';
import 'dart:html' as html;

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart' as ex;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/globals.dart';
import 'package:hello_talk_admin/features/auth/controller/auth_controller.dart';
import 'package:hello_talk_admin/features/history/screens/pdf.dart';
import 'package:hello_talk_admin/features/settings/controller/settings_controller.dart';
import 'package:hello_talk_admin/features/users/controller/user_controller.dart';
import 'package:hello_talk_admin/models/call_model.dart';
import 'package:hello_talk_admin/models/userModel.dart';
import 'package:intl/intl.dart';

import '../../../core/commens/palette.dart';
import '../../../core/commens/utils.dart';
import '../../../main.dart';
import '../../../models/coin_wallet_model.dart';

final walletStateProvider = StateProvider.autoDispose((ref) {
  return "All";
});
final walletProvider = StateProvider.autoDispose<int?>((ref) {
  return null;
});

class EditUser extends ConsumerStatefulWidget {
  final UserModel userModel;
  const EditUser({super.key, required this.userModel});

  @override
  ConsumerState<EditUser> createState() => _EditUserState();
}

class _EditUserState extends ConsumerState<EditUser> {
  final readProvider = StateProvider<bool>((ref) {
    return true;
  });
  final selectedStateProvider = StateProvider((ref) {
    return "Call";
  });
  String gender = '';

  TextEditingController phoneController = TextEditingController();
  TextEditingController coinController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController nickNameController = TextEditingController();
  TextEditingController newCoinController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController uidController = TextEditingController();
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
  FocusNode f3 = FocusNode();
  FocusNode f4 = FocusNode();
  FocusNode f5 = FocusNode();
  FocusNode f6 = FocusNode();
  controllerClearing() {
    nameController = TextEditingController(text: widget.userModel.name);
    uidController = TextEditingController(text: widget.userModel.uid);
    emailController = TextEditingController(text: widget.userModel.email);
    nickNameController = TextEditingController(text: widget.userModel.nickName);
    genderController = TextEditingController(text: widget.userModel.gender);
    phoneController =
        TextEditingController(text: widget.userModel.phoneNumber.toString());
    coinController =
        TextEditingController(text: widget.userModel.coins.toString());
  }

  @override
  void initState() {
    controllerClearing();
    super.initState();
  }

  void getDeviceInfo() {
    final userAgent = html.window.navigator.userAgent;
    final platform = html.window.navigator.platform;
    final language = html.window.navigator.language;
    final width = html.window.screen?.width;
    final height = html.window.screen?.height;

    print('User Agent: $userAgent');
    print('Platform: $platform');
    print('Language: $language');
    print('Screen Size: ${width}x$height');
  }

  bool silver = true;
  addCoin() {
    return showDialog(
      context: context,
      builder: (context) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: StatefulBuilder(builder: (context, set) {
            return AlertDialog(
              title: const Center(
                  child: Text(
                "Add Coin",
                style: TextStyle(color: Palette.white),
              )),
              backgroundColor: Palette.primaryColor,
              content: SizedBox(
                  height: height * 0.1,
                  width: width * 0.3,
                  child: Column(children: [
                    SizedBox(
                      width: width * 0.26,
                      child: TextFormField(
                        readOnly: false,
                        controller: newCoinController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        cursorColor: Palette.white,
                        style: const TextStyle(color: Palette.white),
                        decoration: InputDecoration(
                          labelText: 'Add More Coins',
                          labelStyle: const TextStyle(color: Palette.white),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(width * 0.01),
                            borderSide: const BorderSide(color: Palette.white),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(width * 0.01),
                            borderSide: const BorderSide(color: Palette.white),
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(width * 0.01),
                              borderSide:
                                  const BorderSide(color: Palette.white)),
                        ),
                      ),
                    ),
                  ])),
              actions: [
                ElevatedButton(
                  focusNode: f6,
                  onPressed: () async {
                    newCoinController.clear();
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(width * 0.15, height * 0.08),
                    backgroundColor: Palette.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(height * 0.02),
                        side: const BorderSide(color: Palette.white)),
                  ),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                        fontSize: width * 0.0125,
                        fontWeight: FontWeight.bold,
                        color: Palette.red),
                  ),
                ),
                Consumer(builder: (context, ref, child) {
                  var data =
                      ref.watch(getUserDataProvider(widget.userModel.uid));
                  return data.when(
                    data: (data) {
                      return ElevatedButton(
                        onPressed: () async {
                          getDeviceInfo();
                          if (newCoinController.text.trim().isEmpty) {
                            return showSnackBarOfFailure(
                                context, 'Please Enter Coin Count');
                          } else {
                            print('9999999999999');
                            bool proceed = await alert(context,
                                'Do you want to add coin for this user?');
                            if (proceed) {
                              int newCoin =
                                  int.tryParse(newCoinController.text.trim()) ??
                                      0;

                              // int oldCoin =
                              //     int.tryParse(widget.userModel.coins.toString()) ??
                              //         0;
                              // int new1 = newCoin + oldCoin;
                              UserModel user;
                              if (widget.userModel.silver) {
                                user = widget.userModel
                                    .copyWith(coins: newCoin, silver: false);
                              } else {
                                int oldCoin = int.tryParse(
                                        widget.userModel.coins.toString()) ??
                                    0;
                                int new1 = newCoin + oldCoin;
                                user = widget.userModel
                                    .copyWith(coins: new1, silver: false);
                              }
                              // user = widget.userModel.copyWith(coins: new1);
                              ref
                                  .watch(userControllerProvider.notifier)
                                  .addCoin(
                                      context: context,
                                      userModel: user,
                                      newCoin: int.tryParse(newCoinController
                                              .text
                                              .trim()
                                              .toString()) ??
                                          0,
                                      adminId: ref.watch(adminProvider)!.id);

                              // ref
                              //     .watch(userControllerProvider
                              //         .notifier)
                              //     .editUser(
                              //         context: context,
                              //         userModel: user);
                              // print(user.toMap());
                              // widget.userModel.reference?.update(user.toMap());
                              // showSnackBarOfSuccess(
                              //     context, 'User Edited Successfully');

                              // controllerClearing();
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(width * 0.15, height * 0.08),
                          backgroundColor: Palette.white,
                          shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(height * 0.02),
                              side: const BorderSide(color: Palette.white)),
                        ),
                        child: Text(
                          'Update',
                          style: TextStyle(
                              fontSize: width * 0.0125,
                              fontWeight: FontWeight.bold,
                              color: Palette.primaryColor),
                        ),
                      );
                    },
                    error: (error, stackTrace) {
                      return const SizedBox();
                    },
                    loading: () => const SizedBox(),
                  );
                })
              ],
            );
          }),
        );
      },
    );
  }

  removeCoin() {
    return showDialog(
      context: context,
      builder: (context) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: AlertDialog(
            title: const Center(
                child: Text(
              "Remove Coin",
              style: TextStyle(color: Palette.white),
            )),
            backgroundColor: Palette.primaryColor,
            content: SizedBox(
                height: height * 0.1,
                width: width * 0.3,
                child: const Column(children: [])),
            actions: [
              ElevatedButton(
                focusNode: f6,
                onPressed: () async {
                  newCoinController.clear();
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(width * 0.15, height * 0.08),
                  backgroundColor: Palette.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(height * 0.02),
                      side: const BorderSide(color: Palette.white)),
                ),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                      fontSize: width * 0.0125,
                      fontWeight: FontWeight.bold,
                      color: Palette.red),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  getDeviceInfo();
                  print('9999999999999');
                  bool proceed = await alert(context,
                      'Do you want to remove all of the coins in this user?');
                  if (proceed) {
                    int oldCoin = widget.userModel.coins;
                    UserModel user = widget.userModel.copyWith(coins: 0);
                    ref.watch(userControllerProvider.notifier).removeCoin(
                        context: context,
                        oldCoin: oldCoin,
                        userModel: user,
                        adminId: ref.watch(adminProvider)!.id);

                    // ref
                    //     .watch(userControllerProvider
                    //         .notifier)
                    //     .editUser(
                    //         context: context,
                    //         userModel: user);
                    // print(user.toMap());
                    // widget.userModel.reference?.update(user.toMap());
                    // showSnackBarOfSuccess(
                    //     context, 'User Edited Successfully');

                    // controllerClearing();
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(width * 0.15, height * 0.08),
                  backgroundColor: Palette.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(height * 0.02),
                      side: const BorderSide(color: Palette.white)),
                ),
                child: Text(
                  'Update',
                  style: TextStyle(
                      fontSize: width * 0.0125,
                      fontWeight: FontWeight.bold,
                      color: Palette.primaryColor),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final delete = widget.userModel.delete;
    final autoValidate = ref.watch(autoValidateProvider);
    final read = ref.watch(readProvider);
    return (height < 500 || width < 1060)
        ? Container(
            height: double.maxFinite,
            width: double.maxFinite,
            color: Palette.primaryColor,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: height * 0.6,
                    width: width * 0.6,
                  ),
                  Text(
                    "Sorry..!! Works better on Full-Screen",
                    style: GoogleFonts.shadowsIntoLight(
                      color: Palette.white,
                      decoration: TextDecoration.none,
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.025,
                    ),
                  ),
                ],
              ),
            ),
          )
        : Scaffold(
            body: Padding(
              padding: EdgeInsets.only(
                  left: width * 0.02, right: width * 0.02, top: height * 0.02),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: height * (0.03),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          left: width * (0.005), right: width * (0.005)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              IconButton(
                                  hoverColor: Palette.white,
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  icon: Icon(
                                    CupertinoIcons.arrow_left_circle,
                                    color: Palette.primaryColor,
                                    size: width * (0.02),
                                  )),
                              SizedBox(
                                width: width * (0.005),
                              ),
                              Center(
                                child: Text(
                                  'User View',
                                  style: GoogleFonts.philosopher(
                                      color: Palette.primaryColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: width * 0.02),
                                ),
                              ),
                            ],
                          ),
                          read == true && delete == false
                              ? ElevatedButton(
                                  onPressed: () async {
                                    bool proceed = await alert(
                                        context, 'Do You Want To Edit?');
                                    if (proceed) {
                                      ref
                                          .watch(readProvider.notifier)
                                          .update((state) => false);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize:
                                        Size(width * 0.13, height * 0.08),
                                    backgroundColor: Palette.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            height * 0.02),
                                        side: const BorderSide(
                                            color: Palette.white)),
                                  ),
                                  child: Text(
                                    'Edit',
                                    style: TextStyle(
                                        fontSize: width * 0.011,
                                        fontWeight: FontWeight.bold,
                                        color: Palette.primaryColor),
                                  ),
                                )
                              : const SizedBox(),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: height * 0.07,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: width * (0.3),
                          child: TextFormField(
                            readOnly: ref.watch(readProvider),
                            controller: nameController,
                            focusNode: f1,
                            cursorColor: Palette.primaryColor,
                            onFieldSubmitted: (value) {
                              FocusScope.of(context).requestFocus(f2);
                            },
                            onChanged: (value) {
                              ref.read(autoValidateProvider.notifier).update(
                                  (state) =>
                                      AutovalidateMode.onUserInteraction);
                            },
                            autovalidateMode: autoValidate,
                            style: const TextStyle(color: Palette.primaryColor),
                            decoration: InputDecoration(
                              labelText: 'User Name',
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
                          width: width * (0.3),
                          child: TextFormField(
                            readOnly: true,
                            controller: emailController,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            focusNode: f2,
                            cursorColor: Palette.primaryColor,
                            onFieldSubmitted: (value) {
                              FocusScope.of(context).requestFocus(f3);
                            },
                            onChanged: (value) {
                              ref.read(autoValidateProvider.notifier).update(
                                  (state) =>
                                      AutovalidateMode.onUserInteraction);
                            },
                            autovalidateMode: autoValidate,
                            style: const TextStyle(color: Palette.primaryColor),
                            decoration: InputDecoration(
                              labelText: 'Email',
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
                          width: width * (0.3),
                          child: TextFormField(
                            maxLength: 10,
                            readOnly: ref.watch(readProvider),
                            controller: phoneController,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            focusNode: f3,
                            cursorColor: Palette.primaryColor,
                            onFieldSubmitted: (value) {
                              FocusScope.of(context).requestFocus(f4);
                            },
                            onChanged: (value) {
                              ref.read(autoValidateProvider.notifier).update(
                                  (state) =>
                                      AutovalidateMode.onUserInteraction);
                            },
                            autovalidateMode: autoValidate,
                            style: const TextStyle(color: Palette.primaryColor),
                            decoration: InputDecoration(
                              labelText: 'Phone',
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
                      ],
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: width * (0.3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ref.watch(readProvider)
                                  ? SizedBox(
                                      width: width * (0.145),
                                      child: TextFormField(
                                        readOnly: true,
                                        controller: genderController,
                                        focusNode: f4,
                                        cursorColor: Palette.primaryColor,
                                        onFieldSubmitted: (value) {
                                          FocusScope.of(context)
                                              .requestFocus(f5);
                                        },
                                        onChanged: (value) {
                                          ref
                                              .read(
                                                  autoValidateProvider.notifier)
                                              .update((state) =>
                                                  AutovalidateMode
                                                      .onUserInteraction);
                                        },
                                        autovalidateMode: autoValidate,
                                        style: const TextStyle(
                                            color: Palette.primaryColor),
                                        decoration: InputDecoration(
                                          labelText: 'Gender',
                                          labelStyle: const TextStyle(
                                              color: Palette.primaryColor),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                width * 0.01),
                                            borderSide: const BorderSide(
                                                color: Palette.primaryColor),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                width * 0.01),
                                            borderSide: const BorderSide(
                                                color: Palette.primaryColor),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.primaryColor)),
                                        ),
                                      ),
                                    )
                                  : SizedBox(
                                      width: width * (0.145),
                                      child: Consumer(
                                          builder: (context, ref, child) {
                                        return ref
                                            .watch(getSettingsProvider)
                                            .when(
                                              data: (data) {
                                                List<String> items =
                                                    List.from(data.gender);
                                                // items["Select Corporate"] = "Select Corporate";
                                                List<String> dropdownValues =
                                                    items;
                                                return SizedBox(
                                                  width: width * (0.3),
                                                  child:
                                                      DropdownButtonHideUnderline(
                                                          child: CustomDropdown(
                                                    initialItem:
                                                        genderController
                                                                .text.isEmpty
                                                            ? "Select Gender"
                                                            : genderController
                                                                .text,
                                                    hintText: 'Select Gender',
                                                    // searchHintText: "Search Language",
                                                    decoration: CustomDropdownDecoration(
                                                        expandedFillColor:
                                                            Palette.white,
                                                        closedFillColor:
                                                            Colors.transparent,
                                                        closedBorder: Border.all(
                                                            color: Palette
                                                                .primaryColor),
                                                        headerStyle: TextStyle(
                                                            color: Palette
                                                                .primaryColor,
                                                            fontSize:
                                                                width * (0.01)),
                                                        hintStyle: TextStyle(
                                                            color: Palette
                                                                .primaryColor,
                                                            fontSize:
                                                                width * (0.01)),
                                                        searchFieldDecoration: const SearchFieldDecoration(
                                                            hintStyle: TextStyle(
                                                                color: Palette
                                                                    .primaryColor),
                                                            textStyle: TextStyle(
                                                                color:
                                                                    Palette.primaryColor))),
                                                    items: dropdownValues,
                                                    onChanged: (value) {
                                                      // ref
                                                      //     .watch(genderProvider.notifier)
                                                      //     .update((state) => value!);

                                                      setState(() {
                                                        genderController.text =
                                                            value!;
                                                      });
                                                    },
                                                  )),
                                                );
                                              },
                                              error: (error, stackTrace) {
                                                log('error in gender $error');
                                                return SizedBox(
                                                  width: width * 0.18,
                                                );
                                              },
                                              loading: () => SizedBox(
                                                width: width * 0.18,
                                              ),
                                            );
                                      }),
                                    ),
                              SizedBox(
                                width: width * (0.145),
                                child: TextFormField(
                                  readOnly: true,
                                  controller: coinController,
                                  // focusNode: f4,
                                  cursorColor: Palette.primaryColor,
                                  onFieldSubmitted: (value) {
                                    FocusScope.of(context).requestFocus(f5);
                                  },
                                  onChanged: (value) {
                                    ref
                                        .read(autoValidateProvider.notifier)
                                        .update((state) =>
                                            AutovalidateMode.onUserInteraction);
                                  },
                                  autovalidateMode: autoValidate,
                                  style: const TextStyle(
                                      color: Palette.primaryColor),
                                  decoration: InputDecoration(
                                    labelText: 'Coins',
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
                            ],
                          ),
                        ),
                        SizedBox(
                          width: width * (0.3),
                          child: TextFormField(
                            readOnly: ref.watch(readProvider),
                            controller: nickNameController,
                            focusNode: f5,
                            cursorColor: Palette.primaryColor,
                            onFieldSubmitted: (value) {
                              FocusScope.of(context).requestFocus(f6);
                            },
                            onChanged: (value) {
                              ref.read(autoValidateProvider.notifier).update(
                                  (state) =>
                                      AutovalidateMode.onUserInteraction);
                            },
                            autovalidateMode: autoValidate,
                            style: const TextStyle(color: Palette.primaryColor),
                            decoration: InputDecoration(
                              labelText: 'Nick Name',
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
                          width: width * (0.3),
                          child: TextFormField(
                            readOnly: ref.watch(readProvider),
                            controller: uidController,
                            // focusNode: f5,
                            cursorColor: Palette.primaryColor,
                            onFieldSubmitted: (value) {
                              FocusScope.of(context).requestFocus(f6);
                            },
                            onChanged: (value) {
                              ref.read(autoValidateProvider.notifier).update(
                                  (state) =>
                                      AutovalidateMode.onUserInteraction);
                            },
                            autovalidateMode: autoValidate,
                            style: const TextStyle(color: Palette.primaryColor),
                            decoration: InputDecoration(
                              labelText: 'User ID',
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
                      ],
                    ),
                    SizedBox(
                      height: height * 0.1,
                    ),
                    if (ref.watch(readProvider) == false)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ElevatedButton(
                            focusNode: f6,
                            onPressed: () async {
                              nameController = TextEditingController(
                                  text: widget.userModel.name);
                              nickNameController = TextEditingController(
                                  text: widget.userModel.nickName);
                              genderController = TextEditingController(
                                  text: widget.userModel.gender);
                              phoneController = TextEditingController(
                                  text:
                                      widget.userModel.phoneNumber.toString());
                              coinController = TextEditingController(
                                  text: widget.userModel.coins.toString());
                              genderController = TextEditingController(
                                  text: widget.userModel.gender);

                              setState(() {});
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(width * 0.15, height * 0.08),
                              backgroundColor: Palette.primaryColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(height * 0.02),
                                  side: const BorderSide(
                                      color: Palette.primaryColor)),
                            ),
                            child: Text(
                              'Cancel',
                              style: TextStyle(
                                  fontSize: width * 0.0125,
                                  fontWeight: FontWeight.bold,
                                  color: Palette.white),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () async {
                              print("bbbbbbbbbbbbbbb");

                              print(nickNameController.text.trim());
                              if (nameController.text !=
                                      widget.userModel.name ||
                                  nickNameController.text !=
                                      widget.userModel.nickName ||
                                  genderController.text !=
                                      widget.userModel.gender ||
                                  coinController.text !=
                                      widget.userModel.coins.toString() ||
                                  phoneController.text !=
                                      widget.userModel.phoneNumber.toString()) {
                                if (nameController.text.trim().isEmpty) {
                                  showSnackBarOfFailure(
                                      context, 'Enter Number Name');
                                } else if (coinController.text.trim().isEmpty ||
                                    coinController.text == '0') {
                                  return showSnackBarOfFailure(
                                      context, 'Please Enter Number of Coins');
                                } else if (phoneController.text
                                        .trim()
                                        .isEmpty ||
                                    phoneController.text.length != 10) {
                                  return showSnackBarOfFailure(
                                      context, 'Please Enter Phone Number');
                                } else {
                                  print('9999999999999');
                                  bool proceed = await alert(context,
                                      'Do You Want To Edit This User?');
                                  if (proceed) {
                                    UserModel user = widget.userModel.copyWith(
                                        nickName:
                                            nickNameController.text.trim(),
                                        gender: genderController.text.trim(),
                                        name: nameController.text.trim(),
                                        coins:
                                            int.tryParse(coinController.text),
                                        phoneNumber: phoneController.text);

                                    ref
                                        .watch(userControllerProvider.notifier)
                                        .editUser(
                                            context: context, userModel: user);
                                    // print(user.toMap());
                                    // showSnackBarOfSuccess(
                                    //     context, 'User Edited Successfully');

                                    // controllerClearing();
                                  }
                                }
                              } else {
                                showSnackBarOfFailure(
                                    context, 'Please Edit The Details');
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(width * 0.15, height * 0.08),
                              backgroundColor: Palette.primaryColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(height * 0.02),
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
                    SizedBox(
                      height: height * 0.01,
                    ),
                    SizedBox(
                      width: width,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              ElevatedButton(
                                  onPressed: () {
                                    ref
                                        .watch(selectedStateProvider.notifier)
                                        .update(
                                          (state) => "Call",
                                        );
                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          ref.watch(selectedStateProvider) ==
                                                  "Call"
                                              ? Palette.primaryColor
                                              : Palette.white),
                                  child: Text(
                                    "Call History",
                                    style: TextStyle(
                                        color:
                                            ref.watch(selectedStateProvider) ==
                                                    "Call"
                                                ? Palette.white
                                                : Palette.primaryColor),
                                  )),
                              SizedBox(
                                width: width * 0.01,
                              ),
                              ElevatedButton(
                                  onPressed: () {
                                    ref
                                        .watch(selectedStateProvider.notifier)
                                        .update(
                                          (state) => "Wallet",
                                        );
                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          ref.watch(selectedStateProvider) ==
                                                  "Wallet"
                                              ? Palette.primaryColor
                                              : Palette.white),
                                  child: Text(
                                    "Wallet History",
                                    style: TextStyle(
                                        color:
                                            ref.watch(selectedStateProvider) ==
                                                    "Wallet"
                                                ? Palette.white
                                                : Palette.primaryColor),
                                  )),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ElevatedButton(
                                  onPressed: () {
                                    addCoin();
                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Palette.white),
                                  child: const Text(
                                    "Add Coin",
                                    style:
                                        TextStyle(color: Palette.primaryColor),
                                  )),
                              ElevatedButton(
                                  onPressed: () {
                                    removeCoin();
                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Palette.white),
                                  child: const Text(
                                    "Remove Coin",
                                    style:
                                        TextStyle(color: Palette.primaryColor),
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: height * 0.05,
                    ),
                    ref.watch(selectedStateProvider) == 'Call'
                        ? Consumer(builder: (context, ref, child) {
                            var data = ref.watch(getUserCallHistoryProvider(
                                widget.userModel.uid));
                            return data.when(
                              data: (data) {
                                if (data.isEmpty) {
                                  return const Center(child: Text("No Data"));
                                }
                                print("yyyyyyyyyyyyyyyyy");
                                print(data.length);

                                return SizedBox(
                                  width: width * 0.9,
                                  child: PaginatedDataTable(
                                      showEmptyRows: false,
                                      rowsPerPage:
                                          data.length <= 10 ? data.length : 10,
                                      headingRowColor: WidgetStateProperty.all(
                                          Palette.primaryColor),
                                      arrowHeadColor: Palette.primaryColor,
                                      columns: const [
                                        DataColumn(
                                          label: Text(
                                            "Sl No",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                        DataColumn(
                                          label: Text(
                                            "Host id",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                        DataColumn(
                                          label: Text(
                                            "Host Name",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                        DataColumn(
                                          label: Text(
                                            "Date",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                        DataColumn(
                                          label: Text(
                                            "Duration",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                        DataColumn(
                                          label: Text(
                                            "Accepted time",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                        DataColumn(
                                          label: Text(
                                            "End time",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        )
                                      ],
                                      source: CallHistory(
                                          context: context,
                                          ref: ref,
                                          user: data,
                                          active: false)),
                                );
                              },
                              error: (error, stackTrace) {
                                print("eeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
                                print(error.toString());
                                print(stackTrace);
                                return const Text("");
                              },
                              loading: () => const SizedBox(),
                            );
                          })
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  ElevatedButton(
                                      onPressed: () {
                                        ref
                                            .watch(walletStateProvider.notifier)
                                            .update(
                                              (state) => 'All',
                                            );
                                        ref
                                            .watch(walletProvider.notifier)
                                            .update(
                                              (state) => null,
                                            );
                                      },
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              ref.watch(walletStateProvider) ==
                                                      "All"
                                                  ? Palette.primaryColor
                                                  : Palette.white),
                                      child: Text(
                                        "All",
                                        style: TextStyle(
                                            color: ref.watch(
                                                        walletStateProvider) ==
                                                    "All"
                                                ? Palette.white
                                                : Palette.primaryColor),
                                      )),
                                  SizedBox(
                                    width: width * 0.01,
                                  ),
                                  ElevatedButton(
                                      onPressed: () {
                                        ref
                                            .watch(walletStateProvider.notifier)
                                            .update(
                                              (state) => "Purchased",
                                            );
                                        ref
                                            .watch(walletProvider.notifier)
                                            .update(
                                              (state) => 0,
                                            );
                                      },
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              ref.watch(walletStateProvider) ==
                                                      "Purchased"
                                                  ? Palette.primaryColor
                                                  : Palette.white),
                                      child: Text(
                                        "Purchased",
                                        style: TextStyle(
                                            color: ref.watch(
                                                        walletStateProvider) ==
                                                    "Purchased"
                                                ? Palette.white
                                                : Palette.primaryColor),
                                      )),
                                  SizedBox(
                                    width: width * 0.01,
                                  ),
                                  ElevatedButton(
                                      onPressed: () {
                                        ref
                                            .watch(walletStateProvider.notifier)
                                            .update(
                                              (state) => "Deducted",
                                            );
                                        ref
                                            .watch(walletProvider.notifier)
                                            .update(
                                              (state) => 1,
                                            );
                                      },
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              ref.watch(walletStateProvider) ==
                                                      "Deducted"
                                                  ? Palette.primaryColor
                                                  : Palette.white),
                                      child: Text(
                                        "Deducted",
                                        style: TextStyle(
                                            color: ref.watch(
                                                        walletStateProvider) ==
                                                    "Deducted"
                                                ? Palette.white
                                                : Palette.primaryColor),
                                      )),
                                  SizedBox(
                                    width: width * 0.01,
                                  ),
                                  ElevatedButton(
                                      onPressed: () {
                                        ref
                                            .watch(walletStateProvider.notifier)
                                            .update(
                                              (state) => "Bonus",
                                            );
                                        ref
                                            .watch(walletProvider.notifier)
                                            .update(
                                              (state) => 2,
                                            );
                                      },
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              ref.watch(walletStateProvider) ==
                                                      "Bonus"
                                                  ? Palette.primaryColor
                                                  : Palette.white),
                                      child: Text(
                                        "Bonus",
                                        style: TextStyle(
                                            color: ref.watch(
                                                        walletStateProvider) ==
                                                    "Bonus"
                                                ? Palette.white
                                                : Palette.primaryColor),
                                      )),
                                ],
                              ),
                            ],
                          ),
                    SizedBox(
                      height: height * 0.05,
                    ),
                    ref.watch(selectedStateProvider) == "Wallet"
                        ? Consumer(builder: (context, ref, child) {
                            double purchasedAmount = 0;
                            double usedAmount = 0;
                            Map mapData = {
                              "uid": widget.userModel.uid,
                              "status": ref.watch(walletProvider)
                            };
                            var data = ref.watch(
                                getUserWalletProvider(jsonEncode(mapData)));
                            return data.when(
                              data: (data) {
                                if (data.docs.isEmpty) {
                                  return const Center(child: Text("No Data"));
                                }
                                print("yyyyyyyyyyyyyyyyy");
                                print(data.docs.length);
                                print("yyyyyyyyyyyyyyyyy" + ref.watch(walletProvider).toString());

                                for (var a in data.docs) {
                                  var c = a.data() as Map<String, dynamic>;
                                  if (ref.watch(walletProvider) == 0) {
                                    purchasedAmount += c['coin'];
                                  } else if (ref.watch(walletProvider) == 1) {
                                    usedAmount += c['coin'];
                                  }
                                }
                                log("purchased $purchasedAmount");
                                log("used $usedAmount");

                                return SizedBox(
                                  width: width * 0.9,
                                  child: PaginatedDataTable(
                                      showEmptyRows: false,
                                      rowsPerPage: data.docs.length <= 10
                                          ? data.docs.length
                                          : 10,
                                      headingRowColor: WidgetStateProperty.all(
                                          Palette.primaryColor),
                                      arrowHeadColor: Palette.primaryColor,
                                      columns: [
                                        const DataColumn(
                                          label: Text(
                                            "Sl No",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                        const DataColumn(
                                          label: Text(
                                            "Coins",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                        const DataColumn(
                                          label: Text(
                                            "Date",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                        const DataColumn(
                                          label: Text(
                                            "Narration",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                        if (ref.read(walletProvider) == 0)
                                          const DataColumn(
                                            label: Text(
                                              "Invoice",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Palette.white),
                                            ),
                                          ),
                                      ],
                                      source: Wallet(
                                          userData: widget.userModel,
                                          context: context,
                                          ref: ref,
                                          user: data,
                                          active:
                                              ref.watch(walletProvider) == 0)),
                                );
                              },
                              error: (error, stackTrace) {
                                print("eeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
                                print(error.toString());
                                print(stackTrace);
                                return const Text("");
                              },
                              loading: () => const SizedBox(),
                            );
                          })
                        : const Text("")
                  ],
                ),
              ),
            ),
          );
  }
}

class Wallet extends DataTableSource {
  QuerySnapshot user;
  final BuildContext context;
  final WidgetRef ref;
  final bool active;

  UserModel userData;
  Wallet(
      {required this.context,
      required this.ref,
      required this.user,
      required this.userData,
      required this.active});
  @override
  DataRow? getRow(int index) {
    CoinWallet wallet =
        CoinWallet.fromJson(user.docs[index].data() as Map<String, dynamic>);

    return DataRow(cells: [
      DataCell(Text("${index + 1}")),
      DataCell(
        Text(wallet.coin.toString()),
      ),

      DataCell(
        Text(DateFormat('dd/MM/yy').format(wallet.createdDate)),
      ),
      DataCell(
        Text(wallet.narration.toString()),
      ),
      if (active)
        DataCell(
          IconButton(
            onPressed: () {
              printDoc(orderData: wallet, userData: userData);
            },
            icon: const Icon(Icons.picture_as_pdf),
          ),
        ),

      // DataCell(Text(wallet.hostId),),
    ]);
  }

  @override
  // TODO: implement isRowCountApproximate
  bool get isRowCountApproximate => false;

  @override
  // TODO: implement rowCount
  int get rowCount => user.docs.length;

  @override
  // TODO: implement selectedRowCount
  int get selectedRowCount => 0;
}

class CallHistory extends DataTableSource {
  List<CallModel> user;
  final BuildContext context;
  final WidgetRef ref;
  final bool active;
  CallHistory(
      {required this.context,
      required this.ref,
      required this.user,
      required this.active});
  @override
  DataRow? getRow(int index) {
    DateTime? startTime =
        user[index].acceptedTime; // Convert Timestamp to DateTime
    DateTime? endTime = user[index].endTime; // Convert Timestamp to DateTime

    Duration? difference = endTime?.difference(startTime!);

    String formattedDuration = "";

    if (endTime != null && user[index].accepted == true && startTime != null) {
      Duration? difference = endTime.difference(startTime);
      print("ddddddddddddddddddddd$difference");

      int hours = difference.inHours;
      int minutes = difference.inMinutes % 60; // Get remaining minutes
      int seconds = difference.inSeconds % 60; // Get remaining seconds

      // Format hours, minutes, and seconds to have two digits using padLeft
      String formattedHours = hours.toString().padLeft(2, '0');
      String formattedMinutes = minutes.toString().padLeft(2, '0');
      String formattedSeconds = seconds.toString().padLeft(2, '0');

      // Combine into formatted string
      formattedDuration = '$formattedHours:$formattedMinutes:$formattedSeconds';
    }

    return DataRow(cells: [
      DataCell(Text("${index + 1}")),
      DataCell(
        Text(user[index].hostId),
      ),
      DataCell(Consumer(builder: (context, ref, child) {
        var data = ref.watch(getHostDataProvider(user[index].hostId));
        return data.when(
          data: (data) {
            return Text(data.name);
          },
          error: (error, stackTrace) {
            print("ooo");
            print(error.toString());
            return const Text("");
          },
          loading: () => const SizedBox(),
        );
      })),
      DataCell(
        Text(DateFormat('dd/MM/yy hh:mm:a').format(user[index].createdDate)),
      ),
      DataCell(Text(
        formattedDuration.isNotEmpty ? formattedDuration : "Not Attended",
        style: const TextStyle(
            fontSize: 16), // Optional: you can adjust the style as needed
      )),
      DataCell(
        Text(user[index].accepted == false
            ? "--:--:--"
            : DateFormat('hh:mm:a').format(user[index].acceptedTime!)),
      ),
      DataCell(
        Text(DateFormat('hh:mm:a').format(user[index].endTime!)),
      ),
    ]);
  }

  @override
  // TODO: implement isRowCountApproximate
  bool get isRowCountApproximate => false;

  @override
  // TODO: implement rowCount
  int get rowCount => user.length;

  @override
  // TODO: implement selectedRowCount
  int get selectedRowCount => 0;
}
