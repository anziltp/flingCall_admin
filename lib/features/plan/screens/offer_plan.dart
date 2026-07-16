import 'dart:developer' as dev;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/models/offer_model.dart';
import 'package:intl/intl.dart';

import '../../../core/commens/palette.dart';
import '../../../main.dart';
import '../controller/offer_controller.dart';
import 'add_offer.dart';

class OfferPlanScreen extends ConsumerStatefulWidget {
  const OfferPlanScreen({super.key});

  @override
  ConsumerState<OfferPlanScreen> createState() => _OfferPlanScreenState();
}

class _OfferPlanScreenState extends ConsumerState<OfferPlanScreen> {
  final selectActiveProvider = StateProvider<String>((ref) => "Active");
  TextEditingController searchController = TextEditingController();
  final searchOfferProvider = StateProvider<String>((ref) => '');

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: height * 0.1,
            width: width * 0.8,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Offer List',
                  style: GoogleFonts.philosopher(
                      color: Palette.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.015),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Palette.primaryColor,
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          contentPadding: EdgeInsets.zero,
                          content: SizedBox(
                            width: width * 0.5,
                            height: height * 0.8,
                            child: const AddOffer(),
                          ),
                        );
                      },
                    );
                  },
                  child: const Text('Add Offer',
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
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
                            'Active',
                            'Inactive',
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
              ],
            ),
          ),
          SizedBox(height: height * 0.04),
          Consumer(builder: (context, ref, child) {
            var data = ref.watch(selectActiveProvider) == 'Active'
                ? ref.watch(
                    getActiveOfferProvider(ref.watch(searchOfferProvider)))
                : ref.watch(
                    getInactiveOfferProvider(ref.watch(searchOfferProvider)));

            return data.when(
              data: (data) {
                if (data.docs.isEmpty) {
                  return const Text("No Data");
                }
                return SizedBox(
                  width: width * 0.8,
                  child: PaginatedDataTable(
                    showEmptyRows: false,
                    rowsPerPage: data.docs.length <= 10 ? data.docs.length : 10,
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
                          "Title",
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
                          "Coin",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Start Date",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "End Date",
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
                    ],
                    source: OfferRow(
                      context: context,
                      ref: ref,
                      offerDocs: data.docs,
                      active: ref.watch(selectActiveProvider) == 'Active',
                    ),
                  ),
                );
              },
              error: (error, stackTrace) {
                dev.log(error.toString());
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

class OfferRow extends DataTableSource {
  final List<QueryDocumentSnapshot<Object?>> offerDocs;
  final BuildContext context;
  final WidgetRef ref;
  final bool active;

  OfferRow({
    required this.context,
    required this.ref,
    required this.offerDocs,
    required this.active,
  });

  @override
  DataRow? getRow(int index) {
    OfferModel offerModel =
        OfferModel.fromJson(offerDocs[index].data() as Map<String, dynamic>);

    return DataRow(
      color: index.isOdd
          ? WidgetStateProperty.all(Colors.grey[50]!.withValues(alpha: 0.9))
          : WidgetStateProperty.all(
              Colors.blueGrey[50]!.withValues(alpha: 0.9)),
      cells: [
        DataCell(
            Text("${index + 1}", style: const TextStyle(color: Palette.black))),
        DataCell(Text(offerModel.title,
            style: const TextStyle(color: Palette.black))),
        DataCell(Text(offerModel.amount.toString(),
            style: const TextStyle(color: Palette.black))),
        DataCell(Text(offerModel.coin.toString(),
            style: const TextStyle(color: Palette.black))),
        DataCell(Text(DateFormat('dd/MM/yyyy').format(offerModel.startdate),
            style: const TextStyle(color: Palette.black))),
        DataCell(Text(DateFormat('dd/MM/yyyy').format(offerModel.enddate),
            style: const TextStyle(color: Palette.black))),
        DataCell(ElevatedButton(
          onPressed: () async {
            if (active) {
              bool proceed =
                  await alert(context, 'Do you want to Inactivate this offer?');
              if (proceed) {
                offerModel.refernce
                    .update(offerModel.copyWith(delete: true).toJson());
              }
            } else {
              bool proceed =
                  await alert(context, 'Do you want to Activate this offer?');
              if (proceed) {
                offerModel.refernce
                    .update(offerModel.copyWith(delete: false).toJson());
              }
            }
          },
          child: Text(active ? "Inactive" : "Active"),
        )),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => offerDocs.length;

  @override
  int get selectedRowCount => 0;
}
