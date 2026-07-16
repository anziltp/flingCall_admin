import 'dart:convert';
import 'dart:developer';
import 'dart:html' as html;
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/features/history/controller/wallet_controller.dart';
import 'package:hello_talk_admin/main.dart';
import 'package:hello_talk_admin/models/pay_out_model.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

class PayOutHistory extends StatefulWidget {
  const PayOutHistory({super.key});

  @override
  State<PayOutHistory> createState() => _PayOutHistoryState();
}

class _PayOutHistoryState extends State<PayOutHistory> {
  DateTime? fromDate;
  DateTime? toDate;

  DateTime now = DateTime.now();
  Future<void> selectTodDate(BuildContext context) async {
    final List<DateTime>? dates = await showMonthRangePicker(
      context: context,
      firstDate: DateTime(2024, 1, 1),
      rangeList: true,
    );

    if (dates != null && dates.isNotEmpty) {
      // First selected month
      final DateTime startMonth = dates.first;
      // Last selected month
      final DateTime endMonth = dates.last;

      setState(() {
        // From first day of first selected month
        fromDate = DateTime(startMonth.year, startMonth.month, 1);

        // To last day of last selected month
        toDate = DateTime(endMonth.year, endMonth.month + 1, 0, 23, 59, 59);
        // (month+1, day=0 gives last day of previous month)
      });

      print("From Date: $fromDate");
      print("To Date: $toDate");
    }
  }

