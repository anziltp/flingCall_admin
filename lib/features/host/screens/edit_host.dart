import 'dart:convert';
import 'dart:developer';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/features/auth/controller/auth_controller.dart';
import 'package:hello_talk_admin/features/host/controller/host_controller.dart';
import 'package:hello_talk_admin/features/settings/controller/settings_controller.dart';
import 'package:hello_talk_admin/features/users/controller/user_controller.dart';
import 'package:hello_talk_admin/models/call_model.dart';
import 'package:hello_talk_admin/models/coin_wallet_model.dart';
import 'package:intl/intl.dart';

import '../../../core/commens/palette.dart';
import '../../../core/commens/utils.dart';
import '../../../main.dart';
import '../../../models/host_model.dart';
import '../../plan/screens/add_plan.dart';

class EditHost extends ConsumerStatefulWidget {
  final HostModel hostModel;
  const EditHost({super.key, required this.hostModel});

  @override
  ConsumerState<EditHost> createState() => _EditHostState();
}

class _EditHostState extends ConsumerState<EditHost> {
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
  FocusNode f3 = FocusNode();
  FocusNode f4 = FocusNode();
  FocusNode f5 = FocusNode();
  FocusNode f6 = FocusNode();
  FocusNode f7 = FocusNode();
  FocusNode f8 = FocusNode();
  FocusNode f9 = FocusNode();
  FocusNode f10 = FocusNode();
  FocusNode f11 = FocusNode();

  final accountValidation = RegExp(r"^[0-9]{9,16}$");
  final ifscValidation = RegExp(r"[A-Z]{4}0[0-9]{6}$");

  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController hostIdController = TextEditingController();

  TextEditingController accountNumberController = TextEditingController();
  TextEditingController ifscController = TextEditingController();
  TextEditingController branchController = TextEditingController();
  TextEditingController accountHolderNameController = TextEditingController();
  TextEditingController accountTypeController = TextEditingController();

  TextEditingController agentCodeController = TextEditingController();
  TextEditingController perMinuteCoinController = TextEditingController();
  TextEditingController videoCoinController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController hostWalletController = TextEditingController();
  TextEditingController voiceCallAmount = TextEditingController();
  TextEditingController videoCallAmount = TextEditingController();
  TextEditingController totalVideoCallAmount = TextEditingController();
  TextEditingController totalVoiceCallAmount = TextEditingController();
  TextEditingController amountOFOneVoiceCoin = TextEditingController();
  TextEditingController amountOfOneVideoCoin = TextEditingController();
  TextEditingController hostVideoWalletController = TextEditingController();
  // TextEditingController withdrawCoinController = TextEditingController();

  final readProvider = StateProvider<bool>(
    (ref) => true,
  );

  bool _isAvailable = false;
  bool _isVideoCall = false;
  List<String> type = ["SAVINGS", "CURRENT"];
  final _controller = ValueNotifier<bool>(false);
  final _videoController = ValueNotifier<bool>(false);
  controllerClearing() {
    nameController = TextEditingController(text: widget.hostModel.name);
    emailController = TextEditingController(text: widget.hostModel.email);
    hostIdController = TextEditingController(text: widget.hostModel.id);
    phoneController = TextEditingController(text: widget.hostModel.phoneNumber);
    perMinuteCoinController =
        TextEditingController(text: widget.hostModel.coinPerSecond.toString());
    videoCoinController = TextEditingController(
        text: widget.hostModel.videoCoinPerSecond.toString());
    accountNumberController =
        TextEditingController(text: widget.hostModel.accountNumber);
    ifscController = TextEditingController(text: widget.hostModel.ifscCode);
    branchController = TextEditingController(text: widget.hostModel.branch);
    accountHolderNameController =
        TextEditingController(text: widget.hostModel.accountHolderName);
    accountTypeController =
        TextEditingController(text: widget.hostModel.accountType);

    genderProvider = widget.hostModel.gender;
    ref.read(languageProvider.notifier).update(
          (state) => widget.hostModel.language,
        );
    ref.read(accountTypeProvider.notifier).update(
          (state) => widget.hostModel.accountType,
        );
    if (mounted) {
      setState(() {});
    }
  }

  final languageProvider = StateProvider<List<String>>(
    (ref) => [],
  );
  final accountTypeProvider = StateProvider<String>(
    (ref) => 'SAVINGS',
  );
  String genderProvider = '';

