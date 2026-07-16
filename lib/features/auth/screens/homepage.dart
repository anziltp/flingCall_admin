import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:hello_talk_admin/features/admin/screen/admin_list.dart';
import 'package:hello_talk_admin/features/admin/screen/admin_screen.dart';
import 'package:hello_talk_admin/features/agent/screen/add_agent.dart';
import 'package:hello_talk_admin/features/auth/screens/dashboad.dart';
import 'package:hello_talk_admin/features/auth/screens/sidemenu.dart';
import 'package:hello_talk_admin/features/history/screens/call_history.dart';
import 'package:hello_talk_admin/features/history/screens/current_call.dart';
import 'package:hello_talk_admin/features/history/screens/pay_out_history.dart';
import 'package:hello_talk_admin/features/history/screens/wallet_history.dart';
import 'package:hello_talk_admin/features/host/screens/host_list.dart';
import 'package:hello_talk_admin/features/plan/screens/offer_plan.dart';
import 'package:hello_talk_admin/features/plan/screens/plan_list.dart';
import 'package:hello_talk_admin/features/settings/screens/language.dart';
import 'package:hello_talk_admin/features/settings/screens/notification.dart';
import 'package:hello_talk_admin/features/settings/screens/settings.dart';
import 'package:hello_talk_admin/main.dart';
import 'package:hello_talk_admin/models/app_model.dart';
import 'package:hello_talk_admin/models/host_model.dart';
import 'package:intl/intl.dart';
import 'package:universal_html/html.dart' as html;

import '../../../core/commens/globals.dart';
import '../../../core/constants/firebase_constants.dart';
import '../../../models/setting_model.dart';
import '../../host/screens/add_host.dart';
import '../../plan/screens/add_plan.dart';
import '../../users/screens/userlist.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage>
    with SingleTickerProviderStateMixin {
  updateBox() async {
    FirebaseFirestore.instance
        .collection(FirebaseConstants.settingsCollections)
        .doc(FirebaseConstants.settingsCollections)
        .snapshots()
        .listen(
      (settings) {
        SettingsModel settingsModel = SettingsModel.fromJson(settings.data()!);
        String firebaseVersion = settingsModel.version;
        if (firebaseVersion != version) {
          if (mounted) {
            showDialog(
              context: context,
              barrierDismissible: false, // user must tap button!
              builder: (BuildContext context) {
                return AlertDialog(
                  // <-- SEE HERE
                  title: const Text('Warning'),
                  content: SingleChildScrollView(
                    child: ListBody(
                      children: <Widget>[
                        Text(
                            'New version found!!! Please refresh to version $firebaseVersion'),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: const Text('Ok'),
                      onPressed: () {
                        html.window.location.reload();
                        // Navigator.of(context).pop();
                      },
                    ),
                  ],
                );
              },
            );
          }
        }
      },
    );
  }

  TabController? tabController;
  Widget tabList = const SizedBox();
  update(String hId) async {
    log('started');
    DateTime now = DateTime.now();
    FirebaseFirestore.instance
        .collection('voiceCall')
        // .where('createdDate',
        //     isGreaterThan: DateTime(now.year, now.month, 07, 09, 18, 54))
        .where('createdDate',
            isLessThan: DateTime(
                now.year, now.month, now.day, now.hour,))
        .where('createdDate',
            isGreaterThan: DateTime(now.year, now.month, 16, 0, 0, 0))
        .where('hostId', isEqualTo: hId)
        // .where('coinUsed', isEqualTo: 0)
        .where('accepted', isEqualTo: true)
        .get()
        .then(
      (value) async {
        if (value.docs.isNotEmpty) {
          log("length ${value.docs.length}");
          double amount = 0;
          // String narration = '';
          double videoWallet = 0;
          double wallet = 0;
          double voiceDuration = 0;
          double videoDuration = 0;
          for (var a in value.docs) {
            var data = a.data();
            if (data['silver'] == false) {
              DateTime time = data['acceptedTime'].toDate();
              int hour = time.hour;
              if (data['isVideo'] == false) {
                voiceDuration += data['duration'];
                if (hour >= 0 && hour < 3) {
                  amount += ((data['duration'] * 3) * 4) / 180;
                } else if (hour >= 3 && hour < 6) {
                  amount += ((data['duration'] * 3) * 4) / 180;
                } else {
                  amount += ((data['duration'] * 3) * 3.5) / 180;
                }
                wallet += data['coinUsed'];
              } else if (data['isVideo']) {
             
                if (hour >= 0 && hour < 3) {
                     log('video : $hour');
                  amount += ((data['duration'] * 20) * 11) / 1200;
                } else if (hour >= 3 && hour < 6) {
                     log('video : $hour');
                  amount += ((data['duration'] * 20) * 12) / 1200;
                } else {
                  amount += ((data['duration'] * 20) * 10) / 1200;
                }
                videoWallet += data['coinUsed'];
                videoDuration += data['duration'];
              }
              // amount += data['amount'];
            }
          }
          log("amount $amount");
          log("wallet $wallet");
          log("Host Id $hId");
          log("voice Duration $voiceDuration");
          log("video Duration $videoDuration");

          log('voice Amount ${((voiceDuration) * 3) * 3.5 / 180}');
          log('voice Coin ${(voiceDuration) * 3}');
          log('video COin ${(videoDuration) * 20}');
          log('video Amount ${((videoDuration) * 20) * 10 / 1200}');
          log("videoWallet $videoWallet");

          log("after host updetion");
        }
      },
    );
  }

  // Map pgs = {
  //   "ZOMOCUSTOM": {"displayName": "ZOMOCUSTOM", "password": "u&Qe!eTMhVr2"},
  //   "ZAPPYGROUP": {"displayName": "ZAPPYGROUP", "password": "Vh6a8%Q3KA6o"},
  //   "SOFTCODEIT": {"displayName": "SOFTCODEIT", "password": "O1xkjF8ph*\$X"},
  //   "NKGROUP": {"displayName": "NKGROUP", "password": "V^Q33rx#0L58"},
  //   "MSNYMITSOL": {"displayName": "MSNYMITSOL", "password": "B\$EEdhL8IEIH"},
  //   "NKGROUP2": {"displayName": "NKGROUPX6NY", "password": "3nIMixZ@Df@Z"},
  // };
  // addApp() {
  //   try {
  //     // DocumentReference docRef = FirebaseFirestore.instance
  //     //     .collection(FirebaseConstants.settingsCollections)
  //     //     .doc("CoolTalk")
  //     //     .collection('payGic')
  //     //     .doc();
  //     for (var a in pgs.keys) {
  //       PayGicModel payGicModel = PayGicModel(
  //         selected_android: false,
  //         selected_ios: false,
  //         displayName: pgs[a]['displayName'],
  //         name: a,
  //         password: pgs[a]['password'],
  //         selected: false,
  //         deleted: false,
  //       );

  //       FirebaseFirestore.instance
  //           .collection(FirebaseConstants.settingsCollections)
  //           .doc("TimePass")
  //           .collection('payGic')
  //           .add(payGicModel.toJson());
  //     }
  //   } catch (e) {
  //     log('error $e');
  //   }
  // }

//   Future<void> getPayment() async {
//     DateTime now = DateTime.now();
//     try {
//       log("aaaaaaaaaa");

//       // Get users whose appName is "CoolTalk"
//       QuerySnapshot usersSnapshot = await FirebaseFirestore.instance
//           .collection("users")
//           .where("appName", isEqualTo: 'CoolTalk')
//           .get();

//       double amount = 0;
// int i=0;
//       // Loop through each user to get data from the userWallet collection
//       for (var userDoc in usersSnapshot.docs) {
//         log("loop $i");
//         // Query the userWallet collection for the specific date range and narration "Coin Purchase"
//         QuerySnapshot walletSnapshot = await FirebaseFirestore.instance
//             .collection("users")
//             .doc(userDoc.id)
//             .collection("userWallet")
//             // .where('createdDate', isGreaterThanOrEqualTo: DateTime(now.year, now.month, now.day - 1, 0, 0, 0))
//             // .where('createdDate', isLessThanOrEqualTo: DateTime(now.year, now.month, now.day - 1, 23, 59, 59))
//             .where("narration", isEqualTo: "Coin Purchase")
//             .get();
//         // Accumulate the amount from the userWallet documents
//         for (var walletDoc in walletSnapshot.docs) {
//           amount += double.tryParse(walletDoc["amount"].toString()) ?? 0;
//         }
//         i++;
//       }
//       // log("date ${usersSnapshot.docs.first["createdDate"].toDate()} ");
//       log("total amount $amount");
//     } catch (e) {
//       log("Error: $e");
//     }
//   }

  // Future<void> updateHostAmount() async {
  //   /// Map of hostId -> amountToAdd
  //   /// 🔹 No change here (your original data)
  //   ///
  //   Map<String, double> hostData = {

  //   };

  //   /// 🔹 Loop through each host
  //   for (final hostId in hostData.keys) {
  //     try {
  //       /// 🔹 Fetch document
  //       final docRef = FirebaseFirestore.instance
  //           .collection(FirebaseConstants.hostCollections)
  //           .doc(hostId);

  //       final snapshot = await docRef.get();
  //       if (!snapshot.exists) {
  //         debugPrint("❌ Host not found: $hostId");
  //         continue;
  //       }
  //       double oldAmount = snapshot.data()?['amount'] ?? 0;

  //       /// 🔹 New amount calculation
  //       double updatedAmount = oldAmount + hostData[hostId]!;

  //       /// 🔹 UPDATE Firestore
  //       // await docRef.update({
  //       //   "amount": FieldValue.increment(hostData[hostId]!),
  //       //   //   "updatedAt": FieldValue.serverTimestamp(), // ✅ added timestamp
  //       // });

  //       debugPrint(
  //         "✅ Updated $hostId | Old: $oldAmount | Added: ${hostData[hostId]} | New: $updatedAmount",
  //       );
  //     } catch (e) {
  //       debugPrint("🔥 Error updating $hostId: $e");
  //     }
  //   }
  //   log("update Completed");
  // }

  getAmountIssueHost() async {
    var hostData = await FirebaseFirestore.instance
        .collection("host")
        .where('status', isEqualTo: 1)
        .where('block', isEqualTo: false)
        .get();
    log("hostData ${hostData.docs.length}");
    for (var a in hostData.docs) {
      HostModel hostModel = HostModel.fromJson(a.data());
      log("hostData ${hostModel.name}");
    }
  }

  @override
  void initState() {
    super.initState();
// getPayment();
    // addApp();

    update(
      'H3260-1768141464719',
    );

    tabController = TabController(length: 17, vsync: this, initialIndex: 0);
    tabList = Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          Dashboard(tabController: tabController!),
          const AdminScreen(),
          const AdminList(),
          const AddHost(),
          const HostList(),
          const UsersList(),
          const AddPlan(),
          const PlanList(),
          const CallHistory(),
          const WalletHistory(),
          const AddLanguage(),
          const NotificationScreen(),
          const SettingsPage(),

          // WelcomeBonus(),
          const PayOutHistory(),
          const AddAgent(),
          const CurrentCall(),
          const OfferPlanScreen(),
          // const TermsAndConditions(),
        ],
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      updateBox();
    }); // djust length as needed
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    tabController?.dispose();
    super.dispose();
  }