  @override
  initState() {
    fromDate = DateTime(now.year, now.month, 1);
    toDate = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.02),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'PayOut History',
                style: GoogleFonts.philosopher(
                    color: Palette.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: width < 900 ? 22 : width * 0.015),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 50,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.02),
          child: Wrap(
            spacing: 15,
            runSpacing: 10,
            children: [
              GestureDetector(
                onTap: () => selectTodDate(context),
                child: Container(
                  width: width < 600 ? width * 0.9 : 150,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Palette.primaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      toDate == null ? "Select Month" : DateFormat('MMM-yy').format(toDate!),
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Palette.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Consumer(
          builder: (context, ref, child) {
            log("fromDate $fromDate");
            Map<String, dynamic> mapData = {
              "endDate": toDate?.toIso8601String(),
              "startDat": fromDate?.toIso8601String(),
              "status": 1
            };
            var data = ref.watch(getPayOutHistoryProvider(jsonEncode(mapData)));

            return data.when(
              data: (data) {
                log('data ${data.docs.length}');
                if (data.docs.isEmpty) {
                  return const Text("No Data");
                }
                return SizedBox(
                  width: width * 0.95,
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
                            "Date",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Batch",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                        // DataColumn(
                        //   label: Text(
                        //     "Total Paid Amount",
                        //     style: TextStyle(
                        //         fontWeight: FontWeight.bold,
                        //         color: Palette.white),
                        //   ),
                        // ),
                        DataColumn(
                          label: Text(
                            "Total Payable Amount",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Status",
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
                      source: PayOutHistoryRow(
                        context: context,
                        ref: ref,
                        plan: data,
                      )),
                );
              },
              error: (error, stackTrace) {
                print(error.toString());
                return const SizedBox();
              },
              loading: () => const SizedBox(),
            );
          },
        ),
      ],
    );
  }
}

class PayOutHistoryRow extends DataTableSource {
  QuerySnapshot plan;
  final BuildContext context;
  final WidgetRef ref;
  PayOutHistoryRow({
    required this.context,
    required this.ref,
    required this.plan,
  });

  // Future<List<PayOutModel>> getPayOutList(int index) async {
  //   List<PayOutModel> payOuts = [];
  //   var data = await plan.docs[index].reference.collection('PayOut').get();
  //   if (data.docs.isNotEmpty) {
  //     for (var a in data.docs) {
  //       payOuts.add(PayOutModel.fromMap(a.data()));
  //     }
  //   }
  //   return payOuts;
  // }

  // Future<Map<String, double>> getTotals(BatchModel batch, int index) async {
  //   double paid = 0;
  //   double payable = 0;
  //   List<PayOutModel> payOuts =await getPayOutList(index);
  //   for (var payout in payOuts) {
  //     if (payout.status == 1) {
  //       paid += payout.amount;
  //     } else if (payout.status == 0) {
  //       payable += payout.amount;
  //     }
  //   }

  //   return {
  //     "paid": paid,
  //     "payable": payable,
  //   };
  // }

  Future<void> exportPayoutExcel(String docId) async {
    try {
      final firestore = FirebaseFirestore.instance;
      final snapshot = await firestore
          .collection('NewPayOutBatch')
          .doc(docId)
          .collection('PayOut')
          .where(Filter.or(
            Filter('amount', isGreaterThan: 0),
            Filter('wallet', isGreaterThan: 0),
            Filter('videoWallet', isGreaterThan: 0),
          ))
          .get();

      // Sort by full hostId
      final payoutList = snapshot.docs.toList()
        ..sort((a, b) {
          final hostA = (a.data()['hostId'] ?? '').toString();
          final hostB = (b.data()['hostId'] ?? '').toString();
          return hostA.compareTo(hostB);
        });

      // Create Excel and remove default sheet
      final excel = Excel.createExcel();
      excel.delete('Sheet1');
      final sheet = excel['Payout'];

      // Header row
      sheet.appendRow([
        TextCellValue('Host Name'),
        TextCellValue('Host ID'),
        TextCellValue('Voice Coin'),
        TextCellValue('Voice Amount'),
        TextCellValue('Video Coin'),
        TextCellValue('Video Amount'),
        TextCellValue('Total Amount'),
      ]);

      double totalAmountSum = 0;

      // Add rows
      for (final doc in payoutList) {
        final item = doc.data();

        final String hostId = (item['hostId']?.toString() ?? '');
        final double voiceCoin =
            double.tryParse(item['wallet']?.toString() ?? '0') ?? 0;
        final double videoCoin =
            double.tryParse(item['videoWallet']?.toString() ?? '0') ?? 0;
        final double voiceAmount = voiceCoin * 3.5 / 180;
        final double videoAmount = videoCoin * 10 / 1200;
        final double totalAmount =
            double.tryParse(item['amount']?.toString() ?? '0') ?? 0;

        totalAmountSum += totalAmount;

        sheet.appendRow([
          TextCellValue(item['hostName']?.toString() ?? ''),
          TextCellValue(hostId),
          TextCellValue(voiceCoin.toStringAsFixed(0)),
          DoubleCellValue(voiceAmount),
          TextCellValue(videoCoin.toStringAsFixed(0)),
          DoubleCellValue(videoAmount),
          DoubleCellValue(totalAmount),
        ]);
      }

      // Add total sum row
      sheet.appendRow([
        TextCellValue(''),
        TextCellValue(''),
        TextCellValue(''),
        TextCellValue(''),
        TextCellValue(''),
        TextCellValue('TOTAL →'),
        TextCellValue(totalAmountSum.toStringAsFixed(2)),
      ]);

      // Encode and download
      final bytes = excel.encode();
      if (bytes == null) throw Exception('Failed to encode Excel');
      DateTime now = DateTime.now();
      final excelBytes = Uint8List.fromList(bytes);
      final blob = html.Blob([excelBytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download",
            "hostWalletReport ${DateFormat('dd/MMM').format(now)}.xlsx")
        ..click();
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print('Error exporting Excel: $e');
    }
  }

  @override
  DataRow? getRow(int index) {
    BatchModel coinWalletModel =
        BatchModel.fromMap(plan.docs[index].data() as Map<String, dynamic>);

    // Get paid & payable totals for this batch
    // final totals = getTotals(coinWalletModel, index);

    return DataRow(
      color: index.isOdd
          ? WidgetStateProperty.all(Colors.grey[50]!.withOpacity(0.9))
          : WidgetStateProperty.all(Colors.blueGrey[50]!.withOpacity(0.9)),
      cells: [
        DataCell(
            Text("${index + 1}", style: const TextStyle(color: Palette.black))),
        DataCell(Text(
          DateFormat('dd/MM/yy hh:mm aa').format(coinWalletModel.createdTime),
          style: const TextStyle(color: Palette.black),
        )),
        DataCell(Text(
          coinWalletModel.batchId.toString(),
          style: const TextStyle(color: Palette.black),
        )),
        // DataCell(Text(
        //   "₹${totals['paid']!.toStringAsFixed(2)}", // ✅ paid amount
        //   style: const TextStyle(color: Palette.black),
        // )),
        DataCell(Text(
          "₹${coinWalletModel.amount.toStringAsFixed(2)}", // ✅ payable amount
          style: const TextStyle(color: Palette.black),
        )),
        DataCell(Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: coinWalletModel.amountStatus == 0
                  ? Colors.amber.shade200
                  : Colors.green.shade200),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
            child: Text(
              coinWalletModel.amountStatus == 0 ? "Processing" : "Paid",
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: coinWalletModel.status == 0
                      ? const Color.fromARGB(255, 138, 60, 0)
                      : const Color.fromARGB(255, 15, 53, 18)),
            ),
          ),
        )),
        DataCell(TextButton(
          onPressed: () {
            // exportPayoutExcel(coinWalletModel.batchId);
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      BatchHistory(batchModel: coinWalletModel),
                ));
          },
          child: const Text('view'),
        ))
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => plan.docs.length;

  @override
  int get selectedRowCount => 0;
}

