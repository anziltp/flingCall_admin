import 'dart:convert';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:hello_talk_admin/features/settings/controller/settings_controller.dart';
import 'package:hello_talk_admin/models/setting_model.dart';

class PaymentGatewayUI extends StatefulWidget {
  final String selectedApp;
  final String selectedPlatform;
  const PaymentGatewayUI(
      {super.key, required this.selectedApp, required this.selectedPlatform});

  @override
  State<PaymentGatewayUI> createState() => _PaymentGatewayUIState();
}

class _PaymentGatewayUIState extends State<PaymentGatewayUI> {
  List<String> pgs = [];
  String? selectedPG;

  List<dynamic> gatewayOptions = [];
  String? selectedSecond;
  String? selectedPGId;
  int? selectedPGIndex;
  bool loadingSecond = false;
   getcuteStatus() {
  DocumentReference docRef = FirebaseFirestore.instance
      .collection("koottukaariFl")
      .doc("koottukaariFl");

  docRef.get().then((value) {
    if (value.exists && value.data() != null) {
      final data = value.data() as Map<String, dynamic>;

      log("data[paymentGateway] ${data["paymentGateway"]}");

      selectedPGIndex = int.tryParse(
              widget.selectedPlatform == "Android"
                  ? data["paymentGateway"]
                  : data["paymentGatewayIOS"]) ??
          5;

      if (mounted) {
        setState(() {});
      }
    }
  });
}


  getPgStatus() async {
    DocumentReference docRef = widget.selectedApp == 'cutekaari'
        ? FirebaseFirestore.instance
            .collection("koottukaariFl")
            .doc("koottukaariFl")
        : FirebaseFirestore.instance.collection("settings").doc(
            widget.selectedApp == 'koottukaari'
                ? "settings"
                : widget.selectedApp);

    final value = await docRef.get();
    if (value.exists && value.data() != null) {
      final data = value.data() as Map<String, dynamic>;
      log("data[paymentGateway] ${data["paymentGateway"]}");
      final pgValue = widget.selectedPlatform == "Android"
          ? data["paymentGateway"]
          : data["paymentGatewayIOS"];

      if (pgValue is int) {
        selectedPGIndex = pgValue;
      } else if (pgValue is String) {
        selectedPGIndex = int.tryParse(pgValue) ?? 5;
      } else {
        selectedPGIndex = 5;
      }
    }

    if (mounted) {
      setState(() {});
    }
  }

  Future<List<dynamic>> loadOptions(String pg) async {
    DocumentReference docRef = widget.selectedApp == 'cutekaari'
        ? FirebaseFirestore.instance
            .collection("koottukaariFl")
            .doc("koottukaariFl")
        : FirebaseFirestore.instance.collection("settings").doc(
            widget.selectedApp == 'koottukaari'
                ? "settings"
                : widget.selectedApp);

    final value = await docRef.get();
    if (value.exists && value.data() != null) {
      final data = value.data() as Map<String, dynamic>;
      log("data[paymentGateway] ${data["paymentGateway"]}");
      final pgValue = widget.selectedPlatform == "Android"
          ? data["paymentGateway"]
          : data["paymentGatewayIOS"];

      if (pgValue is int) {
        selectedPGIndex = pgValue;
      } else if (pgValue is String) {
        selectedPGIndex = int.tryParse(pgValue) ?? 5;
      } else {
        selectedPGIndex = 5;
      }
    }
    final ref = docRef.collection(pg);
    final snap = await ref.get( );

    List<dynamic> list = [];

    for (var doc in snap.docs) {
      final data = doc.data();

      if (pg == "payGic") {
        list.add({
          "model": PayGicModel.fromMap(data),
          "id": doc.id,
        });
      } else if (pg == "phonePe") {
        list.add({
          "model": PhonePeModel.fromMap(data),
          "id": doc.id,
        });
      } else if (pg == "cashFree") {
        list.add({
          "model": CashFreeModel.fromMap(data),
          "id": doc.id,
        });
      } else if (pg == "razorPay") {
        list.add({
          "model": RazorPeModel.fromMap(data),
          "id": doc.id,
        });
      }
    }

    return list;
  }

  Future<void> loadSecondDropdown(String pg) async {
    loadingSecond = true;
    setState(() {});

    gatewayOptions = await loadOptions(pg);

    loadingSecond = false;
    setState(() {});
  }

  // @override
  // void initState() {
  //   super.initState();
  //   getPgStatus();
  // }

