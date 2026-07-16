import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/features/admin/controller/admin_controller.dart';
import 'package:hello_talk_admin/features/settings/controller/settings_controller.dart';

import '../../../core/commens/utils.dart';
import '../../../main.dart';
import '../../../models/setting_model.dart';

class SupportNumberWidget extends ConsumerWidget {
  final String selectedApp;
  final String selectedPlatform;
  const SupportNumberWidget(
      {super.key, required this.selectedApp, required this.selectedPlatform});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
              "Support Number ",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fadeIn().slideY(begin: -0.2, duration: 400.ms),

            const Gap(20),
            Consumer(builder: (context, ref, _) {
              String appData = jsonEncode({
                'appName': selectedApp,
                'platform': selectedPlatform,
                'fieldAndroid': 'supportNumber',
                'fieldIOS': 'supportNumberIOS',
              });
              return ref.watch(getAppProvider(appData)).when(
                    data: (data) {
                      TextEditingController numberController =
                          TextEditingController(text: data.toString());
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(
                            width: width * (0.3),
                            child: TextFormField(
                              controller: numberController,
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
                                    if (numberController.text.isEmpty ||
                                        numberController.text == '0') {
                                      showSnackBarOfFailure(context,
                                          'Please Enter The Support Number');
                                    } else {
                                      bool proceed = await alert(context,
                                          'Do You Want To Update Support Number?');
                                      if (proceed) {
                                        Map appData = {
                                          "appName": selectedApp,
                                          "number": numberController.text,
                                          "platform": selectedPlatform,
                                        };
                                        await ref
                                            .read(settingsControllerProvider
                                                .notifier)
                                            .updateSupportNumber(
                                                jsonEncode(appData));
                                        // data.reference.update(set.toJson());
                                        numberController.clear();
                                        showSnackBarOfSuccess(context,
                                            'Number Added Successfully');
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
                                ),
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
