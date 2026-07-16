import 'dart:developer';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/globals.dart';
import 'package:hello_talk_admin/features/host/controller/host_controller.dart';
import 'package:hello_talk_admin/features/settings/controller/settings_controller.dart';
import 'package:hello_talk_admin/models/host_model.dart';

import '../../../core/commens/palette.dart';
import '../../../core/commens/utils.dart';
import '../../../core/constants/firebase_constants.dart';
import '../../../core/firebase_providers.dart';
import '../../../main.dart';

class AddHost extends ConsumerStatefulWidget {
  const AddHost({super.key});

  @override
  ConsumerState<AddHost> createState() => _AddHostState();
}

class _AddHostState extends ConsumerState<AddHost> {
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
  FocusNode f3 = FocusNode();
  FocusNode f4 = FocusNode();
  FocusNode f5 = FocusNode();
  FocusNode f6 = FocusNode();
  FocusNode f7 = FocusNode();
  FocusNode f8 = FocusNode();
  FocusNode f9 = FocusNode();

  controllerClearing() {
    emailController.clear();
    nameController.clear();
    phoneController.clear();
    perminutCoinController.clear();
    accountController.clear();
    bankIFSEController.clear();
    branchController.clear();
    walletController.clear();
    withdrawController.clear();
    agentCodeController.clear();
    ref.read(languageProvider.notifier).update(
          (state) => [],
        );
    // ref.read(genderProvider.notifier).update(
    //       (state) => '',
    //     );
    genderProvider = '';
    if (mounted) {
      setState(() {
        print('object $genderProvider');
      });
    }
  }

  final accountValidation = RegExp(r"^[0-9]{9,16}$");
  final ifscValidation = RegExp(r"[A-Z]{4}0[0-9]{6}$");

  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController perminutCoinController = TextEditingController();
  TextEditingController videoCoinController = TextEditingController();
  TextEditingController agentCodeController = TextEditingController();
  TextEditingController walletController = TextEditingController();
  TextEditingController withdrawController = TextEditingController();
  TextEditingController accountController = TextEditingController();
  TextEditingController branchController = TextEditingController();
  TextEditingController bankIFSEController = TextEditingController();
  final languageProvider = StateProvider<List<String>>(
    (ref) => [],
  );
  String genderProvider = '';
  @override
  void dispose() {
    controllerClearing();
    super.dispose();
  }

