import 'dart:developer' as dev;
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/features/plan/controller/plan_controller.dart';
import 'package:hello_talk_admin/models/plan_model.dart';
import 'package:intl/intl.dart';

import '../../../core/commens/palette.dart';
import '../../../main.dart';
import 'edit_plan.dart';

class PlanList extends ConsumerStatefulWidget {
  const PlanList({super.key});

  @override
  ConsumerState<PlanList> createState() => _PlanListState();
}

class _PlanListState extends ConsumerState<PlanList> {
  final selectActiveProvider = StateProvider<String>((ref) => "Active");
  TextEditingController searchController = TextEditingController();
  final searchPlanProvider = StateProvider<String>((ref) => '');
  bool reorder = false;
  List<QueryDocumentSnapshot<Object?>> _items = [];

  @override
  Widget build(BuildContext context) {
    final bool isMobile = width < 900;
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
                  'Plan List',
                  style: GoogleFonts.philosopher(
                      color: Palette.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.015),
                ),
              ],
            ),
          ),
          Container(
            height: height * 0.07,
            width: isMobile ? width * 0.9 : width * 0.35,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(height * 0.05),
                border: Border.all(color: Palette.primaryColor)),
            child: TextFormField(
              controller: searchController,
              cursorColor: Palette.primaryColor,
              style: const TextStyle(color: Palette.black),
              onChanged: (value) {
                ref
                    .read(searchPlanProvider.notifier)
                    .update((state) => value.trim());
              },
              decoration: InputDecoration(
                  suffixIconConstraints: BoxConstraints(
                    maxHeight: height * 0.2,
                  ),
                  suffixIcon:
                      //  searchController.text.trim().isNotEmpty
                      //     ?
                      IconButton(
                          onPressed: () {
                            if (searchController.text.trim().isNotEmpty) {
                              ref.watch(searchPlanProvider.notifier).update(
                                    (state) => "",
                                  );
                              searchController.clear();
                            }
                          },
                          icon: const Icon(
                            Icons.clear,
                            color: Colors.red,
                          )),
                  border: InputBorder.none,
                  hintText: 'Search "Plan Name"',
                  hintStyle: TextStyle(
                      fontSize: isMobile ? 14 : width * (0.012),
                      color: Palette.primaryColor),
                  contentPadding: EdgeInsets.only(
                    top: height * 0.01,
                    left: width * 0.017,
                    right: width * 0.017,
                    // bottom: height * 0.02
                  )),
            ),
          ),
          SizedBox(
            height: height * 0.025,
          ),
          Padding(
            padding: EdgeInsets.only(left: width * 0.03, right: width * 0.03),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Consumer(
                  builder: (context, ref00, child) {
                    var active = ref.watch(selectActiveProvider);
                    return Container(
                      width: isMobile ? width * 0.4 : width * 0.2,
                      height: height * 0.06,
                      decoration: BoxDecoration(
                        color: Palette.primaryColor,
                        borderRadius: BorderRadius.circular(height * 0.02),
                        boxShadow: [
                          BoxShadow(
                              blurRadius: height * 0.01,
                              blurStyle: BlurStyle.outer)
                        ],
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton2(
                          menuItemStyleData: const MenuItemStyleData(
                              overlayColor:
                                  WidgetStatePropertyAll(Palette.primaryColor)),
                          style: TextStyle(
                              fontSize: isMobile ? 14 : width * 0.01,
                              color: Palette.white,
                              fontWeight: FontWeight.bold),
                          iconStyleData: const IconStyleData(
                              iconEnabledColor: Palette.white,
                              iconDisabledColor: Colors.black),
                          value: active,
                          buttonStyleData: ButtonStyleData(
                              padding: EdgeInsets.all(isMobile ? 8 : width * 0.008),
                              overlayColor: const WidgetStatePropertyAll(
                                  Colors.transparent)),
                          dropdownStyleData: DropdownStyleData(
                              decoration: BoxDecoration(
                                  color: Palette.primaryColor,
                                  borderRadius:
                                      BorderRadius.circular(height * 0.02))),
                          onChanged: (newValue) {
                            ref
                                .read(selectActiveProvider.notifier)
                                .update((state) => newValue!);
                          },
                          items: <String>[
                            'Active',
                            'Inactive',
                            // 'Waiting',
                            // 'Rejected',
                          ].map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: TextStyle(fontSize: isMobile ? 12 : width * 0.011),
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    );
                  },
                ),
                if (!reorder && ref.watch(selectActiveProvider) == 'Active')
                  ElevatedButton(
                      onPressed: () {
                        reorder = true;
                        setState(() {});
                      },
                      child: const Text("Reorder")),
                if (reorder && ref.watch(selectActiveProvider) == 'Active')
                  ElevatedButton(
                      onPressed: () {
                        reorder = false;
                        setState(() {});
                      },
                      child: const Text("cancel"))
              ],
            ),
          ),
          SizedBox(
            height: height * 0.04,
          ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.start,
          //   children: [
          //     SizedBox(
          //       width: width * 0.03,
          //     ),
          //     Consumer(builder: (context, ref, child) {
          //       String active = ref.watch(selectActiveProvider);

          //       return Container(
          //         width: width * 0.2,
          //         height: height * 0.06,
          //         decoration: BoxDecoration(
          //             border: Border.all(color: Palette.primaryColor)),
          //         child: DropdownButtonHideUnderline(
          //             child: DropdownButton2(
          //           value: active,
          //           items: <String>[
          //             'Active',
          //             'Inactive',
          //           ].map<DropdownMenuItem<String>>((String value) {
          //             return DropdownMenuItem<String>(
          //               value: value,
          //               child: Text(
          //                 value,
          //                 style: TextStyle(fontSize: width * 0.011),
          //                 overflow: TextOverflow.ellipsis,
          //               ),
          //             );
          //           }).toList(),
          //           onChanged: (value) {
          //             ref
          //                 .read(selectActiveProvider.notifier)
          //                 .update((state) => value!);
          //           },
          //         )),
          //       );
          //     }),
          //   ],
          // ),
          // SizedBox(
          //   height: height * 0.04,
          // ),

          reorder
              ? Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                          left: width * 0.03, right: width * 0.03),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(0, 15, 0, 15),
                        color: Palette.primaryColor,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    "SlNo",
                                    style: TextStyle(color: Palette.white),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    "PlanId",
                                    style: TextStyle(color: Palette.white),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    "AppName",
                                    style: TextStyle(color: Palette.white),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    "Platform",
                                    style: TextStyle(color: Palette.white),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    "Plan Name",
                                    style: TextStyle(color: Palette.white),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    "Amount",
                                    style: TextStyle(color: Palette.white),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    "Coins",
                                    style: TextStyle(color: Palette.white),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height * 0.7,
                      child: Padding(
                        padding: EdgeInsets.only(
                            left: width * 0.03, right: width * 0.03),
                        child: ReorderableListView(
                          onReorder: (oldIndex, newIndex) {
                            setState(() {
                              if (newIndex > oldIndex) {
                                newIndex -= 1;
                              }
                              final item = _items.removeAt(oldIndex);
                              _items.insert(newIndex, item);
                            });

                            log("oldIndex $oldIndex");
                            log("newIndex $newIndex");

                            // _items[oldIndex]
                            //     .reference
                            //     .update({"slNumber": newIndex});

                            // _items[newIndex]
                            //     .reference
                            //     .update({"slNumber": oldIndex + 1});
                          },
                          padding: EdgeInsets.zero,
                          children: List.generate(
                            _items.length,
                            (index) {
                              final item =
                                  _items[index].data() as Map<String, dynamic>;
                              return ListTile(
                                tileColor: index.isOdd
                                    ? Colors.grey[100]
                                    : Colors.blueGrey[50],
                                contentPadding: EdgeInsets.zero,
                                key: ValueKey(_items[index]),
                                title: Builder(builder: (context) {
                                  return Container(
                                    padding:
                                        const EdgeInsets.fromLTRB(0, 0, 0, 0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Text((index + 1).toString()),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Text((item["id"]).toString()),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Text(
                                                  (item["appName"]).toString()),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Text(
                                                  "${item['android'] == true ? "Android" : ""}${item['android'] == true && item['ios'] == true ? " / " : ""}${item['ios'] == true ? "IOS" : ""}"),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Text((item["name"]).toString()),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Text((item["amount"]).toString()),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Text((item["coins"]).toString()),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          left: width * 0.03, right: width * 0.03),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(width * 0.11, height * 0.06),
                              backgroundColor: Palette.primaryColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(height * 0.02),
                                  side: const BorderSide(color: Palette.white)),
                            ),
                            onPressed: () {
                              for (int i = 0; i < _items.length; i++) {
                                _items[i].reference.update({"slNumber": i});
                              }
                              _items.clear();
                              reorder = false;
                              setState(() {});
                            },
                            child: const Text(
                              "Update",
                              style: TextStyle(color: Palette.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: height * 0.05,
                    ),
                  ],
                )
              : Consumer(builder: (context, ref, child) {
                  var data = ref.watch(selectActiveProvider) == 'Active'
                      ? ref.watch(
                          getActivePlanProvider(ref.watch(searchPlanProvider)))
                      : ref.watch(getInactivePlanProvider(
                          ref.watch(searchPlanProvider)));

                  return data.when(
                    data: (data) {
                      _items = [];
                      dev.log('data ${data.docs.length}');
                      if (data.docs.isEmpty) {
                        return const Text("No Data");
                      }
                      for (var a in data.docs) {
                        _items.add(a);
                      }
                      return Scrollbar(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: SizedBox(
                            width: isMobile ? 1200 : width * 0.8,
                            child: PaginatedDataTable(
                                showEmptyRows: false,
                                rowsPerPage:
                                    data.docs.length <= 10 ? data.docs.length : 10,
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
                                      "Plan Id",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Palette.white),
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "Created Date",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Palette.white),
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "AppName",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Palette.white),
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "Platform",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Palette.white),
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "Plan Name",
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
                                      "Amount",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Palette.white),
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "Action",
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
                                  )
                                ],
                                source: PlanRow(
                                    context: context,
                                    ref: ref,
                                    plan: data,
                                    active: ref.watch(selectActiveProvider) ==
                                        'Active')),
                          ),
                        ),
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

class PlanRow extends DataTableSource {
  QuerySnapshot plan;
  final BuildContext context;
  final WidgetRef ref;
  final bool active;
  PlanRow(
      {required this.context,
      required this.ref,
      required this.plan,
      required this.active});

  @override
  DataRow? getRow(int index) {
    PlanModel planModel =
        PlanModel.fromJson(plan.docs[index].data() as Map<String, dynamic>);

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
            planModel.id,
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            DateFormat('dd/MM/yyyy').format(planModel.createdDate),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            planModel.appName.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            "${planModel.android == true ? "Android" : ""}${planModel.android == true && planModel.ios == true ? " / " : ""}${planModel.ios == true ? "IOS" : ""}",
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            planModel.name.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            planModel.coins.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(
            planModel.offerAmount <= 0
                ? Text(
                    planModel.amount.toString(),
                    style: const TextStyle(
                      color: Palette.black,
                    ),
                  )
                : RichText(
                    text: TextSpan(
                    children: [
                      TextSpan(
                        text: planModel.amount.toString(),
                        style: const TextStyle(
                          color: Palette.black,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const TextSpan(text: '  '),
                      TextSpan(
                        text: planModel.offerAmount > 0
                            ? planModel.offerAmount.toString()
                            : '',
                        style: const TextStyle(
                          color: Palette.black,
                        ),
                      ),
                    ],
                  )),
          ),
          DataCell(ElevatedButton(
            onPressed: () async {
              if (active) {
                bool proceed = await alert(
                    context, 'Dou you want to Inactivate this plan?');
                if (proceed) {
                  planModel.reference
                      .update(planModel.copyWith(delete: true).toJson());
                }
              } else {
                bool proceed =
                    await alert(context, 'Dou you want to Activate this plan?');
                if (proceed) {
                  planModel.reference
                      .update(planModel.copyWith(delete: false).toJson());
                }
              }
            },
            child: Text(active ? "Inactive" : "Active"),
          )),
          DataCell(ElevatedButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditPlan(
                      planModel: planModel,
                    ),
                  ));
            },
            child: const Text("Edit"),
          )),
        ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  // TODO: implement rowCount
  int get rowCount => plan.docs.length;

  @override
  // TODO: implement selectedRowCount
  int get selectedRowCount => 0;
}