class BatchHistory extends ConsumerStatefulWidget {
  final BatchModel batchModel;
  const BatchHistory({super.key, required this.batchModel});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _BatchHistoryState();
}

class _BatchHistoryState extends ConsumerState<BatchHistory> {
  List<PayOutModel> payOut = [];
  final TextEditingController agentHostIdController = TextEditingController();

  List<String> agentHostIds = [];
  getAgentHostIds() async {
    var doc = await FirebaseFirestore.instance
        .collection("settings")
        .doc("settings")
        .get();

    if (doc.exists && doc.data()!.containsKey("agentHostIds")) {
      agentHostIds = List<String>.from(doc.get("agentHostIds"));
      if (mounted) setState(() {});
    }
  }

  getPayOut() async {
    try {
      log("widget.batchModel ${widget.batchModel.toJson()}");
      var data = await FirebaseFirestore.instance
          .collection('NewPayOutBatch')
          .doc(widget.batchModel.batchId)
          .collection('PayOut')
          .get();
      if (data.docs.isNotEmpty) {
        log("qqqq");
        for (var a in data.docs) {
          log("aaaaaaaaaaa ${a.data()}");
          payOut.add(PayOutModel.fromMap(a.data()));
        }
        if (mounted) {
          setState(() {});
        }
      } else {
        log("qwwwww");
        log("qwwwww ${widget.batchModel.batchId}");
      }
    } catch (e, s) {
      log("error $e");
      log("stack $s");
    }
  }

