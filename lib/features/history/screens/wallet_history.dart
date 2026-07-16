import 'dart:convert';
import 'dart:developer';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/features/auth/controller/auth_controller.dart';
import 'package:hello_talk_admin/features/history/controller/wallet_controller.dart';
import 'package:hello_talk_admin/features/history/screens/pdf.dart';
import 'package:hello_talk_admin/features/users/controller/user_controller.dart';
import 'package:hello_talk_admin/main.dart';
import 'package:hello_talk_admin/models/coin_wallet_model.dart';
import 'package:intl/intl.dart';

class WalletHistory extends ConsumerStatefulWidget {
  const WalletHistory({super.key});

  @override
  ConsumerState<WalletHistory> createState() => _WalletHistoryState();
}

class _WalletHistoryState extends ConsumerState<WalletHistory> {
  DateTime? fromDate;
  DateTime? toDate;

  DateTime now = DateTime.now();

  Future<void> selectFromDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: fromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      log("nulll");
      fromDate =
          DateTime(pickedDate.year, pickedDate.month, pickedDate.day, 0, 0, 0);

      if (toDate != null &&
          (fromDate!.year > toDate!.year ||
              fromDate!.month > toDate!.month ||
              fromDate!.day > toDate!.day)) {
        log("from");
        toDate = DateTime(
            fromDate!.year, fromDate!.month, fromDate!.day, 23, 59, 59);
      }
      log("aaaaaaaaaaa");
      log(fromDate.toString());
      log("aaaaaaaaaaa");
      if (mounted) {
        setState(() {});
      }
    } else {}
  }

  Future<void> selectTodDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: toDate,
      firstDate: fromDate!,
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (pickedDate != null && pickedDate != toDate) {
      setState(() {
        toDate = DateTime(
            pickedDate.year, pickedDate.month, pickedDate.day, 23, 59, 59);
        if (fromDate!.day > toDate!.day) {
          log("from");
        }
      });
    }
  }

  final selectActiveProvider = StateProvider<String>((ref) => "Purchased");
  TextEditingController searchController = TextEditingController();
  final searchUserProvider = StateProvider<String>((ref) => '');
  @override
  initState() {
    fromDate = DateTime(now.year, now.month, now.day, 0, 0, 0);
    toDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
    super.initState();
  }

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
                  'Wallet History',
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
            width: width * 0.35,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(height * 0.05),
                border: Border.all(color: Palette.primaryColor)),
            child: TextFormField(
              controller: searchController,
              cursorColor: Palette.primaryColor,
              style: const TextStyle(color: Palette.black),
              onChanged: (value) {
                ref
                    .read(searchUserProvider.notifier)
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
                              ref.watch(searchUserProvider.notifier).update(
                                    (state) => "",
                                  );
                            }
                          },
                          icon: const Icon(
                            Icons.clear,
                            color: Colors.red,
                          )),
                  border: InputBorder.none,
                  hintText: 'Search "User Name"',
                  hintStyle: TextStyle(
                      fontSize: width * (0.012), color: Palette.primaryColor),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: width * 0.03),
                child: Consumer(
                  builder: (context, ref00, child) {
                    var active = ref.watch(selectActiveProvider);
                    return Container(
                      width: width * 0.2,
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
                              fontSize: width * 0.01,
                              color: Palette.white,
                              fontWeight: FontWeight.bold),
                          iconStyleData: const IconStyleData(
                              iconEnabledColor: Palette.white,
                              iconDisabledColor: Colors.black),
                          value: active,
                          buttonStyleData: ButtonStyleData(
                              padding: EdgeInsets.all(width * 0.008),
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
                            'Purchased',
                            'Deducted',
                            'Bonus',
                            // 'Waiting',
                            // 'Rejected',
                          ].map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: TextStyle(fontSize: width * 0.011),
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                width: width * 0.02,
              ),
              GestureDetector(
                onTap: () {
                  selectFromDate(context);
                },
                child: Container(
                  width: width * 0.1,
                  padding: fromDate != null
                      ? EdgeInsets.only(
                          top: height * 0.002, bottom: height * 0.002)
                      : EdgeInsets.only(
                          top: height * 0.015, bottom: height * 0.015),
                  decoration: BoxDecoration(
                    color: Palette.primaryColor,
                    borderRadius: BorderRadius.circular(height * 0.02),
                    boxShadow: [
                      BoxShadow(
                          blurRadius: height * 0.01, blurStyle: BlurStyle.outer)
                    ],
                  ),
                  child: fromDate == null
                      ? const Center(
                          child: Text(
                            "Select From Date",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        )
                      : Column(
                          children: [
                            const Text(
                              "From Date",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Palette.white),
                            ),
                            Text(DateFormat('dd-MM-yy').format(fromDate!),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white))
                            // Text(fromDate.toLocal().toString().split(' ')[0],style: const TextStyle(
                            //     fontWeight: FontWeight.bold,
                            //     color: Palette.whiteColor),),
                          ],
                        ),
                ),
              ),
              SizedBox(
                width: width * 0.02,
              ),
              GestureDetector(
                onTap: () {
                  // if (fromDate != null) {
                  selectTodDate(context);
                  // }
                },
                child: Container(
                  width: width * 0.1,
                  padding: toDate != null
                      ? EdgeInsets.only(
                          top: height * 0.002, bottom: height * 0.002)
                      : EdgeInsets.only(
                          top: height * 0.015, bottom: height * 0.015),
                  decoration: BoxDecoration(
                    color: Palette.primaryColor,
                    borderRadius: BorderRadius.circular(height * 0.02),
                    boxShadow: [
                      BoxShadow(
                          blurRadius: height * 0.01, blurStyle: BlurStyle.outer)
                    ],
                  ),
                  child: toDate == null
                      ? const Center(
                          child: Text(
                            "Select To Date",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        )
                      : Column(
                          children: [
                            const Text(
                              "To Date",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Palette.white),
                            ),
                            Text(DateFormat('dd-MM-yy').format(toDate!),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white))
                            // Text(toDate.toLocal().toString().split(' ')[0],style: const TextStyle(
                            //     fontWeight: FontWeight.bold,
                            //     color: Palette.whiteColor),),
                          ],
                        ),
                ),
              ),
              SizedBox(
                width: width * 0.02,
              ),
              if (fromDate != null && toDate != null)
                GestureDetector(
                  onTap: () {
                    fromDate = null;
                    toDate = null;
                    setState(() {});
                  },
                  child: Container(
                      padding: EdgeInsets.fromLTRB(width * 0.01, height * 0.015,
                          width * 0.01, height * 0.015),
                      decoration: BoxDecoration(
                        color: Palette.primaryColor,
                        borderRadius: BorderRadius.circular(height * 0.02),
                        boxShadow: [
                          BoxShadow(
                              blurRadius: height * 0.01,
                              blurStyle: BlurStyle.outer)
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          "Clear",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      )),
                ),
            ],
          ),
          if (ref.watch(selectActiveProvider) == "Purchased" &&
              ref.watch(adminProvider)!.role == 'Super Admin')
            Column(
              children: [
                SizedBox(
                  height: height * 0.04,
                ),
                Row(
                  children: [
                    Consumer(
                      builder: (context, ref, child) {
                        Map dates = {
                          "startDate": fromDate?.toIso8601String(),
                          "endDate": toDate?.toIso8601String(),
                        };
                        var data = ref
                            .watch(getTotalAmountProvider(jsonEncode(dates)));
                        return data.when(
                          data: (data) {
                            log('total amount :$data');
                            return Container(
                              width: width * 0.2,
                              height: height * 0.23,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Palette.primaryColor,
                              ),
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(
                                    width * 0.012, 0, width * 0.012, 0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          'PayGic Payments',
                                          style: GoogleFonts.philosopher(
                                              fontSize: width * 0.013,
                                              color: Palette.white),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: height * 0.05,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          data.toString(),
                                          style: GoogleFonts.philosopher(
                                              fontSize: width * 0.015,
                                              color: Palette.white),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                          error: (error, stackTrace) {
                            log("error in get amount");
                            return const SizedBox();
                          },
                          loading: () => const SizedBox(),
                        );
                      },
                    ),
                    Consumer(
                      builder: (context, ref, child) {
                        Map dates = {
                          "startDate": fromDate?.toIso8601String(),
                          "endDate": toDate?.toIso8601String(),
                        };
                        var data = ref.watch(
                            getCashFreeTotalAmountProvider(jsonEncode(dates)));
                        return data.when(
                          data: (data1) {
                            log('total amount 1:$data1');
                            return Container(
                              width: width * 0.2,
                              height: height * 0.23,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Palette.primaryColor,
                              ),
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(
                                    width * 0.012, 0, width * 0.012, 0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          'CashFree Payments',
                                          style: GoogleFonts.philosopher(
                                              fontSize: width * 0.013,
                                              color: Palette.white),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: height * 0.05,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          data1.toString(),
                                          style: GoogleFonts.philosopher(
                                              fontSize: width * 0.015,
                                              color: Palette.white),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                          error: (error, stackTrace) {
                            log("error in get amount");
                            return const SizedBox();
                          },
                          loading: () => const SizedBox(),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          SizedBox(
            height: height * 0.04,
          ),
          Consumer(builder: (context, ref, child) {
            Map<String, dynamic> mapData = {
              "search": ref.watch(searchUserProvider),
              "endDate": toDate?.toIso8601String(),
              "startDat": fromDate?.toIso8601String(),
              "status": ref.watch(selectActiveProvider) == "Purchased"
                  ? 0
                  : ref.read(selectActiveProvider) == "Deducted"
                      ? 1
                      : 2
            };
            var data = ref.watch(getWalletHistoryProvider(jsonEncode(mapData)));

            return data.when(
              data: (data) {
                log('data ${data.docs.length}');
                if (data.docs.isEmpty) {
                  return const Text("No Data");
                }
                return SizedBox(
                  width: width * 0.8,
                  child: PaginatedDataTable(
                      showEmptyRows: false,
                      rowsPerPage:
                          data.docs.length <= 10 ? data.docs.length : 10,
                      headingRowColor:
                          WidgetStateProperty.all(Palette.primaryColor),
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
                        const DataColumn(
                          label: Text(
                            "Coin",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                        const DataColumn(
                          label: Text(
                            "User Id",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                        const DataColumn(
                          label: Text(
                            "User Name",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                        if (ref.watch(selectActiveProvider) == "Purchased")
                          const DataColumn(
                            label: Text(
                              "Invoice",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Palette.white),
                            ),
                          )
                      ],
                      source: ref.watch(selectActiveProvider) == "Purchased"
                          ? PurchaseWalletHistoryRow(
                              context: context,
                              ref: ref,
                              plan: data,
                              active:
                                  ref.watch(selectActiveProvider) == 'Active')
                          : WalletHistoryRow(
                              context: context,
                              ref: ref,
                              plan: data,
                              active:
                                  ref.watch(selectActiveProvider) == 'Active')),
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

class WalletHistoryRow extends DataTableSource {
  QuerySnapshot plan;
  final BuildContext context;
  final WidgetRef ref;
  final bool active;
  WalletHistoryRow(
      {required this.context,
      required this.ref,
      required this.plan,
      required this.active});

  @override
  DataRow? getRow(int index) {
    CoinWallet coinWalletModel =
        CoinWallet.fromJson(plan.docs[index].data() as Map<String, dynamic>);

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
            DateFormat('dd/MM/yy hh:mm aa').format(coinWalletModel.createdDate),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            coinWalletModel.narration.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            coinWalletModel.coin.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            coinWalletModel.userId.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Consumer(builder: (context, ref, _) {
            var data = ref.watch(getUserDataProvider(coinWalletModel.userId));
            return data.when(
              data: (data) {
                return Text(
                  data?.nickName ?? "No Name",
                  style: const TextStyle(color: Palette.black),
                );
              },
              error: (error, stackTrace) {
                log('1 error in user name $error ${coinWalletModel.userId}');
                return const Text(
                  "User Deleted",
                  style: TextStyle(color: Palette.red),
                );
              },
              loading: () => AnimatedTextKit(
                animatedTexts: [
                  TypewriterAnimatedText(
                    'Fetching...',
                    speed: const Duration(milliseconds: 200),
                  ),
                ],
                totalRepeatCount: 3,
                pause: const Duration(milliseconds: 1000),
                displayFullTextOnTap: true,
                stopPauseOnTap: true,
              ),
            );
          })),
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

class PurchaseWalletHistoryRow extends DataTableSource {
  QuerySnapshot plan;
  final BuildContext context;
  final WidgetRef ref;
  final bool active;
  PurchaseWalletHistoryRow(
      {required this.context,
      required this.ref,
      required this.plan,
      required this.active});

  @override
  DataRow? getRow(int index) {
    CoinWallet coinWalletModel =
        CoinWallet.fromJson(plan.docs[index].data() as Map<String, dynamic>);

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
            DateFormat('dd/MM/yy hh:mm aa').format(coinWalletModel.createdDate),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            coinWalletModel.narration.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            coinWalletModel.coin.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            coinWalletModel.userId.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Consumer(builder: (context, ref, _) {
            var data = ref.watch(getUserDataProvider(coinWalletModel.userId));
            return data.when(
              data: (data) {
                if (data?.nickName == null) {
                  return const Text(
                    "User Deleted",
                    style: TextStyle(color: Palette.red),
                  );
                } else {
                  return Text(
                    (data?.nickName ?? '').isEmpty ? "No Name" : data!.nickName,
                    style: const TextStyle(color: Palette.black),
                  );
                }
              },
              error: (error, stackTrace) {
                log('2 error in user name $error ${coinWalletModel.userId}');
                return const Text(
                  "User Deleted",
                  style: TextStyle(color: Palette.red),
                );
              },
              loading: () => AnimatedTextKit(
                animatedTexts: [
                  TypewriterAnimatedText(
                    'Fetching...',
                    speed: const Duration(milliseconds: 200),
                  ),
                ],
                totalRepeatCount: 3,
                pause: const Duration(milliseconds: 1000),
                displayFullTextOnTap: true,
                stopPauseOnTap: true,
              ),
            );
          })),
          if (coinWalletModel.status == 0)
            DataCell(Consumer(builder: (context, ref, _) {
              var data = ref.watch(getUserDataProvider(coinWalletModel.userId));
              return data.when(
                data: (data) {
                  if (data == null) {
                    return const Text(
                      "User Deleted",
                      style: TextStyle(color: Palette.red),
                    );
                  } else {
                    return IconButton(
                      onPressed: () {
                        printDoc(orderData: coinWalletModel, userData: data);
                      },
                      icon: const Icon(Icons.picture_as_pdf),
                    );
                  }
                },
                error: (error, stackTrace) {
                  log('error in pdf $error');
                  return const Text(
                    "User Deleted",
                    style: TextStyle(color: Palette.red),
                  );
                },
                loading: () => const SizedBox(),
              );
            })),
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