  @override
  Widget build(BuildContext context) {
    log("selectedApp: ${widget.selectedApp} selectedPlatform: ${widget.selectedPlatform}");
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10), // 10px spacing
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TITLE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Payment Gateway Settings",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ).animate().fadeIn().slideY(begin: -0.2, duration: 400.ms),
                Consumer(builder: (context, ref, _) {
                  log("selectedPGIndex $selectedPGIndex");
                  Map mapData = {
                    "appName": widget.selectedApp == 'koottukaari'
                        ? "settings"
                        : widget.selectedApp,
                    // "pgIndex": selectedPGIndex,
                    "platform": widget.selectedPlatform,
                  };
                  log('mapData: $mapData');
                  final data = ref.watch(
                      selectedPaymentGatewayProvider(jsonEncode(mapData)));
                  return data.when(
                    data: (data) {
                      return Text(
                        "Selected Payment Gateway : $data",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                          .animate()
                          .fadeIn()
                          .slideY(begin: -0.2, duration: 400.ms);
                    },
                    loading: () {
                      return const Text(
                        "Loading...",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                          .animate()
                          .fadeIn()
                          .slideY(begin: -0.2, duration: 400.ms);
                    },
                    error: (error, stackTrace) {
                      return const Text(
                        "Error",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                          .animate()
                          .fadeIn()
                          .slideY(begin: -0.2, duration: 400.ms);
                    },
                  );
                }),
              ],
            ),

            const Gap(20),

            // Container(
            //   decoration: BoxDecoration(
            //     color: Colors.grey.shade100,
            //     borderRadius: BorderRadius.circular(8),
            //     border: Border.all(color: Colors.grey.shade300),
            //   ),
            //   padding: const EdgeInsets.all(8),
            //   child: Row(
            //     children: [
            //       _buildSegment(
            //         label: "Koottukaari",
            //         isActive: selectedApp == "koottukaari",
            //         onTap: () {
            //           setState(() {
            //             selectedApp = "koottukaari";
            //             selectedPG = null;
            //             selectedSecond = null;

            //             pgs = ["cashFree", "payGic", "phonePe"];
            //           });
            //         },
            //       ),
            //       _buildSegment(
            //         label: "CoolTalk",
            //         isActive: selectedApp == "CoolTalk",
            //         onTap: () {
            //           setState(() {
            //             selectedApp = "CoolTalk";
            //             selectedPG = null;
            //             selectedSecond = null;

            //             pgs = ["cashFree", "payGic", "razorPay"];
            //           });
            //         },
            //       ),
            //     ],
            //   ),
            // ).animate().fadeIn(duration: 300.ms),

            // const Gap(20),

            const Text("Select Gateway",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            const Gap(8),

            Builder(builder: (context) {
              pgs.clear();
              pgs = [
                "cashFree",
                "payGic",
              ];

              pgs.add(
                  widget.selectedApp == "koottukaari" ? "PhonePe" : "razorPay");
              return DropdownButtonHideUnderline(
                child: DropdownButton2<String>(
                  isExpanded: true,
                  hint: const Text("Choose payment gateway",
                      style: TextStyle(color: Colors.grey)),
                  value: selectedPG,
                  items: pgs
                      .map((pg) => DropdownMenuItem(
                            value: pg,
                            child:
                                Text(pg, style: const TextStyle(fontSize: 15)),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedPG = value!;
                      selectedSecond = null;
                    });
                    loadSecondDropdown(value!);
                  },
                  buttonStyleData: ButtonStyleData(
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300),
                      color: Colors.white,
                    ),
                  ),
                  iconStyleData:
                      const IconStyleData(icon: Icon(Icons.arrow_drop_down)),
                ),
              ).animate().slideY(begin: 0.2, duration: 300.ms);
            }),

            const Gap(20),

            if (selectedPG != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Select Option",
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  const Gap(8),
                  loadingSecond
                      ? const Center(child: CircularProgressIndicator())
                      : DropdownButtonHideUnderline(
                          child: DropdownButton2<String>(
                            isExpanded: true,
                            hint: const Text("Select option",
                                style: TextStyle(color: Colors.grey)),
                            value: selectedSecond,
                            items: gatewayOptions.map((ob) {
                              final obj = ob["model"];
                              String title = "";
                              if (obj is PayGicModel) {
                                title = widget.selectedApp == "cutekaari"
                                    ? obj.displayName
                                    : obj.name;
                              }
                              if (obj is PhonePeModel) title = obj.merchantId;
                              if (obj is CashFreeModel) title = obj.email;
                              if (obj is RazorPeModel) title = obj.name;

                              return DropdownMenuItem(
                                value: title,
                                child: Text(title,
                                    style: const TextStyle(fontSize: 15)),
                              ); 
                            }).toList(),
                            onChanged: (value) {
                              selectedSecond = value;

                              // 🔥 Find the selected gateway map (model + id)
                              final selectedMap =
                                  gatewayOptions.firstWhere((entry) {
                                final model = entry["model"];

                                if (model is PayGicModel) {
                                  return (widget.selectedApp == "cutekaari"
                                          ? model.displayName
                                          : model.name) ==
                                      value;
                                }
                                if (model is PhonePeModel)
                                  return model.merchantId == value;
                                if (model is CashFreeModel)
                                  return model.email == value;
                                if (model is RazorPeModel)
                                  return model.name == value;

                                return false;
                              });

                              // 🔥 Extract Firestore Document ID
                              selectedPGId = selectedMap["id"];

                              setState(() {});
                            },
                            buttonStyleData: ButtonStyleData(
                              height: 50,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.grey.shade300),
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ).animate().slideY(begin: 0.2, duration: 300.ms),
                ],
              ),

            const Gap(30),

            Consumer(builder: (context, ref, child) {
              return SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final data = {
                      "appName": widget.selectedApp,
                      "pgIndex": selectedPG,
                      "pgId": selectedPGId,
                      "platform": widget.selectedPlatform,
                    };
                    await ref
                        .read(settingsControllerProvider.notifier)
                        .updatePGIndex(jsonEncode(data));
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: const Color(0xff0066FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Submit",
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600)),
                ),
              ).animate().scale(duration: 300.ms);
            }),
          ],
        ),
      ),
    );
  }
}