  Future<void> exportPayoutExcelForHostIds(
    List<String> hostIds,
  ) async {
    try {
      // 1️⃣ FILTER LOCAL LIST
      final filteredList = payOut
          .where((item) => hostIds.contains(item.hostId))
          .toList()
        ..sort((a, b) => a.hostId.compareTo(b.hostId));

      // 2️⃣ CREATE EXCEL
      final excel = Excel.createExcel();
      excel.delete('Sheet1');
      final sheet = excel['Payout'];

      // HEADER ROW
      sheet.appendRow([
        TextCellValue('Host Name'),
        TextCellValue('Host ID'),
        TextCellValue('Voice Coin'),
        TextCellValue('Voice Amount'),
        TextCellValue('Video Coin'),
        TextCellValue('Video Amount'),
        TextCellValue('Total Amount'),
      ]);

      double totalAmountSum = 0;

      // 3️⃣ INSERT ROWS
      for (final item in filteredList) {
        final double voiceCoin = item.wallet;
        final double videoCoin = item.videoWallet;

        final double voiceAmount = voiceCoin * 3.5 / 180;
        final double videoAmount = videoCoin * 10 / 1200;

        totalAmountSum += item.amount;

        sheet.appendRow([
          TextCellValue(item.hostName),
          TextCellValue(item.hostId),
          TextCellValue(voiceCoin.toStringAsFixed(0)),
          DoubleCellValue(voiceAmount),
          TextCellValue(videoCoin.toStringAsFixed(0)),
          DoubleCellValue(videoAmount),
          DoubleCellValue(item.amount),
        ]);
      }

      // 4️⃣ ADD TOTAL ROW
      sheet.appendRow([
        TextCellValue(''),
        TextCellValue(''),
        TextCellValue(''),
        TextCellValue(''),
        TextCellValue(''),
        TextCellValue('TOTAL →'),
        TextCellValue(totalAmountSum.toStringAsFixed(2)),
      ]);

      // 5️⃣ DOWNLOAD
      final bytes = excel.encode();
      if (bytes == null) throw Exception('Failed to encode Excel');

      final excelBytes = Uint8List.fromList(bytes);
      final blob = html.Blob([excelBytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);

      final now = DateTime.now();
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download",
            "FilteredHostWallet-${DateFormat('dd-MMM-yyyy').format(now)}.xlsx")
        ..click();

      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Excel export error: $e");
    }
  }

  @override
  void initState() {
    getPayOut();
    getAgentHostIds();
    log("payOut $payOut");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(
                      hoverColor: Palette.white,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        CupertinoIcons.arrow_left_circle,
                        color: Palette.primaryColor,
                        size: width < 900 ? 25 : width * (0.02),
                      )),
                  Text(
                    'PayOut History',
                    style: GoogleFonts.philosopher(
                        color: Palette.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: width < 900 ? 22 : width * 0.015),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 50,
            ),
            // SizedBox(
            //   width: width * 0.8,
            //   child: PaginatedDataTable(
            //       showEmptyRows: false,
            //       rowsPerPage: 5,
            //       headingRowColor:
            //           WidgetStateProperty.all(Palette.primaryColor),
            //       arrowHeadColor: Palette.primaryColor,
            //       columns: const [
            //         DataColumn(
            //           label: Text(
            //             "Sl No",
            //             style: TextStyle(
            //                 fontWeight: FontWeight.bold, color: Palette.white),
            //           ),
            //         ),
            //         // DataColumn(
            //         //   label: Text(
            //         //     "Agent Code",
            //         //     style: TextStyle(
            //         //         fontWeight: FontWeight.bold, color: Palette.white),
            //         //   ),
            //         // ),
            //         DataColumn(
            //           label: Text(
            //             "Voice Amount",
            //             style: TextStyle(
            //                 fontWeight: FontWeight.bold, color: Palette.white),
            //           ),
            //         ),
            //         DataColumn(
            //           label: Text(
            //             "Video Amount",
            //             style: TextStyle(
            //                 fontWeight: FontWeight.bold, color: Palette.white),
            //           ),
            //         ),
            //         DataColumn(
            //           label: Text(
            //             "Total Amount",
            //             style: TextStyle(
            //                 fontWeight: FontWeight.bold, color: Palette.white),
            //           ),
            //         ),
            //         DataColumn(
            //           label: Text(
            //             "Action",
            //             style: TextStyle(
            //                 fontWeight: FontWeight.bold, color: Palette.white),
            //           ),
            //         ),
            //       ],
            //       source: AgentHistoryRow(
            //         batchData: agentData,
            //         context: context,
            //       )),
            // ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              child: Wrap(
                spacing: 15,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.start,
                children: [
                  // TEXT FIELD
                  SizedBox(
                    width: width < 600 ? width * 0.9 : 300,
                    child: TextFormField(
                      controller: agentHostIdController,
                      cursorColor: Palette.primaryColor,
                      style: const TextStyle(color: Palette.primaryColor),
                      decoration: InputDecoration(
                        labelText: 'Agent Host ID',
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
                              const BorderSide(color: Palette.primaryColor),
                        ),
                      ),
                    ),
                  ),

