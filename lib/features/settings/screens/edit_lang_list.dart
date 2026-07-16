import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/features/settings/controller/settings_controller.dart';
import 'package:hello_talk_admin/main.dart';

class EditLanguage extends ConsumerStatefulWidget {
  final String language;
  const EditLanguage({super.key, required this.language});

  @override
  ConsumerState<EditLanguage> createState() => _EditLanguageState();
}

class _EditLanguageState extends ConsumerState<EditLanguage> {
  final readProvider = StateProvider<bool>((ref) {
    return true;
  });
  TextEditingController languageController = TextEditingController();
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();

  @override
  initState() {
    languageController = TextEditingController(text: widget.language);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: height * 0.1,
              width: width * 0.9,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        CupertinoIcons.arrow_left_circle,
                        color: Palette.primaryColor,
                        size: width * (0.02),
                      )),
                  Text(
                    'Edit Language',
                    style: GoogleFonts.philosopher(
                        color: Palette.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.015),
                  ),
                  if (ref.watch(readProvider) == true)
                    ElevatedButton(
                      onPressed: () async {
                        bool proceed =
                            await alert(context, 'Do You Want To Edit?');
                        if (proceed) {
                          ref
                              .watch(readProvider.notifier)
                              .update((state) => false);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(width * 0.15, height * 0.08),
                        backgroundColor: Palette.primaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(height * 0.02),
                            side:
                                const BorderSide(color: Palette.primaryColor)),
                      ),
                      child: Text(
                        'Edit',
                        style: TextStyle(
                            fontSize: width * 0.0125,
                            fontWeight: FontWeight.bold,
                            color: Palette.white),
                      ),
                    )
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
                  width: width * (0.3),
                  child: TextFormField(
                    readOnly: ref.read(readProvider),
                    controller: languageController,
                    keyboardType: TextInputType.name,
                    focusNode: f1,
                    cursorColor: Palette.primaryColor,
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(f2);
                    },
                    style: const TextStyle(color: Palette.primaryColor),
                    decoration: InputDecoration(
                      labelText: 'Language',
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
                if (ref.watch(readProvider) == false)
                  SizedBox(
                    width: width * 0.3,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            languageController.text = widget.language;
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
                                  if (languageController.text ==
                                      widget.language) {
                                    showSnackBarOfFailure(
                                        context, ' Edit The Language');
                                  } else if (languageController.text.trim() ==
                                      widget.language) {
                                    return showSnackBarOfFailure(
                                        context, "Please Enter The Language");
                                  } else if (data.language.contains(
                                      languageController.text.trim())) {
                                    return showSnackBarOfFailure(context,
                                        "${languageController.text.trim()} is also added");
                                  } else {
                                    var proceed = await alert(context,
                                        "Do You Want To Edit ${languageController.text.trim()} Language");
                                    if (proceed) {
                                      // List<String> items = List.from(.removeAt(widget.language.first);
                                      List<String> lang =
                                          List.from(data.language);
                                      lang.remove(widget.language);

                                      lang.add(languageController.text
                                          .trim()
                                          .toUpperCase());
                                      data.reference
                                          .update(data
                                              .copyWith(language: lang)
                                              .toJson())
                                          .then(
                                        (value) {
                                          Navigator.pop(context);
                                          languageController.text =
                                              widget.language;
                                          return showSnackBarOfSuccess(context,
                                              "Language Edited Successful");
                                        },
                                      );
                                    }
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  minimumSize:
                                      Size(width * 0.14, height * 0.08),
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
            )
          ],
        ),
      ),
    );
  }
}
