import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/models/plan_model.dart';

import '../../../core/commens/palette.dart';
import '../../../core/commens/utils.dart';
import '../../../main.dart';

final autoValidateProvider =
    StateProvider((ref) => AutovalidateMode.onUserInteraction);

class EditPlan extends ConsumerStatefulWidget {
  final PlanModel planModel;
  const EditPlan({super.key, required this.planModel});

  @override
  ConsumerState<EditPlan> createState() => _EditPlanState();
}

class _EditPlanState extends ConsumerState<EditPlan> {
  final readProvider = StateProvider<bool>((ref) {
    return true;
  });

  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
  FocusNode f3 = FocusNode();
  FocusNode f4 = FocusNode();
  FocusNode f5 = FocusNode();

  controllerClearing() {
    coinController =
        TextEditingController(text: widget.planModel.coins.toString());
    nameController =
        TextEditingController(text: widget.planModel.name.toString());
    amountController =
        TextEditingController(text: widget.planModel.amount.toString());
    offerPriceController =
        TextEditingController(text: widget.planModel.offerAmount.toString());
    setState(() {});
  }

  TextEditingController coinController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController offerPriceController = TextEditingController();

  @override
  void initState() {
    coinController =
        TextEditingController(text: widget.planModel.coins.toString());
    amountController =
        TextEditingController(text: widget.planModel.amount.toString());
    nameController =
        TextEditingController(text: widget.planModel.name.toString());
    offerPriceController =
        TextEditingController(text: widget.planModel.offerAmount.toString());
    super.initState();
  }

  @override
  void dispose() {
    controllerClearing();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final delete = widget.planModel.delete;
    final autoValidate = ref.watch(autoValidateProvider);
    final read = ref.watch(readProvider);
    final bool isMobile = width < 900;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? width * 0.05 : width * 0.1,
            vertical: height * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: 10,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          hoverColor: Palette.white,
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            CupertinoIcons.arrow_left_circle,
                            color: Palette.primaryColor,
                            size: isMobile ? 30 : width * (0.02),
                          )),
                      const SizedBox(width: 10),
                      Text(
                        'Plan View',
                        style: GoogleFonts.philosopher(
                            color: Palette.primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: isMobile ? 24 : width * 0.02),
                      ),
                    ],
                  ),
                  if (read == true && delete == false)
                    ElevatedButton(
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
                            Size(isMobile ? 120 : width * 0.13, height * 0.06),
                        backgroundColor: Palette.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(
                                color: Palette.primaryColor)),
                      ),
                      child: Text(
                        'Edit',
                        style: TextStyle(
                            fontSize: isMobile ? 16 : width * 0.011,
                            fontWeight: FontWeight.bold,
                            color: Palette.primaryColor),
                      ),
                    ),
                ],
              ),
              SizedBox(height: height * 0.05),
              // Form Fields
              Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.start,
                children: [
                  // Plan Name
                  SizedBox(
                    width: isMobile ? width * 0.9 : width * 0.35,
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
                            (state) => AutovalidateMode.onUserInteraction);
                      },
                      autovalidateMode: autoValidate,
                      style: const TextStyle(color: Palette.primaryColor),
                      decoration: InputDecoration(
                        labelText: 'Plan Name',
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
                  // Coins
                  SizedBox(
                    width: isMobile ? width * 0.9 : width * 0.35,
                    child: TextFormField(
                      readOnly: ref.watch(readProvider),
                      controller: coinController,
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
                            (state) => AutovalidateMode.onUserInteraction);
                      },
                      autovalidateMode: autoValidate,
                      style: const TextStyle(color: Palette.primaryColor),
                      decoration: InputDecoration(
                        labelText: 'Coins',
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
                  // Amount
                  SizedBox(
                    width: isMobile ? width * 0.9 : width * 0.35,
                    child: TextFormField(
                      readOnly: ref.watch(readProvider),
                      controller: amountController,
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
                            (state) => AutovalidateMode.onUserInteraction);
                      },
                      autovalidateMode: autoValidate,
                      style: const TextStyle(color: Palette.primaryColor),
                      decoration: InputDecoration(
                        labelText: 'Amount',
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
                  // Offer Price
                  SizedBox(
                    width: isMobile ? width * 0.9 : width * 0.35,
                    child: TextFormField(
                      readOnly: ref.watch(readProvider),
                      controller: offerPriceController,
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
                        labelText: 'Offer Price',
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
              SizedBox(height: height * 0.08),
              if (ref.watch(readProvider) == false)
                Center(
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () async {
                          controllerClearing();
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize:
                              Size(isMobile ? width * 0.4 : 150, height * 0.06),
                          backgroundColor: Palette.primaryColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: const BorderSide(
                                  color: Palette.primaryColor)),
                        ),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                              fontSize: isMobile ? 16 : width * 0.0125,
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      ElevatedButton(
                        focusNode: f5,
                        onPressed: () async {
                          if (nameController.text != widget.planModel.name ||
                              coinController.text !=
                                  widget.planModel.coins.toString() ||
                              amountController.text !=
                                  widget.planModel.amount.toString() ||
                              offerPriceController.text !=
                                  widget.planModel.offerAmount.toString()) {
                            if (nameController.text.trim().isEmpty) {
                              showSnackBarOfFailure(
                                  context, 'Enter Plan Name');
                            } else if (coinController.text.trim().isEmpty ||
                                coinController.text == '0') {
                              showSnackBarOfFailure(
                                  context, 'Enter Number Of Coins');
                            } else if (amountController.text.trim().isEmpty ||
                                amountController.text == '0') {
                              return showSnackBarOfFailure(
                                  context, 'Please Enter Amount');
                            } else {
                              bool proceed = await alert(
                                  context, 'Do You Want To Edit This plan?');
                              if (proceed) {
                                PlanModel planModel = widget.planModel
                                    .copyWith(
                                        name: nameController.text.trim(),
                                        coins: double.tryParse(
                                            coinController.text),
                                        offerAmount: double.tryParse(
                                            offerPriceController.text.trim()),
                                        amount: double.tryParse(
                                            amountController.text));
                                widget.planModel.reference
                                    .update(planModel.toJson());
                                showSnackBarOfSuccess(
                                    context, 'Plan Edited Successfully');
                                Navigator.pop(context);
                                controllerClearing();
                              }
                            }
                          } else {
                            return showSnackBarOfFailure(
                                context, 'Please Edit The Details');
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize:
                              Size(isMobile ? width * 0.4 : 150, height * 0.06),
                          backgroundColor: Palette.primaryColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: const BorderSide(
                                  color: Palette.primaryColor)),
                        ),
                        child: Text(
                          'Update',
                          style: TextStyle(
                              fontSize: isMobile ? 16 : width * 0.0125,
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      )
                    ],
                  ),
                ),
              SizedBox(height: height * 0.05),
            ],
          ),
        ),
      ),
    );
  }
}