                  // ADD BUTTON
                  ElevatedButton(
                    onPressed: () async {
                      String value = agentHostIdController.text.trim();

                      if (value.isEmpty) return;

                      // CHECK DUPLICATION IN LOCAL LIST BEFORE FIREBASE
                      if (agentHostIds.contains(value)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("ID already exists"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return; // stop execution
                      }

                      await FirebaseFirestore.instance
                          .collection("settings")
                          .doc("settings")
                          .update({
                        "agentHostIds": FieldValue.arrayUnion([value]),
                      });

                      agentHostIdController.clear();

                      // Refresh list from Firestore
                      getAgentHostIds();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Palette.primaryColor,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 15),
                    ),
                    child: const Text(
                      "Add",
                      style: TextStyle(
                          color: Colors.white, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

// DISPLAY LIST OF agentHostIds
            if (agentHostIds.isNotEmpty)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Agent Host IDs:",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: width * 0.013,
                              color: Palette.primaryColor),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ElevatedButton.icon(
                            // icon:
                            //     const Icon(Icons.download, color: Colors.white),
                            label: Text(
                              "Download",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.01,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Palette.primaryColor,
                              padding: EdgeInsets.symmetric(
                                horizontal: width * 0.01,
                                vertical: height * 0.015,
                              ),
                            ),

                            // 🔥 Call your updated function
                            onPressed: () {
                              exportPayoutExcelForHostIds(agentHostIds);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // GRID VIEW (7 rows × 4 columns = max 28 items)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4, // 4 columns
                        mainAxisSpacing: 10, // row gap
                        crossAxisSpacing: 10, // column gap
                        childAspectRatio: 4, // width/height ratio
                      ),
                      itemCount: agentHostIds.length,
                      itemBuilder: (context, index) {
                        final id = agentHostIds[index];

                        return Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 10),
                          decoration: BoxDecoration(
                            // border: Border.all(color: Palette.primaryColor),
                            borderRadius: BorderRadius.circular(6),
                            color: Colors.grey.shade100,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "• $id",
                                style: const TextStyle(
                                  color: Palette.black,
                                ),
                              ),

                              // DELETE ICON
                              IconButton(
                                icon: const Icon(Icons.delete,
                                    color: Colors.red, size: 18),
                                onPressed: () async {
                                  await FirebaseFirestore.instance
                                      .collection("settings")
                                      .doc("settings")
                                      .update({
                                    "agentHostIds":
                                        FieldValue.arrayRemove([id]),
                                  });

                                  getAgentHostIds();
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            Row(
              children: [
                SizedBox(
                  height: width * 0.02,
                ),
              ],
            ),
            if (payOut.isNotEmpty)
              SizedBox(
                width: width * 0.8,
                child: PaginatedDataTable(
                    showEmptyRows: false,
                    rowsPerPage: payOut.length > 100 ? 100 : payOut.length,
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
                          "Date",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Host Name",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Phone Number",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Total Amount",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Status",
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
                    source: BatchHistoryRow(
                      plan1: payOut,
                      context: context,
                    )),
              ),
          ],
        ),
      ),
    );
  }
}

class BatchHistoryRow extends DataTableSource {
  final List<PayOutModel> plan1;
  final BuildContext context;
  List<PayOutModel> plan;
  BatchHistoryRow({
    required this.context,
    required this.plan1,
  }) : plan = List.from(plan1) {
    _sortPlan();
  }

  void _sortPlan() {
    plan.sort((a, b) {
      if (a.status == b.status) return 0;
      return a.status == 0 ? -1 : 1;
    });
  }

