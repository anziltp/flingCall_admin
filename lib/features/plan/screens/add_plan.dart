import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/features/plan/controller/plan_controller.dart';
import 'package:hello_talk_admin/models/plan_model.dart';

import '../../../core/commens/palette.dart';
import '../../../core/commens/utils.dart';
import '../../../core/constants/firebase_constants.dart';
import '../../../core/firebase_providers.dart';
import '../../../main.dart';

final autoValidateProvider =
    StateProvider((ref) => AutovalidateMode.onUserInteraction);

class AddPlan extends ConsumerStatefulWidget {
  const AddPlan({super.key});

  @override
  ConsumerState<AddPlan> createState() => _AddHostState();
}

class _AddHostState extends ConsumerState<AddPlan> {
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
  FocusNode f3 = FocusNode();
  FocusNode f4 = FocusNode();

  controllerClearing() {
    amountController.clear();
    coinController.clear();
    nameController.clear();
    newUserExtraCoinController.clear();
  }

  TextEditingController coinController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController newUserExtraCoinController = TextEditingController();
  @override
  void dispose() {
    controllerClearing();
    super.dispose();
  }

  // ⭐ NEW ⭐ – Customer App (Koottukaari / CoolTalk / Both)
  final targetCustomerAppProvider =
      StateProvider<String>((ref) => "Koottukaari");

  // ⭐ NEW ⭐ – Platform (Android / iOS / Both)
  final targetPlatformProvider = StateProvider<String>((ref) => "Both");
  // 🔹 Title Text Style
  TextStyle _titleStyle() => TextStyle(
        fontSize: width * 0.012,
        fontWeight: FontWeight.bold,
        color: Palette.primaryColor,
      );

  // 🔹 Radio UI Builder
  Widget _radio(
      WidgetRef ref, StateProvider provider, String label, String value) {
    return SizedBox(
      width: width * 0.1,
      child: Row(
        children: [
          Radio(
            value: value,
            groupValue: ref.watch(provider),
            onChanged: (v) => ref.read(provider.notifier).state = v!,
          ),
          Text(label),
        ],
      ),
    );
  }

  add() async {
    var allPlan = await FirebaseFirestore.instance.collection('plan').get();
    print("allPlan.docs.length ${allPlan.docs.length}");
    if (allPlan.docs.isNotEmpty) {
      for (var a in allPlan.docs) {
        a.reference.update({
          "newUserExtraCoin": 500,
        });
      }
    }
  }