  bool small = false;
  @override
  Widget build(BuildContext context) {
    final autoValidate = ref.watch(autoValidateProvider);
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    if (height < 500 || width < 1060) {
      small = true;
    }
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: height * 0.1,
            width: width * 0.8,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Add Host',
                    style: GoogleFonts.philosopher(
                        color: Palette.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: width < 900 ? 24 : width * 0.015),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: height * 0.05,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                SizedBox(
                  width: width < 900 ? width * 0.9 : width * 0.4,
                  child: TextFormField(
                    controller: nameController,
                    keyboardType: TextInputType.name,
                    focusNode: f1,
                    cursorColor: Palette.primaryColor,
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(f2);
                    },
                    onChanged: (value) {
                      ref
                          .read(autoValidateProvider.notifier)
                          .update((state) => AutovalidateMode.onUserInteraction);
                    },
                    autovalidateMode: autoValidate,
                    style: const TextStyle(color: Palette.primaryColor),
                    decoration: InputDecoration(
                      labelText: 'Name',
                      labelStyle: const TextStyle(color: Palette.primaryColor),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Palette.primaryColor),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Palette.primaryColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              const BorderSide(color: Palette.primaryColor)),
                    ),
                  ),
                ),
                SizedBox(
                  width: width < 900 ? width * 0.9 : width * 0.4,
                  child: TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    focusNode: f2,
                    cursorColor: Palette.primaryColor,
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(f3);
                    },
                    onChanged: (value) {
                      ref
                          .read(autoValidateProvider.notifier)
                          .update((state) => AutovalidateMode.onUserInteraction);
                    },
                    autovalidateMode: autoValidate,
                    style: const TextStyle(color: Palette.primaryColor),
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: const TextStyle(color: Palette.primaryColor),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Palette.primaryColor),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Palette.primaryColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              const BorderSide(color: Palette.primaryColor)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: height * 0.05,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                SizedBox(
                  width: width < 900 ? width * 0.9 : width * 0.4,
                  child: TextFormField(
                    controller: accountController,
                    keyboardType: TextInputType.number,
                    focusNode: f3,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    cursorColor: Palette.primaryColor,
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(f4);
                    },
                    onChanged: (value) {
                      ref
                          .read(autoValidateProvider.notifier)
                          .update((state) => AutovalidateMode.onUserInteraction);
                    },
                    autovalidateMode: autoValidate,
                    style: const TextStyle(color: Palette.primaryColor),
                    decoration: InputDecoration(
                      labelText: 'Account Number',
                      labelStyle: const TextStyle(color: Palette.primaryColor),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Palette.primaryColor),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Palette.primaryColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              const BorderSide(color: Palette.primaryColor)),
                    ),
                  ),
                ),
                SizedBox(
                  width: width < 900 ? width * 0.9 : width * 0.4,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: branchController,
                          keyboardType: TextInputType.text,
                          focusNode: f4,
                          cursorColor: Palette.primaryColor,
                          onFieldSubmitted: (value) {
                            FocusScope.of(context).requestFocus(f5);
                          },
                          onChanged: (value) {
                            ref.read(autoValidateProvider.notifier).update(
                                (state) => AutovalidateMode.onUserInteraction);
                          },
                          autovalidateMode: autoValidate,
                          style: const TextStyle(color: Palette.primaryColor),
                          decoration: InputDecoration(
                            labelText: 'Branch',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Palette.primaryColor),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Palette.primaryColor),
                            ),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide:
                                    const BorderSide(color: Palette.primaryColor)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: TextFormField(
                          controller: bankIFSEController,
                          keyboardType: TextInputType.text,
                          focusNode: f5,
                          cursorColor: Palette.primaryColor,
                          onFieldSubmitted: (value) {
                            FocusScope.of(context).requestFocus(f6);
                          },
                          onChanged: (value) {
                            ref.read(autoValidateProvider.notifier).update(
                                (state) => AutovalidateMode.onUserInteraction);
                          },
                          autovalidateMode: autoValidate,
                          style: const TextStyle(color: Palette.primaryColor),
                          decoration: InputDecoration(
                            labelText: 'IFSC',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Palette.primaryColor),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Palette.primaryColor),
                            ),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide:
                                    const BorderSide(color: Palette.primaryColor)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: height * 0.05,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                SizedBox(
                  width: width < 900 ? width * 0.9 : width * 0.4,
                  child: TextFormField(
                    maxLength: 10,
                    controller: phoneController,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    keyboardType: TextInputType.phone,
                    focusNode: f6,
                    cursorColor: Palette.primaryColor,
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(f7);
                    },
                    onChanged: (value) {
                      ref
                          .read(autoValidateProvider.notifier)
                          .update((state) => AutovalidateMode.onUserInteraction);
                    },
                    autovalidateMode: autoValidate,
                    style: const TextStyle(color: Palette.primaryColor),
                    decoration: InputDecoration(
                      labelText: 'Phone',
                      counterText: "",
                      labelStyle: const TextStyle(color: Palette.primaryColor),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Palette.primaryColor),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Palette.primaryColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              const BorderSide(color: Palette.primaryColor)),
                    ),
                  ),
                ),
                SizedBox(
                  width: width < 900 ? width * 0.9 : width * 0.4,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          controller: perminutCoinController,
                          keyboardType: TextInputType.number,
                          focusNode: f7,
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
                            labelText: 'Coin/Sec',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Palette.primaryColor),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Palette.primaryColor),
                            ),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide:
                                    const BorderSide(color: Palette.primaryColor)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: TextFormField(
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          controller: videoCoinController,
                          keyboardType: TextInputType.number,
                          focusNode: f8,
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
                            labelText: 'Video Coin/Sec',
                            labelStyle:
                                const TextStyle(color: Palette.primaryColor),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Palette.primaryColor),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Palette.primaryColor),
                            ),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide:
                                    const BorderSide(color: Palette.primaryColor)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: height * 0.05,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                Consumer(builder: (context, ref, child) {
                  return ref.watch(getSettingsProvider).when(
                        data: (data) {
                          List<String> items = List.from(data.language);
                          List<String> dropdownValues = items;
                          return SizedBox(
                            width: width < 900 ? width * 0.9 : width * 0.4,
                            child: DropdownButtonHideUnderline(
                                child: CustomDropdown.multiSelectSearch(
                              hintText: 'Select Language',
                              searchHintText: "Search Language",
                              decoration: CustomDropdownDecoration(
                                  expandedFillColor: Palette.white,
                                  closedFillColor: Colors.transparent,
                                  closedBorder:
                                      Border.all(color: Palette.primaryColor),
                                  headerStyle: TextStyle(
                                      color: Palette.primaryColor,
                                      fontSize: width < 900 ? 14 : width * (0.01)),
                                  hintStyle: TextStyle(
                                      color: Palette.primaryColor,
                                      fontSize: width < 900 ? 14 : width * (0.01)),
                                  searchFieldDecoration:
                                      const SearchFieldDecoration(
                                          hintStyle: TextStyle(
                                              color: Palette.primaryColor),
                                          textStyle: TextStyle(
                                              color: Palette.primaryColor))),
                              items: dropdownValues,
                              onListChanged: (value) {
                                ref
                                    .watch(languageProvider.notifier)
                                    .update((state) => value);
                              },
                            )),
                          );
                        },
                        error: (error, stackTrace) => const SizedBox(),
                        loading: () => const SizedBox(),
                      );
                }),
                SizedBox(
                  width: width < 900 ? width * 0.9 : width * 0.4,
                  child: Consumer(builder: (context, ref, child) {
                    return ref.watch(getSettingsProvider).when(
                          data: (data) {
                            List<String> items = List.from(data.gender);
                            List<String> dropdownValues = items;
                            return SizedBox(
                              width: width < 900 ? width * 0.9 : width * 0.4,
                              child: DropdownButtonHideUnderline(
                                  child: CustomDropdown(
                                hintText: 'Select Gender',
                                decoration: CustomDropdownDecoration(
                                    expandedFillColor: Palette.white,
                                    closedFillColor: Colors.transparent,
                                    closedBorder:
                                        Border.all(color: Palette.primaryColor),
                                    headerStyle: TextStyle(
                                        color: Palette.primaryColor,
                                        fontSize: width < 900 ? 14 : width * (0.01)),
                                    hintStyle: TextStyle(
                                        color: Palette.primaryColor,
                                        fontSize: width < 900 ? 14 : width * (0.01)),
                                    searchFieldDecoration:
                                        const SearchFieldDecoration(
                                            hintStyle: TextStyle(
                                                color: Palette.primaryColor),
                                            textStyle: TextStyle(
                                                color: Palette.primaryColor))),
                                items: dropdownValues,
                                onChanged: (value) {
                                  setState(() {
                                    genderProvider = value!;
                                  });
                                },
                              )),
                            );
                          },
                          error: (error, stackTrace) => const SizedBox(),
                          loading: () => const SizedBox(),
                        );
                  }),
                )
              ],
            ),
          ),
          SizedBox(
            height: height * 0.05,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                SizedBox(
                  width: width < 900 ? width * 0.9 : width * 0.4,
                  child: TextFormField(
                    controller: agentCodeController,
                    keyboardType: TextInputType.text,
                    cursorColor: Palette.primaryColor,
                    onChanged: (value) {
                      ref
                          .read(autoValidateProvider.notifier)
                          .update((state) => AutovalidateMode.onUserInteraction);
                    },
                    autovalidateMode: autoValidate,
                    style: const TextStyle(color: Palette.primaryColor),
                    decoration: InputDecoration(
                      labelText: 'Agent Code',
                      labelStyle: const TextStyle(color: Palette.primaryColor),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Palette.primaryColor),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Palette.primaryColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              const BorderSide(color: Palette.primaryColor)),
                    ),
                  ),
                ),
                SizedBox(
                  width: width < 900 ? width * 0.9 : width * 0.4,
                ),
              ],
            ),
          ),
          SizedBox(
            height: height * 0.05,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Wrap(
              spacing: 20,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    controllerClearing();
                    setState(() {});
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(width < 900 ? width * 0.4 : width * 0.14, 50),
                    backgroundColor: Palette.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: Palette.red)),
                  ),
                  child: Text(
                    'Clear',
                    style: TextStyle(
                        fontSize: width < 900 ? 14 : width * 0.0125,
                        fontWeight: FontWeight.bold,
                        color: Palette.red),
                  ),
                ),
                ElevatedButton(
                  focusNode: f9,
                  onPressed: () async {
                    if (nameController.text.trim().isEmpty) {
                      showSnackBarOfFailure(context, 'Enter Host Name');
                    } else if (emailController.text.trim().isEmpty) {
                      return showSnackBarOfFailure(context, 'Please Enter Email');
                    } else if (!RegExp(
                            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                        .hasMatch(emailController.text.trim())) {
                      return showSnackBarOfFailure(
                          context, 'Required a Valid Email');
                    } else if (accountController.text.trim().isEmpty) {
                      return showSnackBarOfFailure(
                          context, 'Enter  Account Number');
                    } else if (!accountValidation
                        .hasMatch(accountController.text.trim())) {
                      return showSnackBarOfFailure(context,
                          "Account Number must be between 9 and 16 digits.");
                    } else if (branchController.text.trim().isEmpty) {
                      return showSnackBarOfFailure(context, 'Enter Bank Branch');
                    } else if (bankIFSEController.text.trim().isEmpty) {
                      return showSnackBarOfFailure(
                          context, 'Please Enter Bank IFSC');
                    } else if (!ifscValidation
                        .hasMatch(bankIFSEController.text.trim())) {
                      return showSnackBarOfFailure(context,
                          "Please enter a valid Bank IFSC code, e.g., AAAA0123456");
                    } else if (phoneController.text.trim().length != 10) {
                      return showSnackBarOfFailure(
                          context, 'Required a Valid Phone Number');
                    } else if (perminutCoinController.text.trim().isEmpty ||
                        perminutCoinController.text.trim() == '0') {
                      return showSnackBarOfFailure(
                          context, 'Please Enter Coin Per Second');
                    } else if (ref.watch(languageProvider).isEmpty) {
                      return showSnackBarOfFailure(
                          context, 'Please Select Language');
                    } else if (genderProvider.isEmpty) {
                      // } else if (ref.watch(genderProvider).isEmpty) {
                      return showSnackBarOfFailure(
                          context, 'Please Select Gender');
                    } else {
                      print('9999999999999');
                      bool proceed =
                          await alert(context, 'Do you want to create new Host?');
                      if (proceed) {
                        var refr = ref
                            .watch(fireStoreProvider)
                            .collection(FirebaseConstants.hostCollections)
                            .doc();
                        HostModel host = HostModel(
                            accountHolderName: '',
                            accountType: '',
                            amount: 0,
                            silverWallet: 0,
                            agentCode: agentCodeController.text.trim(),
                            videoSilverWallet: 0,
                            // videoCallAmountPerMinute: 10,
                            // voiceCallAmountPerMinute: 3.5,
                            videoWallet: 0,
                            voiceCall: false,
                            image: '',
                            videoCall: false,
                            available: false,
                            gender: genderProvider,
                            // gender: ref.watch(genderProvider),
                            accountNumber: accountController.text.trim(),
                            branch: branchController.text.trim(),
                            ifscCode: bankIFSEController.text.trim(),
                            language: ref.watch(languageProvider),
                            token: [],
                            name: nameController.text.trim(),
                            phoneNumber: phoneController.text.trim(),
                            fiveStar: 0,
                            fourStar: 0,
                            oneStar: 0,
                            password: '',
                            profession: '',
                            threeStar: 0,
                            twoStar: 0,
                            coinPerSecond: double.tryParse(
                                    perminutCoinController.text.trim()) ??
                                0,
                            videoCoinPerSecond: double.tryParse(
                                    videoCoinController.text.trim()) ??
                                0,
                            wallet: 0.0,
                            withdrawn: 0.0,
                            delete: false,
                            block: false,
                            id: "0",
                            createdDate: DateTime.now(),
                            reference: refr,
                            proof: {},
                            email: emailController.text.trim(),
                            search: setSearchParam(
                                "${emailController.text.trim()} ${nameController.text.trim()}"),
                            status: 1,
                            inCall: false);

                        ref
                            .read(hostControllerProvider.notifier)
                            .createHost(hostData: host, context: context);
                        // createHost(newData: host, ref: ref);
                        controllerClearing();

                        print("00000000000000000000000000000000");
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(width < 900 ? width * 0.4 : width * 0.14, 50),
                    backgroundColor: Palette.primaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: Palette.primaryColor)),
                  ),
                  child: Text(
                    'Add',
                    style: TextStyle(
                        fontSize: width < 900 ? 14 : width * 0.0125,
                        fontWeight: FontWeight.bold,
                        color: Palette.white),
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: height * 0.1,
          ),
        ],
      ),
    );
  }
}