  @override
  DataRow? getRow(int index) {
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
            DateFormat('dd/MM/yy hh:mm aa').format(plan[index].createdTime),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            plan[index].hostName.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(
              // Consumer(builder: (context, ref, child) {
              // var data = ref.watch(getHostByIdProvider(batchData.batchId));

              // return data.when(
              //   data: (data) {
              //     log("data1 ${data.toJson()}");
              // return
              Text(
            plan[index].phone.toString(),
            style: const TextStyle(color: Palette.black),
          )
              // ;
              // },
              //   error: (error, stackTrace) {
              //     log("error $error");
              //     return const SizedBox();
              //   },
              //   loading: () => AnimatedTextKit(
              //     animatedTexts: [
              //       TypewriterAnimatedText(
              //         'Fetching...',
              //         speed: const Duration(milliseconds: 200),
              //       ),
              //     ],
              //     totalRepeatCount: 3,
              //     pause: const Duration(milliseconds: 1000),
              //     displayFullTextOnTap: true,
              //     stopPauseOnTap: true,
              //   ),
              // );
              // })
              ),
          DataCell(Text(
            plan[index].amount.toString(),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: plan[index].status == 0
                    ? Colors.amber.shade200
                    : Colors.green.shade200),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
              child: Text(
                plan[index].status == 0 ? "Processing" : "Paid",
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: plan[index].status == 0
                        ? const Color.fromARGB(255, 138, 60, 0)
                        : const Color.fromARGB(255, 15, 53, 18)),
              ),
            ),
          )),
          DataCell(
            IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Scaffold(
                        backgroundColor: Colors.transparent,
                        body: StatefulBuilder(builder: (context, set) {
                          TextEditingController newCoinController =
                              TextEditingController();
                          return AlertDialog(
                            title: const Center(
                                child: Text(
                              "payOut Referents",
                              style: TextStyle(color: Palette.white),
                            )),
                            backgroundColor: Palette.primaryColor,
                            content: SizedBox(
                                height: height * 0.1,
                                width: width * 0.3,
                                child: Column(children: [
                                  SizedBox(
                                    width: width * 0.26,
                                    child: TextFormField(
                                      readOnly: false,
                                      controller: newCoinController,
                                      keyboardType: TextInputType.text,
                                      cursorColor: Palette.white,
                                      style:
                                          const TextStyle(color: Palette.white),
                                      decoration: InputDecoration(
                                        labelText: 'PayOut Referents',
                                        labelStyle: const TextStyle(
                                            color: Palette.white),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                              width * 0.01),
                                          borderSide: const BorderSide(
                                              color: Palette.white),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                              width * 0.01),
                                          borderSide: const BorderSide(
                                              color: Palette.white),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                width * 0.01),
                                            borderSide: const BorderSide(
                                                color: Palette.white)),
                                      ),
                                    ),
                                  ),
                                ])),
                            actions: [
                              ElevatedButton(
                                onPressed: () async {
                                  newCoinController.clear();
                                  Navigator.pop(context);
                                },
                                style: ElevatedButton.styleFrom(
                                  minimumSize:
                                      Size(width * 0.15, height * 0.08),
                                  backgroundColor: Palette.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(height * 0.02),
                                      side: const BorderSide(
                                          color: Palette.white)),
                                ),
                                child: Text(
                                  'Cancel',
                                  style: TextStyle(
                                      fontSize: width * 0.0125,
                                      fontWeight: FontWeight.bold,
                                      color: Palette.red),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () async {},
                                style: ElevatedButton.styleFrom(
                                  minimumSize:
                                      Size(width * 0.15, height * 0.08),
                                  backgroundColor: Palette.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(height * 0.02),
                                      side: const BorderSide(
                                          color: Palette.white)),
                                ),
                                child: Text(
                                  'Update',
                                  style: TextStyle(
                                      fontSize: width * 0.0125,
                                      fontWeight: FontWeight.bold,
                                      color: Palette.primaryColor),
                                ),
                              )
                            ],
                          );
                        }),
                      );
                    },
                  );
                },
                icon: const Icon(Icons.payments_rounded)),
          ),
        ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => plan.length;

  @override
  int get selectedRowCount => 0;

  /// Custom function to update a plan
  void updatePlan(int index, PayOutModel newOne) {
    plan[index] = newOne;
    notifyListeners(); // 🔥 tells the table to rebuild
  }
}