  @override
  initState() {
    nameController = TextEditingController(text: widget.hostModel.name);
    emailController = TextEditingController(text: widget.hostModel.email);
    hostIdController = TextEditingController(text: widget.hostModel.id);
    phoneController = TextEditingController(text: widget.hostModel.phoneNumber);
    genderController = TextEditingController(text: widget.hostModel.gender);

    // hostWalletController =
    //     TextEditingController(text: widget.hostModel.wallet.toString());
    accountNumberController =
        TextEditingController(text: widget.hostModel.accountNumber);
    ifscController = TextEditingController(text: widget.hostModel.ifscCode);
    branchController = TextEditingController(text: widget.hostModel.branch);
    agentCodeController =
        TextEditingController(text: widget.hostModel.agentCode);
    accountHolderNameController =
        TextEditingController(text: widget.hostModel.accountHolderName);
    accountTypeController =
        TextEditingController(text: widget.hostModel.accountType);
    perMinuteCoinController =
        TextEditingController(text: widget.hostModel.coinPerSecond.toString());
    videoCoinController = TextEditingController(
        text: widget.hostModel.videoCoinPerSecond.toString());
    _isAvailable = widget.hostModel.available;
    _isVideoCall = widget.hostModel.videoCall;

    genderProvider = widget.hostModel.gender;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(languageProvider.notifier).update(
            (state) => widget.hostModel.language,
          );
      if (widget.hostModel.accountType != "") {
        ref.read(accountTypeProvider.notifier).update(
              (state) => widget.hostModel.accountType,
            );
      }
    });

    if (mounted) {
      setState(() {});
    }

    super.initState();
  }

  final selectedStateProvider = StateProvider((ref) {
    return "Call";
  });
  final walletStateProvider = StateProvider.autoDispose((ref) {
    return "All";
  });
  final walletProvider = StateProvider.autoDispose<int?>((ref) {
    return null;
  });

  // withdrawCoin() {
  //   return showDialog(
  //     context: context,
  //     builder: (context) {
  //       return Scaffold(
  //         backgroundColor: Colors.transparent,
  //         body: AlertDialog(
  //           title: const Center(
  //               child: Text(
  //             "withdraw Coin",
  //             style: TextStyle(color: Palette.white),
  //           )),
  //           backgroundColor: Palette.primaryColor,
  //           content: SizedBox(
  //               height: height * 0.1,
  //               width: width * 0.3,
  //               child: Column(children: [
  //                 SizedBox(
  //                   width: width * 0.26,
  //                   // child: TextFormField(
  //                   //   readOnly: false,
  //                   //   controller: withdrawCoinController,
  //                   //   keyboardType: TextInputType.number,
  //                   //   inputFormatters: [FilteringTextInputFormatter.digitsOnly],
  //                   //   cursorColor: Palette.white,
  //                   //   style: const TextStyle(color: Palette.white),
  //                   //   decoration: InputDecoration(
  //                   //     labelText: 'withdraw Coins',
  //                   //     labelStyle: const TextStyle(color: Palette.white),
  //                   //     focusedBorder: OutlineInputBorder(
  //                   //       borderRadius: BorderRadius.circular(width * 0.01),
  //                   //       borderSide: const BorderSide(color: Palette.white),
  //                   //     ),
  //                   //     border: OutlineInputBorder(
  //                   //       borderRadius: BorderRadius.circular(width * 0.01),
  //                   //       borderSide: const BorderSide(color: Palette.white),
  //                   //     ),
  //                   //     enabledBorder: OutlineInputBorder(
  //                   //         borderRadius: BorderRadius.circular(width * 0.01),
  //                   //         borderSide: const BorderSide(color: Palette.white)),
  //                   //   ),
  //                   // ),
  //                 ),
  //               ])),
  //           actions: [
  //             ElevatedButton(
  //               onPressed: () async {
  //                 // withdrawCoinController.clear();
  //                 Navigator.pop(context);
  //               },
  //               style: ElevatedButton.styleFrom(
  //                 minimumSize: Size(width * 0.15, height * 0.08),
  //                 backgroundColor: Palette.white,
  //                 shape: RoundedRectangleBorder(
  //                     borderRadius: BorderRadius.circular(height * 0.02),
  //                     side: const BorderSide(color: Palette.white)),
  //               ),
  //               child: Text(
  //                 'Cancel',
  //                 style: TextStyle(
  //                     fontSize: width * 0.0125,
  //                     fontWeight: FontWeight.bold,
  //                     color: Palette.red),
  //               ),
  //             ),
  //             ElevatedButton(
  //               onPressed: () async {
  //                 double withdrawCoin =
  //                     double.tryParse(withdrawCoinController.text.trim()) ?? 0;

  //                 double oldCoin =
  //                     double.tryParse(widget.hostModel.wallet.toString()) ?? 0;
  //                 if (withdrawCoinController.text.trim().isEmpty) {
  //                   return showSnackBarOfFailure(
  //                       context, 'Please Enter Coin Count');
  //                 } else if (oldCoin < withdrawCoin) {
  //                   return showSnackBarOfFailure(
  //                       context, 'Please Enter Valid Coin Count');
  //                 } else {
  //                   print('9999999999999');
  //                   bool proceed = await alert(context,
  //                       'Do you want to withdraw coins for this Host?');
  //                   if (proceed) {
  //                     double new1 = oldCoin - withdrawCoin;

  //                     HostModel user = widget.hostModel.copyWith(wallet: new1);
  //                     hostWalletController.text = new1.toString();
  //                     ref.watch(userControllerProvider.notifier).withdrawCoin(
  //                         context: context,
  //                         hostData: user,
  //                         withdrawCoin: int.tryParse(withdrawCoinController.text
  //                                 .trim()
  //                                 .toString()) ??
  //                             0,
  //                         adminId: ref.watch(adminProvider)!.id);
  //                   }
  //                 }
  //               },
  //               style: ElevatedButton.styleFrom(
  //                 minimumSize: Size(width * 0.15, height * 0.08),
  //                 backgroundColor: Palette.white,
  //                 shape: RoundedRectangleBorder(
  //                     borderRadius: BorderRadius.circular(height * 0.02),
  //                     side: const BorderSide(color: Palette.white)),
  //               ),
  //               child: Text(
  //                 'withdraw',
  //                 style: TextStyle(
  //                     fontSize: width * 0.0125,
  //                     fontWeight: FontWeight.bold,
  //                     color: Palette.primaryColor),
  //               ),
  //             )
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final delete = widget.hostModel.delete;
    final autoValidate = ref.watch(autoValidateProvider);
    final read = ref.watch(readProvider);

    return Scaffold(
      body: (height < 500 || width < 1060)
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
          : SingleChildScrollView(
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
                                'Host View',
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
                                      borderRadius:
                                          BorderRadius.circular(height * 0.02),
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
                    height: height * 0.05,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        width: width * (0.25),
                        child: TextFormField(
                          readOnly: read,
                          controller: nameController,
                          keyboardType: TextInputType.name,
                          focusNode: f1,
                          cursorColor: Palette.primaryColor,
                          onFieldSubmitted: (value) {
                            FocusScope.of(context).requestFocus(f2);
                          },
                          onChanged: (value) {
                            ref.read(autoValidateProvider.notifier).update(
                                (state) => AutovalidateMode.onUserInteraction);
                          },
                          autovalidateMode: autoValidate,
                          style: const TextStyle(color: Palette.primaryColor),
                          decoration: InputDecoration(
                            labelText: 'Name',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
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
                                borderRadius:
                                    BorderRadius.circular(width * 0.01),
                                borderSide: const BorderSide(
                                    color: Palette.primaryColor)),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: width * (0.25),
                        child: TextFormField(
                          readOnly: read,
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          focusNode: f2,
                          cursorColor: Palette.primaryColor,
                          onFieldSubmitted: (value) {
                            FocusScope.of(context).requestFocus(f3);
                          },
                          onChanged: (value) {
                            ref.read(autoValidateProvider.notifier).update(
                                (state) => AutovalidateMode.onUserInteraction);
                          },
                          autovalidateMode: autoValidate,
                          style: const TextStyle(color: Palette.primaryColor),
                          decoration: InputDecoration(
                            labelText: 'Email',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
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
                                borderRadius:
                                    BorderRadius.circular(width * 0.01),
                                borderSide: const BorderSide(
                                    color: Palette.primaryColor)),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: width * (0.25),
                        child: TextFormField(
                          readOnly: read,
                          maxLength: 10,
                          controller: phoneController,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          keyboardType: TextInputType.phone,
                          focusNode: f3,
                          cursorColor: Palette.primaryColor,
                          onFieldSubmitted: (value) {
                            FocusScope.of(context).requestFocus(f4);
                          },
                          onChanged: (value) {
                            ref.read(autoValidateProvider.notifier).update(
                                (state) => AutovalidateMode.onUserInteraction);
                          },
                          autovalidateMode: autoValidate,
                          style: const TextStyle(color: Palette.primaryColor),
                          decoration: InputDecoration(
                            labelText: 'Phone',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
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
                    height: height * 0.05,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        width: width * (0.25),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: width * (0.12),
                              child: TextFormField(
                                readOnly: read,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                controller: perMinuteCoinController,
                                keyboardType: TextInputType.emailAddress,
                                focusNode: f4,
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
                                  labelText: 'Coin per second',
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
                              width: width * (0.12),
                              child: TextFormField(
                                readOnly: read,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                controller: videoCoinController,
                                keyboardType: TextInputType.emailAddress,
                                focusNode: f5,
                                cursorColor: Palette.primaryColor,
                                onFieldSubmitted: (value) {
                                  FocusScope.of(context).requestFocus(f6);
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
                                  labelText: 'Video Call Coin per second',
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
                        width: width * (0.25),
                        child: TextFormField(
                          focusNode: f6,
                          readOnly: read,
                          controller: accountNumberController,
                          keyboardType: TextInputType.phone,
                          cursorColor: Palette.primaryColor,
                          onFieldSubmitted: (value) {
                            FocusScope.of(context).requestFocus(f7);
                          },
                          onChanged: (value) {
                            ref.read(autoValidateProvider.notifier).update(
                                (state) => AutovalidateMode.onUserInteraction);
                          },
                          autovalidateMode: autoValidate,
                          style: const TextStyle(color: Palette.primaryColor),
                          decoration: InputDecoration(
                            labelText: 'Account Number',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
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
                                borderRadius:
                                    BorderRadius.circular(width * 0.01),
                                borderSide: const BorderSide(
                                    color: Palette.primaryColor)),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: width * (0.25),
                        child: TextFormField(
                          focusNode: f7,
                          readOnly: read,
                          controller: ifscController,
                          keyboardType: TextInputType.phone,
                          cursorColor: Palette.primaryColor,
                          onFieldSubmitted: (value) {
                            FocusScope.of(context).requestFocus(f8);
                          },
                          onChanged: (value) {
                            ref.read(autoValidateProvider.notifier).update(
                                (state) => AutovalidateMode.onUserInteraction);
                          },
                          autovalidateMode: autoValidate,
                          style: const TextStyle(color: Palette.primaryColor),
                          decoration: InputDecoration(
                            labelText: 'IFSC Code',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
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
                    height: height * 0.05,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        width: width * (0.25),
                        child: TextFormField(
                          readOnly: read,
                          focusNode: f8,
                          controller: branchController,
                          keyboardType: TextInputType.emailAddress,
                          cursorColor: Palette.primaryColor,
                          onFieldSubmitted: (value) {
                            FocusScope.of(context).requestFocus(f9);
                          },
                          onChanged: (value) {
                            ref.read(autoValidateProvider.notifier).update(
                                (state) => AutovalidateMode.onUserInteraction);
                          },
                          autovalidateMode: autoValidate,
                          style: const TextStyle(color: Palette.primaryColor),
                          decoration: InputDecoration(
                            labelText: 'Bank Branch',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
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
                                borderRadius:
                                    BorderRadius.circular(width * 0.01),
                                borderSide: const BorderSide(
                                    color: Palette.primaryColor)),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: width * (0.25),
                        child: TextFormField(
                          // focusNode: f6,
                          readOnly: read,
                          controller: accountHolderNameController,
                          keyboardType: TextInputType.name,
                          cursorColor: Palette.primaryColor,
                          onFieldSubmitted: (value) {
                            FocusScope.of(context).requestFocus(f7);
                          },
                          onChanged: (value) {
                            ref.read(autoValidateProvider.notifier).update(
                                (state) => AutovalidateMode.onUserInteraction);
                          },
                          autovalidateMode: autoValidate,
                          style: const TextStyle(color: Palette.primaryColor),
                          decoration: InputDecoration(
                            labelText: 'Account Holder Name',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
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
                                borderRadius:
                                    BorderRadius.circular(width * 0.01),
                                borderSide: const BorderSide(
                                    color: Palette.primaryColor)),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: width * (0.25),
                        child: read
                            ? TextFormField(
                                // focusNode: f7,
                                readOnly: read,
                                controller: accountTypeController,
                                keyboardType: TextInputType.phone,
                                cursorColor: Palette.primaryColor,
                                onFieldSubmitted: (value) {
                                  FocusScope.of(context).requestFocus(f8);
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
                                  labelText: 'Account Type',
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
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("Account Type"),
                                  SizedBox(
                                    child: Theme(
                                      data: Theme.of(context).copyWith(
                                        splashColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                      ),
                                      child: DropdownButtonFormField(
                                        decoration: InputDecoration(
                                          hintText: 'Bank account Type',
                                          hintStyle: const TextStyle(
                                            color: Palette.primaryColor,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              height * 0.015,
                                            ),
                                            borderSide: const BorderSide(
                                              color: Palette.primaryColor,
                                            ),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                width * 0.01),
                                            borderSide: const BorderSide(
                                              color: Palette.primaryColor,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              height * 0.015,
                                            ),
                                            borderSide: const BorderSide(
                                              color: Palette.primaryColor,
                                            ),
                                          ),
                                        ),
                                        dropdownColor: Palette.white,
                                        value: ref.watch(accountTypeProvider),
                                        onChanged: (String? newValue) async {
                                          ref
                                              .read(
                                                  accountTypeProvider.notifier)
                                              .update((state) => newValue!);
                                        },
                                        items: type
                                            .map<DropdownMenuItem<String>>(
                                                (String value) {
                                          return DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(
                                              value,
                                              style: const TextStyle(
                                                color: Palette.primaryColor,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height * 0.04,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        width: width * (0.25),
                        // child: Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     Consumer(builder: (context, ref, child) {
                        //       var data = ref.watch(
                        //           getHostByIdProvider(widget.hostModel.id));
                        //       return data.when(
                        //         data: (data) {
                        //           voiceCallAmount.text =
                        //               data.voiceCallAmountPerMinute.toString();

                        //           return SizedBox(
                        //             width: width * (0.12),
                        //             child: TextFormField(
                        //               readOnly: read,
                        //               controller: voiceCallAmount,
                        //               keyboardType: TextInputType.emailAddress,
                        //               cursorColor: Palette.primaryColor,
                        //               style: const TextStyle(
                        //                   color: Palette.primaryColor),
                        //               decoration: InputDecoration(
                        //                 labelText:
                        //                     'Voice Call Amount per minute',
                        //                 labelStyle: const TextStyle(
                        //                     color: Palette.primaryColor),
                        //                 focusedBorder: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 border: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 enabledBorder: OutlineInputBorder(
                        //                     borderRadius: BorderRadius.circular(
                        //                         width * 0.01),
                        //                     borderSide: const BorderSide(
                        //                         color: Palette.primaryColor)),
                        //               ),
                        //             ),
                        //           );
                        //         },
                        //         loading: () =>
                        //             const CircularProgressIndicator(),
                        //         error: (error, stackTrace) {
                        //           return const Text("Error in fetching data");
                        //         },
                        //       );
                        //     }),
                        //     Consumer(builder: (context, ref, child) {
                        //       var data = ref.watch(
                        //           getHostByIdProvider(widget.hostModel.id));
                        //       return data.when(
                        //         data: (data) {
                        //           videoCallAmount.text =
                        //               data.videoCallAmountPerMinute.toString();

                        //           return SizedBox(
                        //             width: width * (0.12),
                        //             child: TextFormField(
                        //               readOnly: read,
                        //               controller: videoCallAmount,
                        //               keyboardType: TextInputType.emailAddress,
                        //               cursorColor: Palette.primaryColor,
                        //               style: const TextStyle(
                        //                   color: Palette.primaryColor),
                        //               decoration: InputDecoration(
                        //                 labelText:
                        //                     'Video Call Amount per minute',
                        //                 labelStyle: const TextStyle(
                        //                     color: Palette.primaryColor),
                        //                 focusedBorder: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 border: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 enabledBorder: OutlineInputBorder(
                        //                     borderRadius: BorderRadius.circular(
                        //                         width * 0.01),
                        //                     borderSide: const BorderSide(
                        //                         color: Palette.primaryColor)),
                        //               ),
                        //             ),
                        //           );
                        //         },
                        //         loading: () =>
                        //             const CircularProgressIndicator(),
                        //         error: (error, stackTrace) {
                        //           return const Text("Error in fetching data");
                        //         },
                        //       );
                        //     }),
                        //   ],
                        // ),
                      ),
                      SizedBox(
                        width: width * (0.25),
                        // child: Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     Consumer(builder: (context, ref, child) {
                        //       var data = ref.watch(
                        //           getHostByIdProvider(widget.hostModel.id));
                        //       return data.when(
                        //         data: (data) {
                        //           var minuteCoin = data.coinPerSecond * 60;
                        //           var amountPerCoin =
                        //               data.voiceCallAmountPerMinute /
                        //                   minuteCoin;

                        //           amountOFOneVoiceCoin.text =
                        //               amountPerCoin.toStringAsFixed(4);

                        //           return SizedBox(
                        //             width: width * (0.12),
                        //             child: TextFormField(
                        //               readOnly: true,
                        //               controller: amountOFOneVoiceCoin,
                        //               keyboardType: TextInputType.emailAddress,
                        //               cursorColor: Palette.primaryColor,
                        //               style: const TextStyle(
                        //                   color: Palette.primaryColor),
                        //               decoration: InputDecoration(
                        //                 labelText: 'Voice Call Amount per Coin',
                        //                 labelStyle: const TextStyle(
                        //                     color: Palette.primaryColor),
                        //                 focusedBorder: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 border: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 enabledBorder: OutlineInputBorder(
                        //                     borderRadius: BorderRadius.circular(
                        //                         width * 0.01),
                        //                     borderSide: const BorderSide(
                        //                         color: Palette.primaryColor)),
                        //               ),
                        //             ),
                        //           );
                        //         },
                        //         loading: () =>
                        //             const CircularProgressIndicator(),
                        //         error: (error, stackTrace) {
                        //           return const Text("Error in fetching data");
                        //         },
                        //       );
                        //     }),
                        //     Consumer(builder: (context, ref, child) {
                        //       var data = ref.watch(
                        //           getHostByIdProvider(widget.hostModel.id));
                        //       return data.when(
                        //         data: (data) {
                        //           var minuteCoin = data.videoCoinPerSecond * 60;
                        //           var amountPerCoin =
                        //               data.videoCallAmountPerMinute /
                        //                   minuteCoin;

                        //           amountOfOneVideoCoin.text =
                        //               amountPerCoin.toStringAsFixed(4);
                        //           return SizedBox(
                        //             width: width * (0.12),
                        //             child: TextFormField(
                        //               readOnly: true,
                        //               controller: amountOfOneVideoCoin,
                        //               keyboardType: TextInputType.emailAddress,
                        //               cursorColor: Palette.primaryColor,
                        //               style: const TextStyle(
                        //                   color: Palette.primaryColor),
                        //               decoration: InputDecoration(
                        //                 labelText: 'Video Call Amount per Coin',
                        //                 labelStyle: const TextStyle(
                        //                     color: Palette.primaryColor),
                        //                 focusedBorder: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 border: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 enabledBorder: OutlineInputBorder(
                        //                     borderRadius: BorderRadius.circular(
                        //                         width * 0.01),
                        //                     borderSide: const BorderSide(
                        //                         color: Palette.primaryColor)),
                        //               ),
                        //             ),
                        //           );
                        //         },
                        //         loading: () =>
                        //             const CircularProgressIndicator(),
                        //         error: (error, stackTrace) {
                        //           return const Text("Error in fetching data");
                        //         },
                        //       );
                        //     }),
                        //   ],
                        // ),
                      ),
                      SizedBox(
                        width: width * (0.25),
                        // child: Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     Consumer(builder: (context, ref, child) {
                        //       var data = ref.watch(
                        //           getHostByIdProvider(widget.hostModel.id));
                        //       return data.when(
                        //         data: (data) {
                        //           var minuteCoin = data.coinPerSecond * 60;
                        //           var amountPerCoin =
                        //               data.voiceCallAmountPerMinute /
                        //                   minuteCoin;

                        //           totalVoiceCallAmount.text =
                        //               (data.wallet * amountPerCoin)
                        //                   .toStringAsFixed(4);

                        //           return SizedBox(
                        //             width: width * (0.12),
                        //             child: TextFormField(
                        //               readOnly: true,
                        //               controller: totalVoiceCallAmount,
                        //               keyboardType: TextInputType.emailAddress,
                        //               cursorColor: Palette.primaryColor,
                        //               style: const TextStyle(
                        //                   color: Palette.primaryColor),
                        //               decoration: InputDecoration(
                        //                 labelText: 'Total Voice Call Amount',
                        //                 labelStyle: const TextStyle(
                        //                     color: Palette.primaryColor),
                        //                 focusedBorder: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 border: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 enabledBorder: OutlineInputBorder(
                        //                     borderRadius: BorderRadius.circular(
                        //                         width * 0.01),
                        //                     borderSide: const BorderSide(
                        //                         color: Palette.primaryColor)),
                        //               ),
                        //             ),
                        //           );
                        //         },
                        //         loading: () =>
                        //             const CircularProgressIndicator(),
                        //         error: (error, stackTrace) {
                        //           return const Text("Error in fetching data");
                        //         },
                        //       );
                        //     }),
                        //     Consumer(builder: (context, ref, child) {
                        //       var data = ref.watch(
                        //           getHostByIdProvider(widget.hostModel.id));
                        //       return data.when(
                        //         data: (data) {
                        //           var minuteCoin = data.videoCoinPerSecond * 60;
                        //           var amountPerCoin =
                        //               data.videoCallAmountPerMinute /
                        //                   minuteCoin;

                        //           totalVideoCallAmount.text =
                        //               (data.videoWallet * amountPerCoin)
                        //                   .toStringAsFixed(4);

                        //           return SizedBox(
                        //             width: width * (0.12),
                        //             child: TextFormField(
                        //               readOnly: true,
                        //               controller: totalVideoCallAmount,
                        //               keyboardType: TextInputType.emailAddress,
                        //               cursorColor: Palette.primaryColor,
                        //               style: const TextStyle(
                        //                   color: Palette.primaryColor),
                        //               decoration: InputDecoration(
                        //                 labelText: 'Total Video Call Amount',
                        //                 labelStyle: const TextStyle(
                        //                     color: Palette.primaryColor),
                        //                 focusedBorder: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 border: OutlineInputBorder(
                        //                   borderRadius: BorderRadius.circular(
                        //                       width * 0.01),
                        //                   borderSide: const BorderSide(
                        //                       color: Palette.primaryColor),
                        //                 ),
                        //                 enabledBorder: OutlineInputBorder(
                        //                     borderRadius: BorderRadius.circular(
                        //                         width * 0.01),
                        //                     borderSide: const BorderSide(
                        //                         color: Palette.primaryColor)),
                        //               ),
                        //             ),
                        //           );
                        //         },
                        //         loading: () =>
                        //             const CircularProgressIndicator(),
                        //         error: (error, stackTrace) {
                        //           return const Text("Error in fetching data");
                        //         },
                        //       );
                        //     }),
                        //   ],
                        // ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height * 0.04,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: width * (0.25),
                        child: TextFormField(
                          readOnly: true,
                          controller: hostIdController,
                          cursorColor: Palette.primaryColor,
                          autovalidateMode: autoValidate,
                          style: const TextStyle(color: Palette.primaryColor),
                          decoration: InputDecoration(
                            labelText: 'Host Id',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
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
                                borderRadius:
                                    BorderRadius.circular(width * 0.01),
                                borderSide: const BorderSide(
                                    color: Palette.primaryColor)),
                          ),
                        ),
                      ),
                      if (read == true)
                        SizedBox(
                          width: width * (0.25),
                          child: TextFormField(
                            readOnly: true,
                            controller: genderController,
                            cursorColor: Palette.primaryColor,
                            style: const TextStyle(color: Palette.primaryColor),
                            decoration: InputDecoration(
                              labelText: 'Gender',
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
                      if (read == true)
                        SizedBox(
                            width: width * (0.25),
                            child: Column(
                              children: List.generate(
                                ref.watch(languageProvider).length,
                                (index) {
                                  TextEditingController languageController =
                                      TextEditingController(
                                          text: ref
                                              .watch(languageProvider)[index]);

                                  return Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: TextFormField(
                                      readOnly: true,
                                      controller: languageController,
                                      keyboardType: TextInputType.emailAddress,
                                      cursorColor: Palette.primaryColor,
                                      style: const TextStyle(
                                          color: Palette.primaryColor),
                                      decoration: InputDecoration(
                                        labelText: index == 0
                                            ? 'Selected Languages'
                                            : null,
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
                                            borderRadius: BorderRadius.circular(
                                                width * 0.01),
                                            borderSide: const BorderSide(
                                                color: Palette.primaryColor)),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            )),
                      if (read == false)
                        SizedBox(
                          width: width * (0.25),
                          child: Consumer(builder: (context, ref, child) {
                            return ref.watch(getSettingsProvider).when(
                                  data: (data) {
                                    List<String> items = List.from(data.gender);
                                    // items["Select Corporate"] = "Select Corporate";
                                    List<String> dropdownValues = items;
                                    return SizedBox(
                                      width: width * (0.3),
                                      child: DropdownButtonHideUnderline(
                                          child: CustomDropdown(
                                        initialItem: genderProvider == ""
                                            ? "Select Gender"
                                            : genderProvider,
                                        hintText: 'Select Gender',
                                        // searchHintText: "Search Language",
                                        decoration: CustomDropdownDecoration(
                                            expandedFillColor: Palette.white,
                                            closedFillColor: Colors.transparent,
                                            closedBorder: Border.all(
                                                color: Palette.primaryColor),
                                            headerStyle: TextStyle(
                                                color: Palette.primaryColor,
                                                fontSize: width * (0.01)),
                                            hintStyle: TextStyle(
                                                color: Palette.primaryColor,
                                                fontSize: width * (0.01)),
                                            searchFieldDecoration:
                                                const SearchFieldDecoration(
                                                    hintStyle: TextStyle(
                                                        color: Palette
                                                            .primaryColor),
                                                    textStyle: TextStyle(
                                                        color: Palette
                                                            .primaryColor))),
                                        items: dropdownValues,
                                        onChanged: (value) {
                                          // ref
                                          //     .watch(genderProvider.notifier)
                                          //     .update((state) => value!);

                                          setState(() {
                                            genderProvider = value!;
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
                      if (read == false)
                        Consumer(builder: (context, ref, child) {
                          return ref.watch(getSettingsProvider).when(
                                data: (data) {
                                  List<String> items = List.from(data.language);
                                  // items["Select Corporate"] = "Select Corporate";
                                  List<String> dropdownValues = items;
                                  return SizedBox(
                                    width: width * (0.25),
                                    child: DropdownButtonHideUnderline(
                                        child: CustomDropdown.multiSelectSearch(
                                      initialItems:
                                          ref.watch(languageProvider).isEmpty
                                              ? ["MALAYALAM"]
                                              : ref.watch(languageProvider),
                                      hintText: 'Select Language',
                                      searchHintText: "Search Language",
                                      decoration: CustomDropdownDecoration(
                                          expandedFillColor: Palette.white,
                                          closedFillColor: Colors.transparent,
                                          closedBorder: Border.all(
                                              color: Palette.primaryColor),
                                          headerStyle: TextStyle(
                                              color: Palette.primaryColor,
                                              fontSize: width * (0.01)),
                                          hintStyle: TextStyle(
                                              color: Palette.primaryColor,
                                              fontSize: width * (0.01)),
                                          searchFieldDecoration:
                                              const SearchFieldDecoration(
                                                  hintStyle: TextStyle(
                                                      color:
                                                          Palette.primaryColor),
                                                  textStyle: TextStyle(
                                                      color: Palette
                                                          .primaryColor))),
                                      items: dropdownValues,
                                      onListChanged: (value) {
                                        ref
                                            .watch(languageProvider.notifier)
                                            .update((state) => value);
                                      },
                                    )),
                                  );
                                },
                                error: (error, stackTrace) {
                                  log('error in language $error');
                                  return SizedBox(
                                    width: width * 0.18,
                                  );
                                },
                                loading: () => SizedBox(
                                  width: width * 0.18,
                                ),
                              );
                        }),
                    ],
                  ),
                  SizedBox(
                    height: height * 0.04,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: width * (0.25),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AdvancedSwitch(
                                  initialValue: _isAvailable,
                                  thumb: Icon(
                                    Icons.circle,
                                    color: _isAvailable
                                        ? const Color(0xff4A148C)
                                        : Colors.white,
                                    size: width * 0.02,
                                  ),
                                  controller: _controller,
                                  activeColor: const Color(0xffF2F2F2),
                                  inactiveColor: Colors.grey.shade400,
                                  activeChild: const Text(
                                    'Online',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                  inactiveChild: const Text('Offline'),
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(width * 0.1)),
                                  width: width * 0.06,
                                  height: height * 0.05,
                                  enabled: true,
                                  disabledOpacity: 0.5,
                                  onChanged: (value) async {
                                    bool proceed = await alert(context,
                                        "Do you want to change Host Availability status");

                                    if (proceed) {
                                      _isAvailable = value;
                                      HostModel host = widget.hostModel
                                          .copyWith(available: value);
                                      widget.hostModel.reference
                                          .update(host.toJson());
                                      showSnackBarOfSuccess(context,
                                          'Availability status Changed Successfully');
                                      if (context.mounted) {
                                        setState(() {});

                                        // Navigator.pop(context);
                                      }
                                    } else {
                                      _controller.value = !_controller.value;
                                      Navigator.pop(context);
                                    }

                                    // log("1111111");
                                    // if (value) {
                                    //   print(
                                    //       "startttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttt");
                                    //   startService();
                                    // } else {
                                    //   stopService();
                                    // }
                                    // // Update Firestore with the new availability status
                                    // // await ref.read(userProvider)!.reference.update({
                                    // //   'available': value,
                                    // //   'inCall': !value,
                                    // // });

                                    // // Create a copy of the updated hostModel with the new availability status
                                    // HostModel? updatedHostModel = hostModel?.copyWith(
                                    //     available: value, inCall: !value);

                                    // if (updatedHostModel != null) {
                                    //   // Update the userProvider state with the new value
                                    //   ref
                                    //       .read(userProvider.notifier)
                                    //       .update(updatedHostModel);
                                    //   updatedHostModel.reference
                                    //       .update(updatedHostModel.toJson());
                                    // }

                                    // if (mounted) {
                                    //   setState(() {});
                                    // }
                                  },
                                ),
                                const Text("Change Availability status"),
                              ],
                            ),
                            SizedBox(
                              width: width * (0.12),
                              child: TextFormField(
                                readOnly: read,
                                controller: agentCodeController,
                                keyboardType: TextInputType.text,
                                cursorColor: Palette.primaryColor,
                                style: const TextStyle(
                                    color: Palette.primaryColor),
                                decoration: InputDecoration(
                                  labelText: 'Agent Code',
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
                        width: width * (0.25),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Consumer(builder: (context, ref, child) {
                              var data = ref.watch(
                                  getHostByIdProvider(widget.hostModel.id));
                              return data.when(
                                data: (data) {
                                  hostWalletController.text =
                                      data.wallet.toString();

                                  return SizedBox(
                                    width: width * (0.12),
                                    child: TextFormField(
                                      readOnly: true,
                                      controller: hostWalletController,
                                      keyboardType: TextInputType.emailAddress,
                                      cursorColor: Palette.primaryColor,
                                      style: const TextStyle(
                                          color: Palette.primaryColor),
                                      decoration: InputDecoration(
                                        labelText: 'Voice Coins In Wallet',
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
                                            borderRadius: BorderRadius.circular(
                                                width * 0.01),
                                            borderSide: const BorderSide(
                                                color: Palette.primaryColor)),
                                      ),
                                    ),
                                  );
                                },
                                loading: () =>
                                    const CircularProgressIndicator(),
                                error: (error, stackTrace) {
                                  return const Text("Error in fetching data");
                                },
                              );
                            }),
                            Consumer(builder: (context, ref, child) {
                              var data = ref.watch(
                                  getHostByIdProvider(widget.hostModel.id));
                              return data.when(
                                data: (data) {
                                  hostVideoWalletController.text =
                                      data.videoWallet.toString();

                                  return SizedBox(
                                    width: width * (0.12),
                                    child: TextFormField(
                                      readOnly: true,
                                      controller: hostVideoWalletController,
                                      keyboardType: TextInputType.emailAddress,
                                      cursorColor: Palette.primaryColor,
                                      style: const TextStyle(
                                          color: Palette.primaryColor),
                                      decoration: InputDecoration(
                                        labelText: 'Video Coins In Wallet',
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
                                            borderRadius: BorderRadius.circular(
                                                width * 0.01),
                                            borderSide: const BorderSide(
                                                color: Palette.primaryColor)),
                                      ),
                                    ),
                                  );
                                },
                                loading: () =>
                                    const CircularProgressIndicator(),
                                error: (error, stackTrace) {
                                  return const Text("Error in fetching data");
                                },
                              );
                            }),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width * (0.25),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AdvancedSwitch(
                              initialValue: _isVideoCall,
                              thumb: Icon(
                                Icons.circle,
                                color: _isVideoCall
                                    ? const Color(0xff4A148C)
                                    : Colors.white,
                                size: width * 0.02,
                              ),
                              controller: _videoController,
                              activeColor: const Color(0xffF2F2F2),
                              inactiveColor: Colors.grey.shade400,
                              activeChild: const Text(
                                'Available',
                                style: TextStyle(color: Colors.black),
                              ),
                              inactiveChild: const Text('Not Available'),
                              borderRadius: BorderRadius.all(
                                  Radius.circular(width * 0.1)),
                              width: width * 0.06,
                              height: height * 0.05,
                              enabled: true,
                              disabledOpacity: 0.5,
                              onChanged: (value) async {
                                bool proceed = await alert(context,
                                    "Do you want to change Host Video Call Availability status");

                                if (proceed) {
                                  _isVideoCall = value;
                                  HostModel host = widget.hostModel
                                      .copyWith(videoCall: value);
                                  widget.hostModel.reference
                                      .update(host.toJson());
                                  showSnackBarOfSuccess(context,
                                      'Video Call Availability Changed Successfully');
                                  if (context.mounted) {
                                    setState(() {});

                                    // Navigator.pop(context);
                                  }
                                } else {
                                  _videoController.value =
                                      !_videoController.value;
                                  Navigator.pop(context);
                                }
                              },
                            ),
                            const Text("Change Video Call Availability"),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height * 0.02,
                  ),
                  if (read == false)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () async {
                            controllerClearing();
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
                          focusNode: f9,
                          onPressed: () async {
                            log("aaa");
                            if (nameController.text.trim().isEmpty) {
                              showSnackBarOfFailure(
                                  context, 'Please Enter Host Name');
                            } else if (emailController.text.trim().isEmpty) {
                              return showSnackBarOfFailure(
                                  context, 'Please Enter Email');
                            } else if (!RegExp(
                                    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                .hasMatch(emailController.text.trim())) {
                              return showSnackBarOfFailure(
                                  context, 'Required a Valid Email');
                              // } else if (phoneController.text.trim().length !=
                              //     10) {
                              //   return showSnackBarOfFailure(
                              //       context, 'Required Valid Phone Number');
                            } else if (perMinuteCoinController.text
                                .trim()
                                .isEmpty) {
                              return showSnackBarOfFailure(
                                  context, 'Please Enter Coins Per Second');
                            } else if (videoCoinController.text
                                .trim()
                                .isEmpty) {
                              return showSnackBarOfFailure(context,
                                  'Please Enter Video Call Coins Per Second');
                            } else if (ref.watch(languageProvider).isEmpty) {
                              return showSnackBarOfFailure(
                                  context, 'Language Required');
                            } else if (accountNumberController.text
                                    .trim()
                                    .isNotEmpty &&
                                !accountValidation.hasMatch(
                                    accountNumberController.text.trim())) {
                              return showSnackBarOfFailure(context,
                                  "Account Number must be between 9 and 16 digits.");
                              // } else if (ifscController.text.trim().isNotEmpty &&
                              //     (!ifscValidation
                              //         .hasMatch(ifscController.text.trim()))) {
                              //   return showSnackBarOfFailure(context,
                              //       "Please Enter a Valid Bank IFSC Code, e.g., AAAA0123456");
                            } else if (accountNumberController.text
                                    .trim()
                                    .isNotEmpty &&
                                branchController.text.trim().isEmpty) {
                              return showSnackBarOfFailure(
                                  context, 'Please Enter Branch');
                            } else if (accountNumberController.text
                                    .trim()
                                    .isNotEmpty &&
                                accountHolderNameController.text
                                    .trim()
                                    .isEmpty) {
                              return showSnackBarOfFailure(
                                  context, 'Please Enter Account Holder Name');
                              // } else if (!accountValidation.hasMatch(
                              //     accountNumberController.text.trim())) {
                              //   return showSnackBarOfFailure(context,
                              //       "Account Number must be between 9 and 16 digits.");
                              // } else if (ifscController.text.trim().isEmpty) {
                              //   return showSnackBarOfFailure(
                              //       context, 'Please Enter IFSC Code');
                              // } else if (!ifscValidation
                              //     .hasMatch(ifscController.text.trim())) {
                              //   return showSnackBarOfFailure(context,
                              //       "Please Enter a Valid Bank IFSC Code, e.g., AAAA0123456");
                              // } else if (branchController.text.trim().isEmpty) {
                              //   return showSnackBarOfFailure(
                              //       context, 'Please Enter Branch');
                            } else if (genderProvider.isEmpty) {
                              return showSnackBarOfFailure(
                                  context, 'Please Select Gender');
                              // } else if (videoCallAmount.text.trim().isEmpty) {
                              //   return showSnackBarOfFailure(context,
                              //       'Please Enter Video Call Amount Per Minute');
                              // } else if (voiceCallAmount.text.trim().isEmpty) {
                              //   return showSnackBarOfFailure(context,
                              //       'Please Enter Voice Call Amount Per Minute');
                            } else {
                              print('9999999999999');
                              bool proceed = await alert(
                                context,
                                'Do You Want To Edit This Host?\nEnsure all the details are given',
                                // focusNode: FocusNode(
                                //   canRequestFocus: true,
                                // )
                              );
                              if (proceed) {
                                List<String> search =
                                    nameController.text.trim().isEmpty
                                        ? widget.hostModel.search
                                        : setSearchParam(
                                            "${nameController.text.trim()} ");
                                HostModel host = widget.hostModel.copyWith(
                                    agentCode: agentCodeController.text.trim(),
                                    accountNumber:
                                        accountNumberController.text.trim(),
                                    ifscCode: ifscController.text.trim(),
                                    branch: branchController.text.trim(),
                                    language: ref.watch(languageProvider),
                                    gender: genderProvider,
                                    name: nameController.text.trim(),
                                    email: emailController.text.trim(),
                                    phoneNumber: phoneController.text.trim(),
                                    coinPerSecond: double.tryParse(
                                        perMinuteCoinController.text.trim()),
                                    videoCoinPerSecond: double.tryParse(
                                        videoCoinController.text.trim()),
                                    // voiceCallAmountPerMinute: double.tryParse(
                                    //     voiceCallAmount.text.trim()),
                                    // videoCallAmountPerMinute: double.tryParse(
                                    //     videoCallAmount.text.trim()),
                                    search: search);
                                widget.hostModel.reference
                                    .update(host.toJson());
                                showSnackBarOfSuccess(
                                    context, 'Host Edited Successfully');
                                // Navigator.pop(context);

                                // controllerClearing();
                              }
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
                  Padding(
                    padding: EdgeInsets.only(
                        left: width * (0.01), right: width * (0.005)),
                    child: SizedBox(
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
                          ElevatedButton(
                              onPressed: () async {
                                double oldCoin = double.tryParse(
                                        widget.hostModel.wallet.toString()) ??
                                    0;
                                double oldVideoCoin = double.tryParse(widget
                                        .hostModel.videoWallet
                                        .toString()) ??
                                    0;
                                if (oldCoin == 0 && oldVideoCoin == 0) {
                                  return showSnackBarOfFailure(context,
                                      'There are no coins for withdrawing.');
                                  // context, 'Please Enter Coin Count');
                                  // } else if (oldCoin < withdrawCoin) {
                                  //   return showSnackBarOfFailure(
                                  //       context, 'Please Enter Valid Coin Count');
                                } else {
                                  print('9999999999999');
                                  bool proceed = await alert(context,
                                      'Do you want to withdraw $oldCoin Voice call coins and $oldVideoCoin Video call coins from this Host?');
                                  if (proceed) {
                                    double withdrawCoin = double.tryParse(
                                            hostWalletController.text.trim()) ??
                                        0;
                                    double new1 = withdrawCoin - oldCoin;
                                    double videoWithdrawCoin = double.tryParse(
                                            hostVideoWalletController.text
                                                .trim()) ??
                                        0;
                                    double new2 =
                                        videoWithdrawCoin - oldVideoCoin;

                                    HostModel user = widget.hostModel.copyWith(
                                        wallet: new1,
                                        videoWallet: new2,
                                        amount: 0);
                                    hostWalletController.text = new1.toString();
                                    hostVideoWalletController.text =
                                        new2.toString();
                                    if (oldCoin > 0) {
                                      ref
                                          .watch(
                                              userControllerProvider.notifier)
                                          .withdrawCoin(
                                              narration:
                                                  'Voice Call Coins Withdrawn',
                                              context: context,
                                              hostData: user,
                                              withdrawCoin: int.tryParse(
                                                      oldCoin.toString()) ??
                                                  0,
                                              adminId:
                                                  ref.watch(adminProvider)!.id);
                                    }
                                    if (oldVideoCoin > 0) {
                                      ref
                                          .watch(
                                              userControllerProvider.notifier)
                                          .withdrawCoin(
                                              narration:
                                                  'Video Call Coins Withdrawn',
                                              context: context,
                                              hostData: user,
                                              withdrawCoin: int.tryParse(
                                                      oldVideoCoin
                                                          .toString()) ??
                                                  0,
                                              adminId:
                                                  ref.watch(adminProvider)!.id);
                                    }
                                    Navigator.pop(context);
                                  }
                                }

                                // withdrawCoin();
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Palette.white),
                              child: const Text(
                                "withdraw Coin",
                                style: TextStyle(color: Palette.primaryColor),
                              )),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: height * 0.05,
                  ),
                  ref.watch(selectedStateProvider) == 'Call'
                      ? Consumer(builder: (context, ref, child) {
                          var data = ref.watch(
                              getHostCallHistoryProvider(widget.hostModel.id));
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
                                          "User id",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Palette.white),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "User Name",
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
                                          "Coin used",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Palette.white),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Available Coin",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Palette.white),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Call Type",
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
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "End reason",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Palette.white),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Call Id",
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
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: width * 0.01,
                                ),
                                ElevatedButton(
                                    onPressed: () {
                                      ref
                                          .watch(walletStateProvider.notifier)
                                          .update(
                                            (state) => 'All',
                                          );
                                      ref.watch(walletProvider.notifier).update(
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
                                          color:
                                              ref.watch(walletStateProvider) ==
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
                                            (state) => "From Call",
                                          );
                                      ref.watch(walletProvider.notifier).update(
                                            (state) => 0,
                                          );
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            ref.watch(walletStateProvider) ==
                                                    "From Call"
                                                ? Palette.primaryColor
                                                : Palette.white),
                                    child: Text(
                                      "From Call",
                                      style: TextStyle(
                                          color:
                                              ref.watch(walletStateProvider) ==
                                                      "From Call"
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
                                            (state) => "withdrawn",
                                          );
                                      ref.watch(walletProvider.notifier).update(
                                            (state) => 1,
                                          );
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            ref.watch(walletStateProvider) ==
                                                    "withdrawn"
                                                ? Palette.primaryColor
                                                : Palette.white),
                                    child: Text(
                                      "Withdrawn",
                                      style: TextStyle(
                                          color:
                                              ref.watch(walletStateProvider) ==
                                                      "withdrawn"
                                                  ? Palette.white
                                                  : Palette.primaryColor),
                                    )),
                              ],
                            ),
                            SizedBox(
                              height: height * 0.05,
                            ),
                            Consumer(builder: (context, ref, child) {
                              Map mapData = {
                                "hid": widget.hostModel.id,
                                "status": ref.watch(walletProvider)
                              };
                              var data = ref.watch(
                                  getHostWalletProvider(jsonEncode(mapData)));
                              return data.when(
                                data: (data) {
                                  if (data.docs.isEmpty) {
                                    return const Center(child: Text("No Data"));
                                  }
                                  print("yyyyyyyyyyyyyyyyy");
                                  print(data.docs.length);
                                  print(ref.watch(walletProvider));

                                  return SizedBox(
                                    width: width * 0.9,
                                    child: PaginatedDataTable(
                                        showEmptyRows: false,
                                        rowsPerPage: data.docs.length <= 10
                                            ? data.docs.length
                                            : 10,
                                        headingRowColor:
                                            WidgetStateProperty.all(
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
                                              "Coins",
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
                                              "Narration",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Palette.white),
                                            ),
                                          ),
                                          // DataColumn(label:
                                          // Text(
                                          //   "Plan Name",
                                          //   style: TextStyle(
                                          //       fontWeight: FontWeight.bold,
                                          //       color: Palette.white),
                                          // ),
                                          //
                                          // ),
                                        ],
                                        source: Wallet(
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
                          ],
                        ),
                ],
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
  Wallet(
      {required this.context,
      required this.ref,
      required this.user,
      required this.active});
  @override
  DataRow? getRow(int index) {
    CoinWallet wallet =
        CoinWallet.fromJson(user.docs[index].data() as Map<String, dynamic>);

    return DataRow(cells: [
      DataCell(Text("${index + 1}")),
      DataCell(
        Text(wallet.coin.toString(),
            style: TextStyle(
              color: wallet.status == 0
                  ? Colors.green
                  : wallet.status == 1
                      ? Colors.red
                      : Colors.black,
            )),
      ),

      DataCell(
        Text(DateFormat('dd/MM/yy').format(wallet.createdDate)),
      ),
      DataCell(
        Text(wallet.narration.toString()),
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
        SelectableText(user[index].userId),
      ),
      DataCell(
        Text(user[index].username),
      ),
      // DataCell(Consumer(builder: (context, ref, child) {
      //   var data = ref.watch(getHostDataProvider(user[index].hostId));
      //   return data.when(
      //     data: (data) {
      //       return Text(data.name);
      //     },
      //     error: (error, stackTrace) {
      //       print("ooo");
      //       print(error.toString());
      //       return const Text("");
      //     },
      //     loading: () => const SizedBox(),
      //   );
      // })),
      DataCell(
        Text(DateFormat('dd/MM/yy hh:mm:a').format(user[index].createdDate)),
      ),
      DataCell(Text(user[index].coinUsed.toString())),
      DataCell(Text(
          "${user[index].availableCoin.toString()} ${user[index].silver ? "Silver" : "Gold"}")),
      DataCell(Text("${user[index].isVideo == true ? "Video" : "Voice"}")),
      DataCell(Text(
        formattedDuration.isNotEmpty
            ? formattedDuration
            : user[index].rejected && user[index].rejectedBy == "Host"
                ? "rejected by Host"
                : "Not Attended",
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
      DataCell(
        Text(user[index].endBy.isNotEmpty
            ? user[index].endBy
            : user[index].endReason.isNotEmpty
                ? user[index].endReason
                : user[index].endedBy.isNotEmpty
                    ? user[index].endedBy
                    : "--"),
      ),
      DataCell(
        SelectableText(user[index].id),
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