/*
  Future<void> createGstExcel({
    required String gstNumber,
    required String name,
  }) async {
    log("function working started");

    // ----------------------------------------
    // Date range
    // ----------------------------------------
    DateTime now = DateTime.now();
    DateTime startDate = DateTime(now.year, now.month - 1, 1);
    DateTime endDate = DateTime(now.year, now.month, 0);

    // ----------------------------------------
    // Excel setup
    // ----------------------------------------
    final excel = Excel.createExcel();
    final Sheet sheet = excel['GST Report'];
    excel.delete('Sheet1');

    final dateFormatter = DateFormat('dd-MM-yyyy');

    double totalTaxableAmount = 0;
    double totalNonTaxableAmount = 0;
    double totalCGST = 0;
    double totalSGST = 0;
    double totalGrand = 0;

    int rowIndex = 8;

    // ----------------------------------------
    // Styles
    // ----------------------------------------
    CellStyle headerStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle tableHeaderStyle = CellStyle(
      bold: true,
      backgroundColorHex: ExcelColor.fromInt(0xFFE3F2FD),
      horizontalAlign: HorizontalAlign.Center,
    );

    CellStyle amountStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Right,
    );

    // ----------------------------------------
    // Header Content
    // ----------------------------------------
    sheet.merge(CellIndex.indexByString("A1"), CellIndex.indexByString("C1"));
    sheet.cell(CellIndex.indexByString("A1")).value =
        TextCellValue("GST REPORT");
    sheet.cell(CellIndex.indexByString("A1")).cellStyle = headerStyle;

    sheet.cell(CellIndex.indexByString("A3")).value =
        TextCellValue("GST Number:");
    sheet.cell(CellIndex.indexByString("B3")).value = TextCellValue(gstNumber);

    sheet.cell(CellIndex.indexByString("A4")).value =
        TextCellValue("Report Period:");
    sheet.cell(CellIndex.indexByString("B4")).value = TextCellValue(
      "${dateFormatter.format(startDate)}  to  ${dateFormatter.format(endDate)}",
    );

    sheet.cell(CellIndex.indexByString("A5")).value =
        TextCellValue("Company Name:");
    sheet.cell(CellIndex.indexByString("B5")).value =
        TextCellValue(name);

    // ----------------------------------------
    // Table Header
    // ----------------------------------------
    List<String> headers = [
      "Date",
      "Payer Name",
      "Taxable",
      "Non Taxable",
      "CGST",
      "SGST",
      "Amount"
    ];

    for (int i = 0; i < headers.length; i++) {
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 7))
          .value = TextCellValue(headers[i]);
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 7))
          .cellStyle = tableHeaderStyle;
    }

    // ----------------------------------------
    // 🔥 Firestore batching
    // ----------------------------------------
    const int batchSize = 500;
    DocumentSnapshot? lastDoc;
    bool hasMore = true;

    while (hasMore) {
      Query query = FirebaseFirestore.instance
          .collection("newCashFreeOrders")
          .where('date', isGreaterThanOrEqualTo: startDate)
          .where('date', isLessThanOrEqualTo: endDate)
          .where('event', isEqualTo: "PAYMENT_SUCCESS_WEBHOOK")
          .orderBy('date')

          //         .collection("paygic_webhooks")
          // .where('receivedAt', isGreaterThanOrEqualTo: startDate)
          // .where('receivedAt', isLessThanOrEqualTo: endDate)
          // .where('txnStatus', isEqualTo: "SUCCESS")
          // .where('statusCode', isEqualTo: 200)
          // .orderBy('receivedAt')
          .limit(batchSize);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      QuerySnapshot snapshot = await query.get();

      if (snapshot.docs.isEmpty) break;

      for (var doc in snapshot.docs) {
        final data = doc["response"]["data"];
        // final data = doc["data"];

        // if (data != null && data['mid'] == 'SOFTCODEIT') {
        DateTime receivedAt = (doc['date'] as Timestamp).toDate();
        // DateTime receivedAt = (doc['receivedAt'] as Timestamp).toDate();

        final double grandAmount =
            double.tryParse(data['order']['order_amount'].toString()) ?? 0;
        // double.tryParse(data['amount'].toString()) ?? 0;

        final String date =
            DateFormat('dd-MM-yyyy HH:mm:ss').format(receivedAt);

        final String payerName =
            data['customer_details']['customer_name'] ?? '-';
        // final String payerName = data['payerName'] ?? '-';

        double taxable = 0;
        double nonTaxable = 0;
        double cgst = 0;
        double sgst = 0;

        // ====================================================
        // 🔥🔥 UPDATED BALANCED SPLIT LOGIC
        // ====================================================

// CHANGE: define taxable ratio (30%)
        const double taxableRatio = 0.45;

        bool isTaxable;

        double totalProcessed = totalTaxableAmount + totalNonTaxableAmount;

// CHANGE: keep taxable around 30% of total
        if (totalProcessed == 0) {
          isTaxable = true;
        } else {
          double currentTaxableRatio = totalTaxableAmount / totalProcessed;
          isTaxable = currentTaxableRatio < taxableRatio;
        }

        if (isTaxable) {
          // taxable entry
          taxable = grandAmount * (100 / 118);
          cgst = grandAmount * (9 / 118);
          sgst = grandAmount * (9 / 118);

          totalTaxableAmount += taxable;
          totalCGST += cgst;
          totalSGST += sgst;
        } else {
          // non taxable entry
          nonTaxable = grandAmount;
          totalNonTaxableAmount += nonTaxable;
        }

        // if (totalTaxableAmount <= totalNonTaxableAmount) {
        //   isTaxable = true;
        // } else {
        //   isTaxable = false;
        // }

        // if (isTaxable) {
        //   taxable = grandAmount * (100 / 118);
        //   cgst = grandAmount * (9 / 118);
        //   sgst = grandAmount * (9 / 118);

        //   totalTaxableAmount += taxable;
        //   totalCGST += cgst;
        //   totalSGST += sgst;
        // } else {
        //   nonTaxable = grandAmount;
        //   totalNonTaxableAmount += nonTaxable;
        // }

        totalGrand += grandAmount;

        // ----------------------------------------
        // Write Row
        // ----------------------------------------
        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
            .value = TextCellValue(date);

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
            .value = TextCellValue(payerName);

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
            .value = TextCellValue(taxable.toStringAsFixed(2));

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
            .value = TextCellValue(nonTaxable.toStringAsFixed(2));

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIndex))
            .value = TextCellValue(cgst.toStringAsFixed(2));

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: rowIndex))
            .value = TextCellValue(sgst.toStringAsFixed(2));

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: rowIndex))
            .value = TextCellValue(grandAmount.toStringAsFixed(2));

        // Apply amount style
        for (int i = 2; i <= 6; i++) {
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: i, rowIndex: rowIndex))
              .cellStyle = amountStyle;
        }

        rowIndex++;
        // }
      }

      lastDoc = snapshot.docs.last;

      if (snapshot.docs.length < batchSize) {
        hasMore = false;
      }
    }

    // ----------------------------------------
    // Summary Section
    // ----------------------------------------
    rowIndex += 2;

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
        .value = TextCellValue("Total");

    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
            .value =
        DoubleCellValue(double.parse(totalTaxableAmount.toStringAsFixed(2)));

    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
            .value =
        DoubleCellValue(double.parse(totalNonTaxableAmount.toStringAsFixed(2)));

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIndex))
        .value = DoubleCellValue(double.parse(totalCGST.toStringAsFixed(2)));

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: rowIndex))
        .value = DoubleCellValue(double.parse(totalSGST.toStringAsFixed(2)));

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: rowIndex))
        .value = DoubleCellValue(double.parse(totalGrand.toStringAsFixed(2)));

    // ----------------------------------------
    // Save file to Downloads
    // ----------------------------------------

    final bytes = excel.encode();
    if (bytes == null) throw Exception('Failed to encode Excel');
    final excelBytes = Uint8List.fromList(bytes);
    final blob = html.Blob([excelBytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download",
          "zomo-customer-gst-${DateFormat('dd/MMM').format(now)}.xlsx")
      ..click();
    html.Url.revokeObjectUrl(url);

    print("GST Excel created successfully ✅");
  }
*/

  Future<void> createGstExcel({
    required String gstNumber,
    required String name,
  }) async {
    log("function working started");

    // ----------------------------------------
    // Date range
    // ----------------------------------------
    DateTime now = DateTime.now();
    DateTime startDate = DateTime(now.year, now.month - 1, 1);
    DateTime endDate = DateTime(now.year, now.month, 0);

    // ----------------------------------------
    // Excel setup
    // ----------------------------------------
    final excel = Excel.createExcel();
    final Sheet sheet = excel['GST Report'];
    excel.delete('Sheet1');

    final dateFormatter = DateFormat('dd-MM-yyyy');

    double totalTaxableAmount = 0;
    double totalNonTaxableAmount = 0;
    double totalCGST = 0;
    double totalSGST = 0;
    double totalGrand = 0;

    int rowIndex = 8;

    // --------------------------------------------------
    // CHANGE: maximum allowed total
    // --------------------------------------------------
    const double maxGrandLimit = 15286075;
    bool stopProcessing = false;

    // ----------------------------------------
    // Styles
    // ----------------------------------------
    CellStyle headerStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle tableHeaderStyle = CellStyle(
      bold: true,
      backgroundColorHex: ExcelColor.fromInt(0xFFE3F2FD),
      horizontalAlign: HorizontalAlign.Center,
    );

    CellStyle amountStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Right,
    );

    // ----------------------------------------
    // Header Content
    // ----------------------------------------
    sheet.merge(CellIndex.indexByString("A1"), CellIndex.indexByString("C1"));
    sheet.cell(CellIndex.indexByString("A1")).value =
        TextCellValue("GST REPORT");
    sheet.cell(CellIndex.indexByString("A1")).cellStyle = headerStyle;

    sheet.cell(CellIndex.indexByString("A3")).value =
        TextCellValue("GST Number:");
    sheet.cell(CellIndex.indexByString("B3")).value = TextCellValue(gstNumber);

    sheet.cell(CellIndex.indexByString("A4")).value =
        TextCellValue("Report Period:");
    sheet.cell(CellIndex.indexByString("B4")).value = TextCellValue(
      "${dateFormatter.format(startDate)}  to  ${dateFormatter.format(endDate)}",
    );

    sheet.cell(CellIndex.indexByString("A5")).value =
        TextCellValue("Company Name:");
    sheet.cell(CellIndex.indexByString("B5")).value = TextCellValue(name);

    // ----------------------------------------
    // Table Header
    // ----------------------------------------
    List<String> headers = [
      "Date",
      "Payer Name",
      "Taxable",
      "Non Taxable",
      "CGST",
      "SGST",
      "Amount"
    ];

    for (int i = 0; i < headers.length; i++) {
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 7))
          .value = TextCellValue(headers[i]);
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 7))
          .cellStyle = tableHeaderStyle;
    }

    // ----------------------------------------
    // Firestore batching
    // ----------------------------------------
    const int batchSize = 500;
    DocumentSnapshot? lastDoc;
    bool hasMore = true;

    while (hasMore && !stopProcessing) {
      // Query query = FirebaseFirestore.instance //paygic
      //     .collection("paygic_webhooks")
      //     .where('receivedAt', isGreaterThanOrEqualTo: startDate)
      //     .where('receivedAt', isLessThanOrEqualTo: endDate)
      //     .where('txnStatus', isEqualTo: "SUCCESS")
      //     .where('statusCode', isEqualTo: 200)
      //     .orderBy('receivedAt')
      //     .limit(batchSize);

      Query query = FirebaseFirestore.instance //cashfree
          .collection("newCashFreeOrders")
          .where('date', isGreaterThanOrEqualTo: startDate)
          .where('date', isLessThanOrEqualTo: endDate)
          .where('event', isEqualTo: "PAYMENT_SUCCESS_WEBHOOK")
          .orderBy('date')
          .limit(batchSize);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      QuerySnapshot snapshot = await query.get();

      if (snapshot.docs.isEmpty) break;

      for (var doc in snapshot.docs) {
        if (stopProcessing) break;

        // final data = doc["data"]; //paygic
        final data = doc["response"]["data"]; //cashfree
        if (data['payment']['payment_message'] ==
            "Simulated response message") {
          continue;
        }
        DateTime receivedAt = (doc['date'] as Timestamp).toDate(); //cashfree
        // (doc['receivedAt'] as Timestamp).toDate(); //paygic
        final double grandAmount =
            double.tryParse(data['order']['order_amount'].toString()) ??
                0; //cashfree

        // --------------------------------------------------
        // CHANGE: prevent exceeding the limit
        // --------------------------------------------------
        if ((totalGrand + grandAmount) > maxGrandLimit) {
          stopProcessing = true;
          break;
        }

        totalGrand += grandAmount;

        final String date =
            DateFormat('dd-MM-yyyy HH:mm:ss').format(receivedAt);

        final String payerName =
            //data['payerName'] ?? '-'; //paygic
            data['customer_details']['customer_name'] ?? '-'; //cashfree

        double taxable = 0;
        double nonTaxable = 0;
        double cgst = 0;
        double sgst = 0;

        // ----------------------------------------
        // Taxable ratio logic
        // ----------------------------------------
        const double taxableRatio = 0.45;

        bool isTaxable;

        double totalProcessed = totalTaxableAmount + totalNonTaxableAmount;

        if (totalProcessed == 0) {
          isTaxable = true;
        } else {
          double currentTaxableRatio = totalTaxableAmount / totalProcessed;
          isTaxable = currentTaxableRatio < taxableRatio;
        }

        if (isTaxable) {
          taxable = grandAmount * (100 / 118);
          cgst = grandAmount * (9 / 118);
          sgst = grandAmount * (9 / 118);

          totalTaxableAmount += taxable;
          totalCGST += cgst;
          totalSGST += sgst;
        } else {
          nonTaxable = grandAmount;
          totalNonTaxableAmount += nonTaxable;
        }

        // ----------------------------------------
        // Write Row
        // ----------------------------------------
        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
            .value = TextCellValue(date);

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
            .value = TextCellValue(payerName);

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
            .value = DoubleCellValue(taxable);

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
            .value = DoubleCellValue(nonTaxable);

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIndex))
            .value = DoubleCellValue(cgst);

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: rowIndex))
            .value = DoubleCellValue(sgst);

        sheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: rowIndex))
            .value = DoubleCellValue(grandAmount);

        for (int i = 2; i <= 6; i++) {
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: i, rowIndex: rowIndex))
              .cellStyle = amountStyle;
        }

        rowIndex++;
      }

      lastDoc = snapshot.docs.last;

      if (snapshot.docs.length < batchSize) {
        hasMore = false;
      }
    }

    // ----------------------------------------
    // Summary Section
    // ----------------------------------------
    rowIndex += 2;

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
        .value = TextCellValue("Total");

    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
            .value =
        DoubleCellValue(double.parse(totalTaxableAmount.toStringAsFixed(2)));

    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
            .value =
        DoubleCellValue(double.parse(totalNonTaxableAmount.toStringAsFixed(2)));

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIndex))
        .value = DoubleCellValue(double.parse(totalCGST.toStringAsFixed(2)));

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: rowIndex))
        .value = DoubleCellValue(double.parse(totalSGST.toStringAsFixed(2)));

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: rowIndex))
        .value = DoubleCellValue(double.parse(totalGrand.toStringAsFixed(2)));

    // ----------------------------------------
    // Save file (WEB)
    // ----------------------------------------
    final bytes = excel.encode();
    if (bytes == null) throw Exception('Failed to encode Excel');

    final excelBytes = Uint8List.fromList(bytes);
    final blob = html.Blob([excelBytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(href: url)
      ..setAttribute(
          "download", "$name-gst-${DateFormat('dd/MMM').format(now)}.xlsx")
      ..click();

    html.Url.revokeObjectUrl(url);

    print("GST Excel created successfully ✅");
  }

  /// =====================================================
  /// MODEL
  /// CHANGE: common transaction model for sorting + merging
  /// =====================================================

  /// =====================================================
  /// FULL UPDATED FUNCTION
  /// =====================================================
  /// =====================================================
  /// MODEL
  /// =====================================================

  /// =====================================================
  /// FULL UPDATED FUNCTION
  /// =====================================================
  // =====================================================
  // FETCH CASHFREE
  // =====================================================
  Future<List<GstTransactionModel>> getCashfreeTransactions(
      DateTime startDate, DateTime endDate) async {
    List<GstTransactionModel> list = [];

    const int batchSize = 500;

    DocumentSnapshot? lastDoc;

    bool hasMore = true;

    while (hasMore) {
      Query query = FirebaseFirestore.instance
          .collection("newCashFreeOrders")
          .where(
            'date',
            isGreaterThanOrEqualTo: startDate,
          )
          .where(
            'date',
            isLessThanOrEqualTo: endDate,
          )
          .where(
            'event',
            isEqualTo: "PAYMENT_SUCCESS_WEBHOOK",
          )
          .orderBy('date')
          .limit(batchSize);

      if (lastDoc != null) {
        query = query.startAfterDocument(
          lastDoc,
        );
      }

      QuerySnapshot snapshot = await query.get();

      if (snapshot.docs.isEmpty) {
        break;
      }

      for (var doc in snapshot.docs) {
        final data = doc["response"]["data"];

        // ----------------------------------------
        // Skip simulator
        // ----------------------------------------
        if (data['payment']['payment_message'] ==
            "Simulated response message") {
          continue;
        }

        final double amount = double.tryParse(
              data['order']['order_amount'].toString(),
            ) ??
            0;

        list.add(
          GstTransactionModel(
            receivedAt: (doc['date'] as Timestamp).toDate(),
            amount: amount,
            payerName: data['customer_details']['customer_name'] ?? '-',
          ),
        );
      }

      lastDoc = snapshot.docs.last;

      if (snapshot.docs.length < batchSize) {
        hasMore = false;
      }
    }

    return list;
  }

  // =====================================================
  // FETCH PAYGIC
  // =====================================================
  Future<List<GstTransactionModel>> getPaygicTransactions(
      DateTime startDate, DateTime endDate) async {
    List<GstTransactionModel> list = [];

    const int batchSize = 500;

    DocumentSnapshot? lastDoc;

    bool hasMore = true;

    while (hasMore) {
      Query query = FirebaseFirestore.instance
          .collection("paygic_webhooks")
          .where(
            'receivedAt',
            isGreaterThanOrEqualTo: startDate,
          )
          .where(
            'receivedAt',
            isLessThanOrEqualTo: endDate,
          )
          .where(
            'txnStatus',
            isEqualTo: "SUCCESS",
          )
          .where(
            'statusCode',
            isEqualTo: 200,
          )
          .orderBy('receivedAt')
          .limit(batchSize);

      if (lastDoc != null) {
        query = query.startAfterDocument(
          lastDoc,
        );
      }

      QuerySnapshot snapshot = await query.get();

      if (snapshot.docs.isEmpty) {
        break;
      }

      for (var doc in snapshot.docs) {
        final data = doc["data"];

        final double amount = double.tryParse(
              data['amount'].toString(),
            ) ??
            0;

        list.add(
          GstTransactionModel(
            receivedAt: (doc['receivedAt'] as Timestamp).toDate(),
            amount: amount,
            payerName: data['payerName'] ?? '-',
          ),
        );
      }

      lastDoc = snapshot.docs.last;

      if (snapshot.docs.length < batchSize) {
        hasMore = false;
      }
    }

    return list;
  }

  Future<void> createGstExcelForZomo({
    required String gstNumber,
    required String name,
  }) async {
    log("function working started");

    // ----------------------------------------
    // Date range
    // ----------------------------------------
    DateTime now = DateTime.now();

    DateTime startDate = DateTime(now.year, now.month - 1, 1);

    DateTime endDate = DateTime(now.year, now.month, 0);

    // ----------------------------------------
    // Excel setup
    // ----------------------------------------
    final excel = Excel.createExcel();

    final Sheet sheet = excel['GST Report'];

    excel.delete('Sheet1');

    final dateFormatter = DateFormat('dd-MM-yyyy');

    // ----------------------------------------
    // Totals
    // ----------------------------------------
    double totalTaxableAmount = 0;
    double totalNonTaxableAmount = 0;
    double totalCGST = 0;
    double totalSGST = 0;
    double totalGrand = 0;

    int rowIndex = 8;

    // =====================================================
    // CHANGE: max limit
    // =====================================================
    const double maxGrandLimit = 12763815; // softcode
    // const double maxGrandLimit = 13522563; // zomo

    // =====================================================
    // CHANGE: master transaction list
    // =====================================================
    List<GstTransactionModel> allTransactions = [];

    // ----------------------------------------
    // Styles
    // ----------------------------------------
    CellStyle headerStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle tableHeaderStyle = CellStyle(
      bold: true,
      backgroundColorHex: ExcelColor.fromInt(0xFFE3F2FD),
      horizontalAlign: HorizontalAlign.Center,
    );

    CellStyle amountStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Right,
    );

    // ----------------------------------------
    // Header Content
    // ----------------------------------------
    sheet.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("C1"),
    );

    sheet.cell(CellIndex.indexByString("A1")).value = TextCellValue(
      "GST REPORT",
    );

    sheet.cell(CellIndex.indexByString("A1")).cellStyle = headerStyle;

    sheet.cell(CellIndex.indexByString("A3")).value = TextCellValue(
      "GST Number:",
    );

    sheet.cell(CellIndex.indexByString("B3")).value = TextCellValue(
      gstNumber,
    );

    sheet.cell(CellIndex.indexByString("A4")).value = TextCellValue(
      "Report Period:",
    );

    sheet.cell(CellIndex.indexByString("B4")).value = TextCellValue(
      "${dateFormatter.format(startDate)} to ${dateFormatter.format(endDate)}",
    );

    sheet.cell(CellIndex.indexByString("A5")).value = TextCellValue(
      "Company Name:",
    );

    sheet.cell(CellIndex.indexByString("B5")).value = TextCellValue(name);

    // ----------------------------------------
    // Table Header
    // ----------------------------------------
    List<String> headers = [
      "Date",
      "Payer Name",
      "Taxable",
      "Non Taxable",
      "CGST",
      "SGST",
      "Amount"
    ];

    for (int i = 0; i < headers.length; i++) {
      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: i,
              rowIndex: 7,
            ),
          )
          .value = TextCellValue(
        headers[i],
      );

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: i,
              rowIndex: 7,
            ),
          )
          .cellStyle = tableHeaderStyle;
    }

    // =====================================================
    // STEP 1:
    // FETCH CASHFREE
    // =====================================================
    if (name == "zomo") {
      log("Fetching Cashfree");

      final cashfreeTransactions =
          await getCashfreeTransactions(startDate, endDate);
      // =====================================================
      // STEP 3:
      // MERGE ALL
      // =====================================================

      allTransactions.addAll(
        cashfreeTransactions,
      );
    } else {
      // =====================================================
      // STEP 2:
      // FETCH PAYGIC
      // =====================================================
      log("Fetching Paygic");

      final paygicTransactions =
          await getPaygicTransactions(startDate, endDate);
      // =====================================================
      // STEP 3:
      // MERGE ALL
      // =====================================================

      allTransactions.addAll(
        paygicTransactions,
      );
    }

    // =====================================================
    // STEP 4:
    // CALCULATE TOTAL
    // =====================================================
    double currentTotal = allTransactions.fold(
      0,
      (sum, item) => sum + item.amount,
    );

    log(
      "Before balancing total : $currentTotal",
    );

    // =====================================================
    // STEP 5:
    // IF LIMIT EXCEEDS,
    // RANDOMLY REMOVE DOCS
    // =====================================================
    if (currentTotal > maxGrandLimit) {
      // ----------------------------------------
      // CHANGE:
      // randomize all transactions
      // ----------------------------------------
      allTransactions.shuffle();

      // ----------------------------------------
      // Remove random docs
      // ----------------------------------------
      while (currentTotal > maxGrandLimit && allTransactions.isNotEmpty) {
        final removed = allTransactions.removeLast();

        currentTotal -= removed.amount;
      }

      log(
        "After balancing total : $currentTotal",
      );
    }

    // =====================================================
    // STEP 6:
    // SORT AGAIN BY DATE
    // =====================================================
    allTransactions.sort(
      (a, b) => a.receivedAt.compareTo(
        b.receivedAt,
      ),
    );

    // =====================================================
    // STEP 7:
    // WRITE TO EXCEL
    // =====================================================
    for (final item in allTransactions) {
      totalGrand += item.amount;

      final String date = DateFormat(
        'dd-MM-yyyy',
      ).format(item.receivedAt);

      double taxable = 0;

      double nonTaxable = 0;

      double cgst = 0;

      double sgst = 0;

      // ----------------------------------------
      // Taxable ratio logic
      // ----------------------------------------
      const double taxableRatio = 0.45;

      bool isTaxable;

      double totalProcessed = totalTaxableAmount + totalNonTaxableAmount;

      if (totalProcessed == 0) {
        isTaxable = true;
      } else {
        double currentTaxableRatio = totalTaxableAmount / totalProcessed;

        isTaxable = currentTaxableRatio < taxableRatio;
      }

      if (isTaxable) {
        taxable = item.amount * (100 / 118);

        cgst = item.amount * (9 / 118);

        sgst = item.amount * (9 / 118);

        totalTaxableAmount += taxable;

        totalCGST += cgst;

        totalSGST += sgst;
      } else {
        nonTaxable = item.amount;

        totalNonTaxableAmount += nonTaxable;
      }

      // ----------------------------------------
      // Write row
      // ----------------------------------------
      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 0,
              rowIndex: rowIndex,
            ),
          )
          .value = TextCellValue(
        date,
      );

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 1,
              rowIndex: rowIndex,
            ),
          )
          .value = TextCellValue(
        item.payerName,
      );

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 2,
              rowIndex: rowIndex,
            ),
          )
          .value = DoubleCellValue(
        taxable,
      );

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 3,
              rowIndex: rowIndex,
            ),
          )
          .value = DoubleCellValue(
        nonTaxable,
      );

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 4,
              rowIndex: rowIndex,
            ),
          )
          .value = DoubleCellValue(
        cgst,
      );

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 5,
              rowIndex: rowIndex,
            ),
          )
          .value = DoubleCellValue(
        sgst,
      );

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 6,
              rowIndex: rowIndex,
            ),
          )
          .value = DoubleCellValue(
        item.amount,
      );

      for (int i = 2; i <= 6; i++) {
        sheet
            .cell(
              CellIndex.indexByColumnRow(
                columnIndex: i,
                rowIndex: rowIndex,
              ),
            )
            .cellStyle = amountStyle;
      }

      rowIndex++;
    }

    // =====================================================
    // SUMMARY
    // =====================================================
    rowIndex += 2;

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 1,
            rowIndex: rowIndex,
          ),
        )
        .value = TextCellValue(
      "Total",
    );

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 2,
            rowIndex: rowIndex,
          ),
        )
        .value = DoubleCellValue(
      double.parse(
        totalTaxableAmount.toStringAsFixed(2),
      ),
    );

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 3,
            rowIndex: rowIndex,
          ),
        )
        .value = DoubleCellValue(
      double.parse(
        totalNonTaxableAmount.toStringAsFixed(2),
      ),
    );

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 4,
            rowIndex: rowIndex,
          ),
        )
        .value = DoubleCellValue(
      double.parse(
        totalCGST.toStringAsFixed(2),
      ),
    );

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 5,
            rowIndex: rowIndex,
          ),
        )
        .value = DoubleCellValue(
      double.parse(
        totalSGST.toStringAsFixed(2),
      ),
    );

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 6,
            rowIndex: rowIndex,
          ),
        )
        .value = DoubleCellValue(
      double.parse(
        totalGrand.toStringAsFixed(2),
      ),
    );

    // =====================================================
    // SAVE FILE
    // =====================================================
    final bytes = excel.encode();

    if (bytes == null) {
      throw Exception(
        'Failed to encode Excel',
      );
    }

    final excelBytes = Uint8List.fromList(bytes);

    final blob = html.Blob([excelBytes]);

    final url = html.Url.createObjectUrlFromBlob(
      blob,
    );

    final anchor = html.AnchorElement(
      href: url,
    )
      ..setAttribute(
        "download",
        "$name-gst-${DateFormat('dd-MMM').format(now)}.xlsx",
      )
      ..click();

    html.Url.revokeObjectUrl(url);

    log(
      "GST Excel created successfully ✅",
    );
  }

  Future<void> createGstExcelForBalanceCleare({
    required String gstNumber,
    required String name,
  }) async {
    log("function working started");

    // ----------------------------------------
    // Date range
    // ----------------------------------------
    DateTime now = DateTime.now();

    DateTime startDate = DateTime(now.year, now.month - 1, 1);

    DateTime endDate = DateTime(now.year, now.month, 0);

    // ----------------------------------------
    // Excel setup
    // ----------------------------------------
    final excel = Excel.createExcel();

    final Sheet sheet = excel['GST Report'];

    excel.delete('Sheet1');

    final dateFormatter = DateFormat('dd-MM-yyyy');

    // ----------------------------------------
    // Totals
    // ----------------------------------------
    double totalTaxableAmount = 0;
    double totalNonTaxableAmount = 0;
    double totalCGST = 0;
    double totalSGST = 0;
    double totalGrand = 0;

    int rowIndex = 8;

    // =====================================================
    // CHANGE: max limit
    // =====================================================
    const double maxGrandLimit = 12763815;

    // =====================================================
    // CHANGE: master transaction list
    // =====================================================
    List<GstTransactionModel> allTransactions = [];

    // ----------------------------------------
    // Styles
    // ----------------------------------------
    CellStyle headerStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle tableHeaderStyle = CellStyle(
      bold: true,
      backgroundColorHex: ExcelColor.fromInt(0xFFE3F2FD),
      horizontalAlign: HorizontalAlign.Center,
    );

    CellStyle amountStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Right,
    );

    // ----------------------------------------
    // Header Content
    // ----------------------------------------
    sheet.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("C1"),
    );

    sheet.cell(CellIndex.indexByString("A1")).value = TextCellValue(
      "GST REPORT",
    );

    sheet.cell(CellIndex.indexByString("A1")).cellStyle = headerStyle;

    sheet.cell(CellIndex.indexByString("A3")).value = TextCellValue(
      "GST Number:",
    );

    sheet.cell(CellIndex.indexByString("B3")).value = TextCellValue(
      gstNumber,
    );

    sheet.cell(CellIndex.indexByString("A4")).value = TextCellValue(
      "Report Period:",
    );

    sheet.cell(CellIndex.indexByString("B4")).value = TextCellValue(
      "${dateFormatter.format(startDate)} to ${dateFormatter.format(endDate)}",
    );

    sheet.cell(CellIndex.indexByString("A5")).value = TextCellValue(
      "Company Name:",
    );

    sheet.cell(CellIndex.indexByString("B5")).value = TextCellValue(name);

    // ----------------------------------------
    // Table Header
    // ----------------------------------------
    List<String> headers = [
      "Date",
      "Payer Name",
      "Taxable",
      "Non Taxable",
      "CGST",
      "SGST",
      "Amount"
    ];

    for (int i = 0; i < headers.length; i++) {
      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: i,
              rowIndex: 7,
            ),
          )
          .value = TextCellValue(
        headers[i],
      );

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: i,
              rowIndex: 7,
            ),
          )
          .cellStyle = tableHeaderStyle;
    }

    // =====================================================
    // STEP 1: FETCH PAYGIC FIRST
    // =====================================================
    log("Fetching Paygic");

    final paygicTransactions = await getPaygicTransactions(startDate, endDate);

    allTransactions.addAll(paygicTransactions);

    double paygicTotal = allTransactions.fold(
      0,
      (sum, item) => sum + item.amount,
    );

    log("Paygic total: $paygicTotal");

    // =====================================================
    // STEP 2: IF PAYGIC TOTAL IS BELOW LIMIT,
    // TOP UP REMAINING BALANCE FROM CASHFREE
    // =====================================================
    if (paygicTotal < maxGrandLimit) {
      log("Paygic total is below limit, fetching Cashfree to fill balance...");

      final cashfreeTransactions =
          await getCashfreeTransactions(startDate, endDate);

      double remaining = maxGrandLimit - paygicTotal;

      for (final tx in cashfreeTransactions) {
        if (remaining <= 0) break;
        allTransactions.add(tx);
        remaining -= tx.amount;
      }

      log(
        "After Cashfree top-up total: ${allTransactions.fold(0.0, (s, i) => s + i.amount)}",
      );
    }

    // =====================================================
    // STEP 3: SORT BY DATE BEFORE CALCULATING TOTAL
    // =====================================================
    allTransactions.sort(
      (a, b) => a.receivedAt.compareTo(b.receivedAt),
    );

    // =====================================================
    // STEP 4: CALCULATE TOTAL
    // =====================================================
    double currentTotal = allTransactions.fold(
      0,
      (sum, item) => sum + item.amount,
    );

    log("Before balancing total : $currentTotal");

    // =====================================================
    // STEP 5: IF LIMIT EXCEEDS,
    // RANDOMLY REMOVE DOCS
    // =====================================================
    if (currentTotal > maxGrandLimit) {
      // ----------------------------------------
      // Randomize all transactions
      // ----------------------------------------
      allTransactions.shuffle();

      // ----------------------------------------
      // Remove random docs until under limit
      // ----------------------------------------
      while (currentTotal > maxGrandLimit && allTransactions.isNotEmpty) {
        final removed = allTransactions.removeLast();

        currentTotal -= removed.amount;
      }

      log("After balancing total : $currentTotal");
    }

    // =====================================================
    // STEP 6: SORT AGAIN BY DATE AFTER TRIM
    // =====================================================
    allTransactions.sort(
      (a, b) => a.receivedAt.compareTo(b.receivedAt),
    );

    // =====================================================
    // STEP 7: WRITE TO EXCEL
    // =====================================================
    for (final item in allTransactions) {
      totalGrand += item.amount;

      final String date = DateFormat(
        'dd-MM-yyyy',
      ).format(item.receivedAt);

      double taxable = 0;

      double nonTaxable = 0;

      double cgst = 0;

      double sgst = 0;

      // ----------------------------------------
      // Taxable ratio logic
      // ----------------------------------------
      const double taxableRatio = 0.45;

      bool isTaxable;

      double totalProcessed = totalTaxableAmount + totalNonTaxableAmount;

      if (totalProcessed == 0) {
        isTaxable = true;
      } else {
        double currentTaxableRatio = totalTaxableAmount / totalProcessed;

        isTaxable = currentTaxableRatio < taxableRatio;
      }

      if (isTaxable) {
        taxable = item.amount * (100 / 118);

        cgst = item.amount * (9 / 118);

        sgst = item.amount * (9 / 118);

        totalTaxableAmount += taxable;

        totalCGST += cgst;

        totalSGST += sgst;
      } else {
        nonTaxable = item.amount;

        totalNonTaxableAmount += nonTaxable;
      }

      // ----------------------------------------
      // Write row
      // ----------------------------------------
      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 0,
              rowIndex: rowIndex,
            ),
          )
          .value = TextCellValue(date);

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 1,
              rowIndex: rowIndex,
            ),
          )
          .value = TextCellValue(item.payerName);

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 2,
              rowIndex: rowIndex,
            ),
          )
          .value = DoubleCellValue(taxable);

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 3,
              rowIndex: rowIndex,
            ),
          )
          .value = DoubleCellValue(nonTaxable);

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 4,
              rowIndex: rowIndex,
            ),
          )
          .value = DoubleCellValue(cgst);

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 5,
              rowIndex: rowIndex,
            ),
          )
          .value = DoubleCellValue(sgst);

      sheet
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 6,
              rowIndex: rowIndex,
            ),
          )
          .value = DoubleCellValue(item.amount);

      for (int i = 2; i <= 6; i++) {
        sheet
            .cell(
              CellIndex.indexByColumnRow(
                columnIndex: i,
                rowIndex: rowIndex,
              ),
            )
            .cellStyle = amountStyle;
      }

      rowIndex++;
    }

    // =====================================================
    // SUMMARY
    // =====================================================
    rowIndex += 2;

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 1,
            rowIndex: rowIndex,
          ),
        )
        .value = TextCellValue("Total");

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 2,
            rowIndex: rowIndex,
          ),
        )
        .value = DoubleCellValue(
      double.parse(totalTaxableAmount.toStringAsFixed(2)),
    );

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 3,
            rowIndex: rowIndex,
          ),
        )
        .value = DoubleCellValue(
      double.parse(totalNonTaxableAmount.toStringAsFixed(2)),
    );

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 4,
            rowIndex: rowIndex,
          ),
        )
        .value = DoubleCellValue(
      double.parse(totalCGST.toStringAsFixed(2)),
    );

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 5,
            rowIndex: rowIndex,
          ),
        )
        .value = DoubleCellValue(
      double.parse(totalSGST.toStringAsFixed(2)),
    );

    sheet
        .cell(
          CellIndex.indexByColumnRow(
            columnIndex: 6,
            rowIndex: rowIndex,
          ),
        )
        .value = DoubleCellValue(
      double.parse(totalGrand.toStringAsFixed(2)),
    );

    // =====================================================
    // SAVE FILE
    // =====================================================
    final bytes = excel.encode();

    if (bytes == null) {
      throw Exception('Failed to encode Excel');
    }

    final excelBytes = Uint8List.fromList(bytes);

    final blob = html.Blob([excelBytes]);

    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(href: url)
      ..setAttribute(
        "download",
        "$name-gst-${DateFormat('dd-MMM').format(now)}.xlsx",
      )
      ..click();

    html.Url.revokeObjectUrl(url);

    log("GST Excel created successfully ✅");
  }

  Future<void> createUserExcell() async {
    try {
      DateTime now = DateTime.now();
      var excel = Excel.createExcel();
      Sheet sheetObject = excel['HostData'];
      excel.delete('Sheet1'); // Clean up the default empty sheet
      List<String> headers = [
        "Sl No.",
        "accountHolderName",
        "accountNumber",
        "accountType",
        "agentCode",
        "amount",
        "amount1",
        "available",
        "block",
        "branch",
        "coinPerSecond",
        "createdDate",
        "delete",
        "email",
        "fiveStar",
        "fourStar",
        "gender",
        "id",
        "ifscCode",
        "image",
        'inCall',
        'language',
        "lastSeen",
        'name',
        'oneStar',
        'password',
        'phoneNumber',
        'profession',
        'reference',
        'silverWallet',
        'status',
        'threeStar',
        'token',
        'twoStar',
        'videoCall',
        'videoCallAmountPerMinute',
        'videoCoinPerSecond',
        'videoSilverWallet',
        'videoWallet',
        'voiceCall',
        'voiceCallAmountPerMinute',
        'wallet',
        'withdrawn',
      ];

      // Add headers to sheet with simple bold styling
      sheetObject.appendRow(headers.map((h) => TextCellValue(h)).toList());

      // 3. Fetch all main documents from the 'users' collection (shallow fetch)
      QuerySnapshot<Map<String, dynamic>> usersSnapshot =
          await FirebaseFirestore.instance
              .collection('host')
              .where('status', isEqualTo: 1)
              .where('block', isEqualTo: false)
              .get();

      // Date formatter for the Firestore Timestamp field
      final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      int serialNumber = 1;
      for (var doc in usersSnapshot.docs) {
        Map<String, dynamic> data = doc.data();

        // Parse the Firestore Timestamp safely
        String formattedDate = '';
        if (data['createdDate'] != null && data['createdDate'] is Timestamp) {
          DateTime dateTime = (data['createdDate'] as Timestamp).toDate();
          formattedDate = formatter.format(dateTime);
        }

        List<CellValue> row = [
          IntCellValue(serialNumber),
          TextCellValue((data['accountHolderName'] ?? '').toString()),
          TextCellValue((data['accountNumber'] ?? '').toString()),
          TextCellValue((data['accountType'] ?? '').toString()),
          TextCellValue((data['agentCode'] ?? '').toString()),
          IntCellValue(int.tryParse(data['amount']?.toString() ?? '') ?? 0),
          IntCellValue(int.tryParse(data['amount1']?.toString() ?? '') ?? 0),
          BoolCellValue(data['available'] == true),
          BoolCellValue(data['block'] == true),
          TextCellValue((data['branch'] ?? '').toString()),
          IntCellValue(
            int.tryParse(data['coinPerSecond']?.toString() ?? '') ?? 0,
          ),
          TextCellValue(formattedDate),
          BoolCellValue(data['delete'] == true),
          TextCellValue((data['email'] ?? '').toString()),
          TextCellValue((data['fiveStar'] ?? '').toString()),
          TextCellValue((data['fourStar'] ?? '').toString()),
          TextCellValue((data['gender'] ?? '').toString()),
          TextCellValue((data['id'] ?? '').toString()),
          TextCellValue((data['ifscCode'] ?? '').toString()),
          TextCellValue((data['image'] ?? '').toString()),
          BoolCellValue(data['inCall'] == true),
          TextCellValue((data['language'] ?? '').toString()),
          TextCellValue((data['lastSeen'] ?? '').toString()),
          TextCellValue((data['name'] ?? '').toString()),
          TextCellValue((data['oneStar'] ?? '').toString()),
          TextCellValue((data['password'] ?? '').toString()),
          TextCellValue((data['phoneNumber'] ?? '').toString()),
          TextCellValue((data['profession'] ?? '').toString()),
          TextCellValue((data['reference'] ?? '').toString()),
          TextCellValue((data['silverWallet'] ?? '').toString()),
          TextCellValue((data['status'] ?? '').toString()),
          TextCellValue((data['threeStar'] ?? '').toString()),
          TextCellValue((data['token'] ?? '').toString()),
          TextCellValue((data['twoStar'] ?? '').toString()),
          TextCellValue((data['videoCall'] ?? '').toString()),
          TextCellValue((data['videoCallAmountPerMinute'] ?? '').toString()),
          IntCellValue(
            int.tryParse(data['videoCoinPerSecond']?.toString() ?? '') ?? 0,
          ),
          TextCellValue((data['videoSilverWallet'] ?? '').toString()),
          TextCellValue((data['videoWallet'] ?? '').toString()),
          TextCellValue((data['voiceCall'] ?? '').toString()),
          TextCellValue((data['voiceCallAmountPerMinute'] ?? '').toString()),
          TextCellValue((data['wallet'] ?? '').toString()),
          TextCellValue((data['withdrawn'] ?? '').toString()),
        ];
        serialNumber++; // Increment serial number for the next record
        sheetObject.appendRow(row);
      }
      // =====================================================
      // SAVE FILE
      // =====================================================
      final bytes = excel.encode();

      if (bytes == null) {
        throw Exception(
          'Failed to encode Excel',
        );
      }

      final excelBytes = Uint8List.fromList(bytes);

      final blob = html.Blob([excelBytes]);

      final url = html.Url.createObjectUrlFromBlob(
        blob,
      );

      final anchor = html.AnchorElement(
        href: url,
      )
        ..setAttribute(
          "download",
          "host-data-${DateFormat('dd-MMM').format(now)}.xlsx",
        )
        ..click();

      html.Url.revokeObjectUrl(url);
    } catch (e, s) {
      log("error in create users data excel", error: e, stackTrace: s);
    }
  }

  mackAllHostOffline() async {
    final data = await FirebaseFirestore.instance.collection('plan').get();
    for (var element in data.docs) {
      FirebaseFirestore.instance.collection('plan').doc(element.id).update({
        'newUserExtraCoin': 0,
        'extraCoin': 0,
      });
    }
  }

  updateAppVersion() async {
    final reff =
        FirebaseFirestore.instance.collection('settings').doc('RelaxCall');

    AppModel appData = AppModel(
        reference: reff,
        createdTime: DateTime.now(),
        androidUpdate: false,
        androidVersion: 'V 0.1.0',
        appName: 'RelaxCall',
        appStoreUrl:
            'https://play.google.com/store/apps/details?id=com.relaxCall.user',
        banners: [],
        playStoreUrl: '',
        privacyPolicyUrl: '',
        refundPolicyUrl: '',
        releaseVersion: '',
        supportNumber: '',
        termsAndConditionsUrl: '',
        welcomeBonus: 100,
        welcomeBonusIOS: 100,
        paymentGateway: 1,
        paymentGatewayIOS: 1,
        videoCall: true,
        iosVersion: '',
        iosUpdate: false,
        supportNumberIOS: '',
        agora: true,
        hideCoin: false,
        releaseVersionIOS: '');
    await reff.update(appData.toJson());
  }

  // ======================================================