  @override
  void initState() {
    add();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final autoValidate = ref.watch(autoValidateProvider);
    final bool isMobile = width < 900;

    // Helper for title text style
    TextStyle titleStyle = TextStyle(
      fontSize: isMobile ? 18 : width * 0.012,
      fontWeight: FontWeight.bold,
      color: Palette.primaryColor,
    );

    // Helper for radio buttons
    Widget responsiveRadio(String label, String value, StateProvider provider) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio(
            value: value,
            groupValue: ref.watch(provider),
            onChanged: (v) => ref.read(provider.notifier).state = v!,
          ),
          Text(label, style: TextStyle(fontSize: isMobile ? 14 : width * 0.01)),
        ],
      );
    }

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: isMobile ? width * 0.05 : width * 0.1,
            vertical: height * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add Plan',
              style: GoogleFonts.philosopher(
                  color: Palette.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: isMobile ? 24 : width * 0.015),
            ),
            SizedBox(height: height * 0.04),
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.start,
              children: [
                // Plan Name
                SizedBox(
                  width: isMobile ? width * 0.9 : width * 0.35,
                  child: TextFormField(
                    controller: nameController,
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
                      labelText: 'Plan Name',
                      labelStyle: const TextStyle(color: Palette.primaryColor),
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
                // Coins
                SizedBox(
                  width: isMobile ? width * 0.9 : width * 0.35,
                  child: TextFormField(
                    controller: coinController,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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
                      labelText: 'Coins',
                      labelStyle: const TextStyle(color: Palette.primaryColor),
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
                // Amount
                SizedBox(
                  width: isMobile ? width * 0.9 : width * 0.35,
                  child: TextFormField(
                    controller: amountController,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    focusNode: f3,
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
                      labelText: 'Amount',
                      labelStyle: const TextStyle(color: Palette.primaryColor),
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
                // New User Extra Coins
                SizedBox(
                  width: isMobile ? width * 0.9 : width * 0.35,
                  child: TextFormField(
                    controller: newUserExtraCoinController,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    cursorColor: Palette.primaryColor,
                    style: const TextStyle(color: Palette.primaryColor),
                    decoration: InputDecoration(
                      labelText: 'New User Extra Coins',
                      labelStyle: const TextStyle(color: Palette.primaryColor),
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
            SizedBox(height: height * 0.05),
            // Selection Sections
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Customer App", style: titleStyle),
                Wrap(
                  spacing: 15,
                  runSpacing: 10,
                  children: [
                    responsiveRadio(
                        "Koottukaari", "Koottukaari", targetCustomerAppProvider),
                    responsiveRadio(
                        "CoolTalk", "CoolTalk", targetCustomerAppProvider),
                    responsiveRadio(
                        "TimePass", "TimePass", targetCustomerAppProvider),
                    responsiveRadio("All", "All", targetCustomerAppProvider),
                  ],
                ),
                SizedBox(height: height * 0.03),
                Text("Platform", style: titleStyle),
                Wrap(
                  spacing: 15,
                  runSpacing: 10,
                  children: [
                    responsiveRadio(
                        "Android", "Android", targetPlatformProvider),
                    responsiveRadio("iOS", "iOS", targetPlatformProvider),
                    responsiveRadio("Both", "Both", targetPlatformProvider),
                  ],
                ),
              ],
            ),
            SizedBox(height: height * 0.08),
            // Action Buttons
            Center(
              child: Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      controllerClearing();
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize:
                          Size(isMobile ? width * 0.4 : 150, height * 0.06),
                      backgroundColor: Palette.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: const BorderSide(color: Palette.red)),
                    ),
                    child: Text(
                      'Clear',
                      style: TextStyle(
                          fontSize: isMobile ? 16 : width * 0.011,
                          fontWeight: FontWeight.bold,
                          color: Palette.red),
                    ),
                  ),
                  Consumer(builder: (context, ref, child) {
                    return ElevatedButton(
                      focusNode: f4,
                      onPressed: () async {
                        if (nameController.text.trim().isEmpty) {
                          return showSnackBarOfFailure(
                              context, 'Enter Plan Name');
                        } else if (coinController.text.trim().isEmpty ||
                            coinController.text.trim() == '0') {
                          showSnackBarOfFailure(
                              context, 'Enter Number Of Coins');
                        } else if (amountController.text.trim().isEmpty ||
                            amountController.text.trim() == '0') {
                          return showSnackBarOfFailure(
                              context, 'Please Enter Amount');
                        } else {
                          bool proceed = await alert(
                              context, 'Do You Want To Add New Plan?');
                          if (proceed) {
                            var refr = ref
                                .watch(fireStoreProvider)
                                .collection(FirebaseConstants.hostCollections)
                                .doc();
                            PlanModel plan = PlanModel(
                              appName: ref.watch(targetCustomerAppProvider),
                              android: ref.watch(targetPlatformProvider) ==
                                      "Android" ||
                                  ref.watch(targetPlatformProvider) == "Both",
                              ios: ref.watch(targetPlatformProvider) == "iOS" ||
                                  ref.watch(targetPlatformProvider) == "Both",
                              offerAmount: 0,
                              slNumber: 0,
                              amount:
                                  double.parse(amountController.text.trim()),
                              coins: double.parse(coinController.text.trim()),
                              delete: true,
                              id: "0",
                              createdDate: DateTime.now(),
                              reference: refr,
                              status: 0,
                              name: nameController.text.trim(),
                              search:
                                  setSearchParam(nameController.text.trim()),
                              newUserExtraCoin: double.tryParse(
                                      newUserExtraCoinController.text.trim()) ??
                                  0,
                            );
                            ref
                                .read(planControllerProvider.notifier)
                                .addPlan(context: context, planData: plan);
                            controllerClearing();
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize:
                            Size(isMobile ? width * 0.4 : 150, height * 0.06),
                        backgroundColor: Palette.primaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side:
                                const BorderSide(color: Palette.primaryColor)),
                      ),
                      child: Text(
                        'Add',
                        style: TextStyle(
                            fontSize: isMobile ? 16 : width * 0.011,
                            fontWeight: FontWeight.bold,
                            color: Palette.white),
                      ),
                    );
                  }),
                ],
              ),
            ),
            SizedBox(height: height * 0.05),
          ],
        ),
      ),
    );
  }
}
