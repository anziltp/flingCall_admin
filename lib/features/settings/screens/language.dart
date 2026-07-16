import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/features/settings/controller/settings_controller.dart';
import 'package:hello_talk_admin/main.dart';

import '../../../models/setting_model.dart';
import 'edit_lang_list.dart';

class AddLanguage extends StatefulWidget {
  const AddLanguage({super.key});

  @override
  State<AddLanguage> createState() => _AddLanguageState();
}

class _AddLanguageState extends State<AddLanguage> {
  TextEditingController languageController = TextEditingController();
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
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
                  'Add Language',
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
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                width: width * (0.3),
                child: TextFormField(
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
                      borderSide: const BorderSide(color: Palette.primaryColor),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(width * 0.01),
                      borderSide: const BorderSide(color: Palette.primaryColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.01),
                        borderSide:
                            const BorderSide(color: Palette.primaryColor)),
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
                        languageController.clear();
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(width * 0.14, height * 0.08),
                        backgroundColor: Palette.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(height * 0.02),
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
                              if (languageController.text.trim().isEmpty) {
                                return showSnackBarOfFailure(
                                    context, "Please Enter The Language");
                              } else if (data.language
                                  .contains(languageController.text.trim())) {
                                return showSnackBarOfFailure(context,
                                    "${languageController.text.trim()} is also added");
                              } else {
                                var proceed = await alert(context,
                                    "Do you want to add ${languageController.text.trim()} Language?");
                                if (proceed) {
                                  List<String> lang = List.from(data.language);
                                  lang.add(languageController.text
                                      .trim()
                                      .toUpperCase());
                                  data.reference
                                      .update(data
                                          .copyWith(language: lang)
                                          .toJson())
                                      .then(
                                    (value) {
                                      languageController.clear();
                                      return showSnackBarOfSuccess(
                                          context, "Language Added Successfully");
                                    },
                                  );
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
                              'Add',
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
          ),
          SizedBox(
            height: height * 0.05,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: width * 0.03,
              ),
              Text(
                "Language List",
                style: GoogleFonts.philosopher(
                    color: Palette.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: width * 0.015),
              ),
            ],
          ),
          SizedBox(
            height: height * 0.04,
          ),
          SizedBox(
            height: height * 0.04,
          ),
          Consumer(builder: (context, ref, child) {
            var data = ref.watch(getSettingsProvider);

            return data.when(
              data: (data) {
                List<String> items = List.from(data.language);
                if (items.isEmpty) {
                  return const Text("No Data");
                }
                return SizedBox(
                  width: width * 0.8,
                  child: PaginatedDataTable(
                      showEmptyRows: false,
                      rowsPerPage: items.length <= 10 ? items.length : 10,
                      headingRowColor:
                          WidgetStateProperty.all(Palette.primaryColor),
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
                            "Language",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Edit",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Delete",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                      ],
                      source: LngRow(
                        context: context,
                        ref: ref,
                        lang: data,
                      )),
                );
              },
              error: (error, stackTrace) {
                print(error.toString());
                return const SizedBox();
              },
              loading: () => const SizedBox(),
            );
          })
        ],
      ),
    );
  }
}

class LngRow extends DataTableSource {
  SettingsModel lang;
  final BuildContext context;
  final WidgetRef ref;

  LngRow({
    required this.context,
    required this.ref,
    required this.lang,
  });

  @override
  DataRow? getRow(int index) {
    List<String> items = List.from(lang.language);

    return DataRow(
        color: index.isOdd
            ? WidgetStateProperty.all(
                Colors.grey[50]!.withOpacity(0.9),
              )
            : WidgetStateProperty.all(
                Colors.blueGrey[50]!.withOpacity(0.9),
              ),
        cells: [
          DataCell(Text(
            "${index + 1}",
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            items[index],
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(ElevatedButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditLanguage(
                      language: items[index],
                    ),
                  ));
            },
            child: const Text("Edit"),
          )),
          DataCell(ElevatedButton(
            onPressed: () async {
              bool proceed =
                  await alert(context, 'Do you want to delete this language?');
              if (proceed) {
                print("@@@@@@@@@@@@@@@@@");
                print(items);
                List<String> newItems = List.from(items)..removeAt(index);
                SettingsModel set = lang.copyWith(language: newItems);
                lang.reference.update(set.toJson());
                print(newItems);
              }
            },
            child: const Text("Delete"),
          )),
        ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  // TODO: implement rowCount
  int get rowCount => lang.language.length;

  @override
  // TODO: implement selectedRowCount
  int get selectedRowCount => 0;
}