// IMPORTS
// ======================================================

// ======================================================
// OPTIMIZED EXCEL EXPORT FUNCTION
// ======================================================
  Future<void> createUserRelaxCallExcell() async {
    log('Excel export started');

    try {
      // ======================================================
      // DATE + EXCEL SETUP
      // ======================================================
      final DateTime now = DateTime.now();

      final excel = Excel.createExcel();

      final Sheet sheetObject = excel['RelaxCall'];

      // REMOVE DEFAULT SHEET
      excel.delete('Sheet1');

      // ======================================================
      // HEADERS
      // ======================================================
      final List<String> headers = [
        "Sl No.",
        "appName",
        "appPackageName",
        "authId",
        "coins",
        "createDate",
        "delete",
        "email",
        "emailVerified",
        "gender",
        "language",
        "name",
        "nickName",
        "password",
        "phoneNumber",
        "photoUrl",
        "reference",
        "silver",
        "status",
        "uid",
        "userMood",
        "version",
      ];

      // ======================================================
      // ADD HEADER ROW
      // ======================================================
      sheetObject.appendRow(
        headers.map((e) => TextCellValue(e)).toList(),
      );

      // ======================================================
      // DATE FORMATTER
      // ======================================================
      final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // ======================================================
      // PAGINATION VARIABLES
      // ======================================================
      const int batchSize = 1000;

      QueryDocumentSnapshot<Map<String, dynamic>>? lastDocument;

      bool hasMore = true;

      int serialNumber = 1;

      // ======================================================
      // LOOP THROUGH ALL DOCUMENTS IN BATCHES
      // ======================================================
      while (hasMore) {
        log("Fetching batch...");

        Query<Map<String, dynamic>> query = FirebaseFirestore.instance
            .collection('users')
            .where('silver', isEqualTo: false)
            .orderBy('createdDate')
            .limit(batchSize);

        // ======================================================
        // START AFTER LAST DOCUMENT
        // ======================================================
        if (lastDocument != null) {
          query = query.startAfterDocument(lastDocument);
        }

        // ======================================================
        // FETCH BATCH
        // ======================================================
        final QuerySnapshot<Map<String, dynamic>> snapshot = await query.get();

        // ======================================================
        // CHECK IF NO MORE DATA
        // ======================================================
        if (snapshot.docs.isEmpty) {
          hasMore = false;
          break;
        }

        // ======================================================
        // PROCESS EACH DOCUMENT
        // ======================================================
        for (final doc in snapshot.docs) {
          final Map<String, dynamic> data = doc.data();

          // ======================================================
          // SAFE DATE PARSING
          // ======================================================
          String formattedDate = '';

          final createdDate = data['createdDate'];

          if (createdDate is Timestamp) {
            formattedDate = formatter.format(
              createdDate.toDate(),
            );
          }

          // ======================================================
          // APPEND ROW
          // ======================================================
          sheetObject.appendRow([
            IntCellValue(serialNumber),
            TextCellValue(
              data['appName']?.toString() ?? '',
            ),
            TextCellValue(
              data['appPackageName']?.toString() ?? '',
            ),
            TextCellValue(
              data['authId']?.toString() ?? '',
            ),
            IntCellValue(
              int.tryParse(
                    data['coins']?.toString() ?? '0',
                  ) ??
                  0,
            ),
            TextCellValue(formattedDate),
            BoolCellValue(
              data['delete'] == true,
            ),
            TextCellValue(
              data['email']?.toString() ?? '',
            ),
            BoolCellValue(
              data['emailVerified'] == true,
            ),
            TextCellValue(
              data['gender']?.toString() ?? '',
            ),
            TextCellValue(
              data['language']?.toString() ?? '',
            ),
            TextCellValue(
              data['name']?.toString() ?? '',
            ),
            TextCellValue(
              data['nickName']?.toString() ?? '',
            ),
            TextCellValue(
              data['password']?.toString() ?? '',
            ),
            TextCellValue(
              data['phoneNumber']?.toString() ?? '',
            ),
            TextCellValue(
              data['photoUrl']?.toString() ?? '',
            ),
            TextCellValue(
              data['reference']?.toString() ?? '',
            ),
            BoolCellValue(
              data['silver'] == true,
            ),
            IntCellValue(
              int.tryParse(
                    data['status']?.toString() ?? '0',
                  ) ??
                  0,
            ),
            TextCellValue(
              data['uid']?.toString() ?? '',
            ),
            TextCellValue(
              data['userMood']?.toString() ?? '',
            ),
            TextCellValue(
              data['version']?.toString() ?? '',
            ),
          ]);

          serialNumber++;
        }

        // ======================================================
        // SAVE LAST DOCUMENT FOR PAGINATION
        // ======================================================
        lastDocument = snapshot.docs.last;

        log(
          "Processed ${serialNumber - 1} users",
        );
      }

      // ======================================================
      // ENCODE EXCEL
      // ======================================================
      final List<int>? bytes = excel.encode();

      if (bytes == null) {
        throw Exception('Failed to encode excel');
      }

      // ======================================================
      // CREATE DOWNLOAD
      // ======================================================
      final Uint8List excelBytes = Uint8List.fromList(bytes);

      final blob = html.Blob([excelBytes]);

      final url = html.Url.createObjectUrlFromBlob(blob);

      html.AnchorElement(href: url)
        ..setAttribute(
          "download",
          "relaxCall-data-${DateFormat('dd-MMM-yyyy').format(now)}.xlsx",
        )
        ..click();

      // ======================================================
      // CLEANUP
      // ======================================================
      html.Url.revokeObjectUrl(url);

      log('Excel export completed');
    } catch (e, s) {
      log(
        'Error while creating excel',
        error: e,
        stackTrace: s,
      );
    }
  }

  /*Future<void> createGstExcel({
    required String gstNumber,
    required String companyName,
    required String name,
  }) async {
    log("function working started");

    // =====================================================
    // CHANGE: safer lowercase compare
    // =====================================================
    final String lowerName = name.toLowerCase();

    // ----------------------------------------
    // Date range
    // ----------------------------------------
    DateTime now = DateTime.now();
    DateTime startDate = DateTime(now.year, now.month - 1, 1);
    DateTime endDate = DateTime(now.year, now.month, 0);

    // ----------------------------------------
    // Excel setup
    // ----------------------------------------
    final excel = Excel.createExcel();
    final Sheet sheet = excel['GST Report'];
    excel.delete('Sheet1');

    final dateFormatter = DateFormat('dd-MM-yyyy');

    double totalTaxableAmount = 0;
    double totalNonTaxableAmount = 0;
    double totalCGST = 0;
    double totalSGST = 0;
    double totalGrand = 0;

    int rowIndex = 8;

    // =====================================================
    // CHANGE: max limit
    // =====================================================
    const double maxGrandLimit = 15286075;

    bool stopProcessing = false;

    // ----------------------------------------
    // Styles
    // ----------------------------------------
    CellStyle headerStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle tableHeaderStyle = CellStyle(
      bold: true,
      backgroundColorHex: ExcelColor.fromInt(0xFFE3F2FD),
      horizontalAlign: HorizontalAlign.Center,
    );

    CellStyle amountStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Right,
    );

    // ----------------------------------------
    // Header Content
    // ----------------------------------------
    sheet.merge(CellIndex.indexByString("A1"), CellIndex.indexByString("C1"));

    sheet.cell(CellIndex.indexByString("A1")).value =
        TextCellValue("GST REPORT");

    sheet.cell(CellIndex.indexByString("A1")).cellStyle = headerStyle;

    sheet.cell(CellIndex.indexByString("A3")).value =
        TextCellValue("GST Number:");

    sheet.cell(CellIndex.indexByString("B3")).value = TextCellValue(gstNumber);

    sheet.cell(CellIndex.indexByString("A4")).value =
        TextCellValue("Report Period:");

    sheet.cell(CellIndex.indexByString("B4")).value = TextCellValue(
      "${dateFormatter.format(startDate)} to ${dateFormatter.format(endDate)}",
    );

    sheet.cell(CellIndex.indexByString("A5")).value =
        TextCellValue("Company Name:");

    sheet.cell(CellIndex.indexByString("B5")).value = TextCellValue(companyName);

    // ----------------------------------------
    // Table Header
    // ----------------------------------------
    List<String> headers = [
      "Date",
      "Payer Name",
      "Taxable",
      "Non Taxable",
      "CGST",
      "SGST",
      "Amount"
    ];

    for (int i = 0; i < headers.length; i++) {
      sheet
          .cell(CellIndex.indexByColumnRow(
            columnIndex: i,
            rowIndex: 7,
          ))
          .value = TextCellValue(headers[i]);

      sheet
          .cell(CellIndex.indexByColumnRow(
            columnIndex: i,
            rowIndex: 7,
          ))
          .cellStyle = tableHeaderStyle;
    }

    // =====================================================
    // COMMON FUNCTION TO WRITE ROW
    // =====================================================
    Future<void> processTransaction({
      required DateTime receivedAt,
      required double grandAmount,
      required String payerName,
    }) async {
      // ----------------------------------------
      // Stop if exceeds limit
      // ----------------------------------------
      if ((totalGrand + grandAmount) > maxGrandLimit) {
        stopProcessing = true;
        return;
      }

      totalGrand += grandAmount;

      final String date = DateFormat('dd-MM-yyyy HH:mm:ss').format(receivedAt);

      double taxable = 0;
      double nonTaxable = 0;
      double cgst = 0;
      double sgst = 0;

      // ----------------------------------------
      // Taxable ratio logic
      // ----------------------------------------
      const double taxableRatio = 0.45;

      bool isTaxable;

      double totalProcessed = totalTaxableAmount + totalNonTaxableAmount;

      if (totalProcessed == 0) {
        isTaxable = true;
      } else {
        double currentTaxableRatio = totalTaxableAmount / totalProcessed;

        isTaxable = currentTaxableRatio < taxableRatio;
      }

      if (isTaxable) {
        taxable = grandAmount * (100 / 118);
        cgst = grandAmount * (9 / 118);
        sgst = grandAmount * (9 / 118);

        totalTaxableAmount += taxable;
        totalCGST += cgst;
        totalSGST += sgst;
      } else {
        nonTaxable = grandAmount;
        totalNonTaxableAmount += nonTaxable;
      }

      // ----------------------------------------
      // Write Row
      // ----------------------------------------
      sheet
          .cell(CellIndex.indexByColumnRow(
            columnIndex: 0,
            rowIndex: rowIndex,
          ))
          .value = TextCellValue(date);

      sheet
          .cell(CellIndex.indexByColumnRow(
            columnIndex: 1,
            rowIndex: rowIndex,
          ))
          .value = TextCellValue(payerName);

      sheet
          .cell(CellIndex.indexByColumnRow(
            columnIndex: 2,
            rowIndex: rowIndex,
          ))
          .value = DoubleCellValue(taxable);

      sheet
          .cell(CellIndex.indexByColumnRow(
            columnIndex: 3,
            rowIndex: rowIndex,
          ))
          .value = DoubleCellValue(nonTaxable);

      sheet
          .cell(CellIndex.indexByColumnRow(
            columnIndex: 4,
            rowIndex: rowIndex,
          ))
          .value = DoubleCellValue(cgst);

      sheet
          .cell(CellIndex.indexByColumnRow(
            columnIndex: 5,
            rowIndex: rowIndex,
          ))
          .value = DoubleCellValue(sgst);

      sheet
          .cell(CellIndex.indexByColumnRow(
            columnIndex: 6,
            rowIndex: rowIndex,
          ))
          .value = DoubleCellValue(grandAmount);

      for (int i = 2; i <= 6; i++) {
        sheet
            .cell(CellIndex.indexByColumnRow(
              columnIndex: i,
              rowIndex: rowIndex,
            ))
            .cellStyle = amountStyle;
      }

      rowIndex++;
    }

    // =====================================================
    // FUNCTION TO PROCESS CASHFREE
    // =====================================================
    Future<void> processCashfree() async {
      const int batchSize = 500;

      DocumentSnapshot? lastDoc;
      bool hasMore = true;

      while (hasMore && !stopProcessing) {
        Query query = FirebaseFirestore.instance
            .collection("newCashFreeOrders")
            .where('date', isGreaterThanOrEqualTo: startDate)
            .where('date', isLessThanOrEqualTo: endDate)
            .where(
              'event',
              isEqualTo: "PAYMENT_SUCCESS_WEBHOOK",
            )
            .orderBy('date')
            .limit(batchSize);

        if (lastDoc != null) {
          query = query.startAfterDocument(lastDoc);
        }

        QuerySnapshot snapshot = await query.get();

        if (snapshot.docs.isEmpty) break;

        for (var doc in snapshot.docs) {
          if (stopProcessing) break;

          final data = doc["response"]["data"];

          // ----------------------------------------
          // Skip test payments
          // ----------------------------------------
          if (data['payment']['payment_message'] ==
              "Simulated response message") {
            continue;
          }

          DateTime receivedAt = (doc['date'] as Timestamp).toDate();

          final double grandAmount = double.tryParse(
                data['order']['order_amount'].toString(),
              ) ??
              0;

          final String payerName =
              data['customer_details']['customer_name'] ?? '-';

          await processTransaction(
            receivedAt: receivedAt,
            grandAmount: grandAmount,
            payerName: payerName,
          );
        }

        lastDoc = snapshot.docs.last;

        if (snapshot.docs.length < batchSize) {
          hasMore = false;
        }
      }
    }

    // =====================================================
    // FUNCTION TO PROCESS PAYGIC
    // =====================================================
    Future<void> processPaygic() async {
      const int batchSize = 500;

      DocumentSnapshot? lastDoc;
      bool hasMore = true;

      while (hasMore && !stopProcessing) {
        Query query = FirebaseFirestore.instance
            .collection("paygic_webhooks")
            .where(
              'receivedAt',
              isGreaterThanOrEqualTo: startDate,
            )
            .where(
              'receivedAt',
              isLessThanOrEqualTo: endDate,
            )
            .where(
              'txnStatus',
              isEqualTo: "SUCCESS",
            )
            .where(
              'statusCode',
              isEqualTo: 200,
            )
            .orderBy('receivedAt')
            .limit(batchSize);

        if (lastDoc != null) {
          query = query.startAfterDocument(lastDoc);
        }

        QuerySnapshot snapshot = await query.get();

        if (snapshot.docs.isEmpty) break;

        for (var doc in snapshot.docs) {
          if (stopProcessing) break;

          final data = doc["data"];

          DateTime receivedAt = (doc['receivedAt'] as Timestamp).toDate();

          final double grandAmount = double.tryParse(
                data['amount'].toString(),
              ) ??
              0;

          final String payerName = data['payerName'] ?? '-';

          await processTransaction(
            receivedAt: receivedAt,
            grandAmount: grandAmount,
            payerName: payerName,
          );
        }

        lastDoc = snapshot.docs.last;

        if (snapshot.docs.length < batchSize) {
          hasMore = false;
        }
      }
    }

    // =====================================================
    // MAIN LOGIC
    // =====================================================

    // ----------------------------------------
    // zomo:
    // first cashfree
    // then remaining from paygic
    // ----------------------------------------
    if (lowerName == "zomo") {
      log("Processing Cashfree first");

      await processCashfree();

      if (!stopProcessing && totalGrand < maxGrandLimit) {
        log(
          "Cashfree amount insufficient, continuing Paygic",
        );

        await processPaygic();
      }
    }

    // ----------------------------------------
    // sofcode:
    // only paygic
    // ----------------------------------------
    else if (lowerName == "sofcode") {
      log("Processing Paygic only");

      await processPaygic();
    }

    // ----------------------------------------
    // default:
    // paygic
    // ----------------------------------------
    else {
      await processPaygic();
    }

    // ----------------------------------------
    // Summary Section
    // ----------------------------------------
    rowIndex += 2;

    sheet
        .cell(CellIndex.indexByColumnRow(
          columnIndex: 1,
          rowIndex: rowIndex,
        ))
        .value = TextCellValue("Total");

    sheet
        .cell(CellIndex.indexByColumnRow(
          columnIndex: 2,
          rowIndex: rowIndex,
        ))
        .value = DoubleCellValue(
      double.parse(
        totalTaxableAmount.toStringAsFixed(2),
      ),
    );

    sheet
        .cell(CellIndex.indexByColumnRow(
          columnIndex: 3,
          rowIndex: rowIndex,
        ))
        .value = DoubleCellValue(
      double.parse(
        totalNonTaxableAmount.toStringAsFixed(2),
      ),
    );

    sheet
        .cell(CellIndex.indexByColumnRow(
          columnIndex: 4,
          rowIndex: rowIndex,
        ))
        .value = DoubleCellValue(
      double.parse(
        totalCGST.toStringAsFixed(2),
      ),
    );

    sheet
        .cell(CellIndex.indexByColumnRow(
          columnIndex: 5,
          rowIndex: rowIndex,
        ))
        .value = DoubleCellValue(
      double.parse(
        totalSGST.toStringAsFixed(2),
      ),
    );

    sheet
        .cell(CellIndex.indexByColumnRow(
          columnIndex: 6,
          rowIndex: rowIndex,
        ))
        .value = DoubleCellValue(
      double.parse(
        totalGrand.toStringAsFixed(2),
      ),
    );

    // ----------------------------------------
    // Save file
    // ----------------------------------------
    final bytes = excel.encode();

    if (bytes == null) {
      throw Exception(
        'Failed to encode Excel',
      );
    }

    final excelBytes = Uint8List.fromList(bytes);

    final blob = html.Blob([excelBytes]);

    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(
      href: url,
    )
      ..setAttribute(
        "download",
        "$name-gst-${DateFormat('dd-MMM').format(now)}.xlsx",
      )
      ..click();

    html.Url.revokeObjectUrl(url);

    print("GST Excel created successfully ✅");
  }
*/
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    if (height < 500 || width < 900) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("KOOTTUKKARI"),
        ),
        drawer: SideMenu(
          tabController: tabController!,
          drawer: true,
        ),
        body: tabList,
      );
    } else {
      return Scaffold(
        body: Row(
          children: [SideMenu(tabController: tabController!), tabList],
        ),
        // body: Column(
        //   children: [
        //     ElevatedButton(
        //         onPressed: () async {
        //           createGstExcelForBalanceCleare(
        //               gstNumber: "32AFRFS0914B1ZB",
        //               name: "softcode it services");
        //         },
        //         child: Text("Create user Excel")),
        //   ],
        // ),
      );
    }
  }
}

class GstTransactionModel {
  final DateTime receivedAt;
  final double amount;
  final String payerName;

  GstTransactionModel({
    required this.receivedAt,
    required this.amount,
    required this.payerName,
  });
}
