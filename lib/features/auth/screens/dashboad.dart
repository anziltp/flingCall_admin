import 'dart:convert';
import 'dart:developer';
import 'dart:html' as html;
import 'dart:typed_data';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart' as ex;
import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/features/auth/controller/auth_controller.dart';
import 'package:hello_talk_admin/features/auth/screens/sidemenu.dart';
import 'package:hello_talk_admin/features/history/controller/wallet_controller.dart';
import 'package:hello_talk_admin/features/host/controller/host_controller.dart';
import 'package:hello_talk_admin/features/plan/controller/plan_controller.dart';
import 'package:hello_talk_admin/features/users/controller/user_controller.dart';
import 'package:hello_talk_admin/main.dart';
import 'package:hello_talk_admin/models/call_model.dart';
import 'package:intl/intl.dart';
import 'package:rounded_loading_button_plus/rounded_loading_button.dart';

class Dashboard extends ConsumerStatefulWidget {
  final TabController tabController;
  const Dashboard({super.key, required this.tabController});

  @override
  ConsumerState<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends ConsumerState<Dashboard> with SingleTickerProviderStateMixin {
  late AnimationController _bgAnimController;

  @override
  void initState() {
    super.initState();
    _bgAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _bgAnimController.dispose();
    super.dispose();
  }

  List userData = [];
  // getUserCount() async {
  //   var data = await FirebaseFirestore.instance
  //       .collection('users')
  //       .where('coins', isEqualTo: 300)
  //       .where('silver', isEqualTo: false)
  //       .where("createDate",
  //           isGreaterThan: DateTime(now.year, now.month, 08, 0, 0, 0))
  //       .get();
  //   print('object');
  //   userData = List.generate(
  //     data.docs.length,
  //     (index) {
  //       // bool silver = data.docs[index].data().containsKey('silver');
  //       return '${data.docs[index].get("uid")}, ${data.docs[index].get("createDate")}';
  //     },
  //   );
  //   setState(() {});
  // }

  final RoundedLoadingButtonController _btnController =
      RoundedLoadingButtonController();
  Future<void> createPayoutBatch() async {
    // try {
    final firestore = FirebaseFirestore.instance;

    // Step 1: Get all hosts
    // final hostSnapshot = await firestore
    //     .collection('host')
    //     .where('status', isEqualTo: 1)
    //     .where('block', isEqualTo: false)
    //     .get();
    // if (hostSnapshot.docs.isEmpty) {
    //   print("No hosts found.");
    //   return;
    // }

    // final batchId = const Uuid().v4(); // ✅ Fixed UUID
    final createdTime = DateTime.now();

    // List<PayOutModel> payouts = [];
    // double totalAmount = 0;
    // Step 3: Write as batch
    // final batch = firestore.batch();
    log("collection created");
    final payoutRef = firestore.collection('NewPayOutBatchNov').doc();
    payoutRef.set({
      "createdTime": createdTime,
      "reference": payoutRef,
      'batchId': payoutRef.id,
      'status': 0,
    });
    // batch.set(payoutRef, {
    //   "createdTime": createdTime,
    // });
    // // Step 2: Build PayOutModel list
    // for (var doc in hostSnapshot.docs) {
    //   HostModel data = HostModel.fromJson(doc.data());
    //   // Voice
    //   // final double voiceCoinPerSec =
    //   //     double.tryParse("${data.coinPerSecond}") ?? 0;
    //   // final double voiceCallAmountPerMinute =
    //   //     double.tryParse("${data.voiceCallAmountPerMinute}") ?? 0;
    //   final double voiceCoin = double.tryParse("${data.wallet}") ?? 0;

    //   // var minuteCoin = voiceCoinPerSec * 60;
    //   // var amountPerCoin =
    //   //     minuteCoin != 0 ? voiceCallAmountPerMinute / minuteCoin : 0;

    //   // double totalVoiceCallAmount = double.parse(
    //   //   ((voiceCoin * amountPerCoin).isNaN ? 0 : (voiceCoin * amountPerCoin))
    //   //       .toStringAsFixed(4),
    //   // );
    //   double totalVoiceCallAmount = voiceCoin * 3.5 / 180;
    //   // Video
    //   // final double videoCoinPerSecond =
    //   //     double.tryParse("${data.videoCoinPerSecond}") ?? 0;
    //   // final double videoCallAmountPerMinute =
    //   //     double.tryParse("${data.videoCallAmountPerMinute}") ?? 0;
    //   final double videoCoin = double.tryParse("${data.videoWallet}") ?? 0;

    //   // var minuteCoin1 = videoCoinPerSecond * 60;
    //   // var amountPerCoin1 =
    //   //     minuteCoin1 != 0 ? videoCallAmountPerMinute / minuteCoin1 : 0;

    //   // double totalVideoCallAmount = double.parse(
    //   //   ((videoCoin * amountPerCoin1).isNaN ? 0 : (videoCoin * amountPerCoin1))
    //   //       .toStringAsFixed(4),
    //   // );

    //   double totalVideoCallAmount = videoCoin * 10 / 1200;
    //   // Total amount for host
    //   final double amount = data.amount;
    //   totalAmount += amount;
    //   DocumentReference subdocRef =
    //       payoutRef.collection('PayOut').doc(data.id);
    //   PayOutModel subDoc = PayOutModel(
    //       totalAmount: amount,
    //       phone: data.phoneNumber,
    //       agentCode: data.agentCode,
    //       wallet: data.wallet,
    //       voiceCallAmountPerMinute: data.voiceCallAmountPerMinute,
    //       videoCallAmountPerMinute: data.videoCallAmountPerMinute,
    //       videoWallet: data.videoWallet,
    //       payOutRef: '',
    //       createdTime: createdTime,
    //       status: amount > 0 ? 0 : 1, // Default status
    //       amount: data.amount,
    //       hostName: data.name,
    //       hostId: data.id,
    //       coinPerSecond: data.coinPerSecond,
    //       videoCoinPerSecond: data.videoCoinPerSecond,
    //       search: setSearchParam(
    //           '${data.name} ${data.phoneNumber} ${data.id} ${data.email}'));
    //   log("j");
    //   subdocRef.set(subDoc.toJson());
    //   log("k");

    //   HostModel user = data.copyWith(
    //     wallet: 0,
    //     videoWallet: 0,
    //   );
    //   if (amount > 0) {
    //     ref.watch(userControllerProvider.notifier).withdrawCoin(
    //         narration: 'Call Amount Withdrawn',
    //         context: context,
    //         hostData: user,
    //         withdrawCoin: int.tryParse(data.wallet.toString()) ?? 0,
    //         adminId: ref.watch(adminProvider)!.id);
    //   }
    // }
    // // Step 4: Create BatchModel
    // final batchModel = BatchModel(
    //   createdTime: createdTime,
    //   status: 0,
    //   amount: totalAmount,
    //   batchId: payoutRef.id,
    //   // payOutModel: payouts,
    // );
    // batch.set(payoutRef, batchModel.toJson());
    // await batch.commit();
    // // for (var a in hostSnapshot.docs) {
    // // }
    // _btnController.success();
    // Future.delayed(
    //   const Duration(seconds: 1),
    //   () {
    //     _btnController.reset();
    //     exportPayoutExcel(payoutRef.id);
    //   },
    // );
    // return showSnackBarOfSuccess(
    //     context, 'Payout batch created successfully ');
    // // print("✅ Payout batch created successfully with ID: ");
    // } catch (e, s) {
    //   _btnController.error();
    //   return showSnackBarOfFailure(
    //       context, 'something went wrong, error is $e');
    // }
    await createPayoutBatchOnCreate(payoutRef);
    _btnController.success();
  }

  /// Helper: split list into chunks safely
  List<List<T>> chunk<T>(List<T> list, int size) {
    List<List<T>> chunks = [];
    for (var i = 0; i < list.length; i += size) {
      chunks.add(
          list.sublist(i, i + size > list.length ? list.length : i + size));
    }
    return chunks;
  }

  Future<void> createPayoutBatchOnCreate(DocumentReference batchId) async {
    try {
      print("🔥 Triggered createPayoutBatchOnCreate");

      final createdTime = Timestamp.now();
      final payoutBatchRef = batchId;

      // FETCH ALL HOSTS (NO LOOP YET)
      final hostSnapshot = await FirebaseFirestore.instance
          .collection("host")
          .where("status", isEqualTo: 1)
          .where("block", isEqualTo: false)
          .get();

      if (hostSnapshot.docs.isEmpty) {
        print("⚠️ No active hosts found.");
        return;
      }

      double totalAmount = 0;

      // -------------------------------------------------------------
      // 🔥 IMPORTANT:
      // BREAK large doc list into chunks of 50
      // Firestore safe-write limit = 500 writes per batch
      // -------------------------------------------------------------
      final batches = chunk(hostSnapshot.docs, 50);

      print("Total Hosts: ${hostSnapshot.docs.length}");
      print("Processing in ${batches.length} chunks");

      for (int batchIndex = 0; batchIndex < batches.length; batchIndex++) {
        final currentBatch = batches[batchIndex];

        print("🔄 Processing batch ${batchIndex + 1}/${batches.length}");

        for (final hostDoc in currentBatch) {
          final data = hostDoc.data();
          final hostId = hostDoc.id;

          final wallet = double.tryParse("${data['wallet']}") ?? 0;
          final videoWallet = double.tryParse("${data['videoWallet']}") ?? 0;
          final amount = double.tryParse("${data['amount']}") ?? 0;

          totalAmount += amount;

          final payOutRef = payoutBatchRef.collection("PayOut").doc(hostId);

          final payoutData = {
            "hostId": hostId,
            "hostName": data["name"] ?? "",
            "phone": data["phoneNumber"] ?? "",
            "agentCode": data["agentCode"] ?? "",
            "wallet": wallet,
            "videoWallet": videoWallet,
            "voiceCallAmountPerMinute":
                double.tryParse("${data["voiceCallAmountPerMinute"]}") ?? 0,
            "videoCallAmountPerMinute":
                double.tryParse("${data["videoCallAmountPerMinute"]}") ?? 0,
            "totalAmount": amount,
            "createdTime": createdTime,
            "status": amount > 0 ? 0 : 1,
            "amount": amount,
            "payOutRef": batchId,
            "search": [],
          };

          await payOutRef.set(payoutData);

          // Reset wallet
          await FirebaseFirestore.instance
              .collection("host")
              .doc(hostId)
              .update({
            "wallet": 0,
            "videoWallet": 0,
          });

          // Withdraw
          if (amount > 0) {
            await withdrawCoin(
              hostData: {...data, "id": hostId},
              withdrawCoin: wallet.toInt(),
              narration: "Call Amount Withdrawn",
              adminId: "from Web",
            );
          }
        }

        // -------------------------------------------------------------
        // Small delay to prevent Firestore rate-limits
        // -------------------------------------------------------------
        await Future.delayed(const Duration(milliseconds: 200));
      }

      // -------------------------------------------------------------
      // UPDATE FINAL BATCH DOCUMENT
      // -------------------------------------------------------------
      await payoutBatchRef.update({
        "createdTime": createdTime,
        "amount": totalAmount,
        "status": 1,
        "amountStatus": 0,
      });

      await exportPayoutExcel(payoutBatchRef);
      print("🎉 All batches processed successfully!");
    } catch (e) {
      print("❌ Error: $e");
    }
  }

  Future<void> withdrawCoin({
    required Map<String, dynamic> hostData,
    required int withdrawCoin,
    required String narration,
    required String adminId,
  }) async {
    try {
      final hostId = hostData["id"];

      // --------------------------------------------------------------
      // HOST DOCUMENT REFERENCE
      // --------------------------------------------------------------
      final hostRef = FirebaseFirestore.instance.collection("host").doc(hostId);

      // --------------------------------------------------------------
      // NEW WALLET TRANSACTION DOCUMENT
      // --------------------------------------------------------------
      final walletRef = hostRef.collection("hostWallet").doc();

      // RANDOM INVOICE NO (same logic)
      final invoiceNo =
          10000 + (DateTime.now().millisecondsSinceEpoch % 900000);

      // --------------------------------------------------------------
      // CHANGE: Dart Firestore does not allow null → cleaned manually
      // Also: DocumentReference stored correctly
      // --------------------------------------------------------------
      final walletData = {
        "amount": double.tryParse("${hostData["amount"]}") ?? 0,
        "invoiceNo": invoiceNo,
        "reference": walletRef, // Firestore DocumentReference works in Dart
        "hostId": hostId,
        "userId": "",
        "coin": withdrawCoin,
        "docId": walletRef.id,
        "createdDate": Timestamp.now(),
        "status": 1,
        "narration": narration,
        "adminId": adminId,
        "search": [],
      };

      print("💰 Writing wallet transaction → host:$hostId");

      // --------------------------------------------------------------
      // STEP 1: ADD WALLET ENTRY
      // --------------------------------------------------------------
      await walletRef.set(walletData);

      // --------------------------------------------------------------
      // STEP 2: RESET host.amount = 0
      // --------------------------------------------------------------
      await hostRef.update({"amount": 0});

      print("✅ Withdraw complete for host $hostId");
    } catch (e) {
      print("❌ Error in withdrawCoin (Dart): $e");
    }
  }

  Future<Map<String, dynamic>> update(String hId) async {
    double amount = 0;
    // String narration = '';
    double videoWallet = 0;
    double wallet = 0;
    double voiceDuration = 0;
    double videoDuration = 0;
    DateTime now = DateTime.now();
    await FirebaseFirestore.instance
        .collection('voiceCall')
        .where('createdDate',
            isGreaterThan: DateTime(now.year, now.month, 21, 17, 0, 0))
        .where('createdDate',
            isLessThan: DateTime(now.year, now.month, 28, 10, 33, 43))
        .where('hostId', isEqualTo: hId)
        .where('accepted', isEqualTo: true)
        .get()
        .then(
      (value) async {
        if (value.docs.isNotEmpty) {
          log("length ${value.docs.length}");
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
                  amount += ((data['duration'] * 20) * 11) / 1200;
                } else if (hour >= 3 && hour < 6) {
                  amount += ((data['duration'] * 20) * 12) / 1200;
                } else {
                  amount += ((data['duration'] * 20) * 10) / 1200;
                }
                videoWallet += data['coinUsed'];
                videoDuration += data['duration'];
              }
            }
          }
        }
      },
    );
    log("amount $amount");
    log("wallet $wallet");
    log("videoWallet $videoWallet");
    return {
      "amount": amount,
      "voiceCoin": wallet,
      "videoCoin": videoWallet,
    };
  }

  Future<void> getPayOutBatch() async {
    final hostSnapshot = await FirebaseFirestore.instance
        .collection("NewPayOutBatchNov")
        .doc("hj8JZNTPzU0dtYWy1w2z")
        .collection('PayOut')
        .get();

    if (hostSnapshot.docs.isEmpty) {
      print("⚠️ No active hosts found.");
      return;
    }

    // Chunk the documents to handle in smaller batches
    final batches = chunk(hostSnapshot.docs, 50);

    final createdTime = DateTime.now();
    final payoutRef =
        FirebaseFirestore.instance.collection('NewPayOutBatchNov').doc();

    // Set initial batch info
    await payoutRef.set({
      "createdTime": createdTime,
      "reference": payoutRef,
      'batchId': payoutRef.id,
      'status': 0,
    });

    // Firestore write batch to handle large data
    WriteBatch batch = FirebaseFirestore.instance.batch();

    for (int batchIndex = 0; batchIndex < batches.length; batchIndex++) {
      final currentBatch = batches[batchIndex];
      int i = 0;

      for (final hostDoc in currentBatch) {
        final data = hostDoc.data();
        final hostId = hostDoc.id;
        Map<String, dynamic> mapData = await update(hostId);

        final wallet = double.tryParse("${mapData['voiceCoin']}") ?? 0;
        final videoWallet = double.tryParse("${mapData['videoCoin']}") ?? 0;
        final amount = double.tryParse("${mapData['amount']}") ?? 0;

        final payoutData = {
          "hostId": hostId,
          "hostName": data["name"] ?? "",
          "phone": data["phoneNumber"] ?? "",
          "agentCode": data["agentCode"] ?? "",
          "wallet": wallet,
          "videoWallet": videoWallet,
          "voiceCallAmountPerMinute":
              double.tryParse("${data["voiceCallAmountPerMinute"]}") ?? 0,
          "videoCallAmountPerMinute":
              double.tryParse("${data["videoCallAmountPerMinute"]}") ?? 0,
          "totalAmount": amount,
          "createdTime": createdTime,
          "status": amount > 0 ? 0 : 1,
          "amount": amount,
          "payOutRef": payoutRef,
          "search": [],
        };

        // Use Firestore batch to group writes
        final payoutDocRef = payoutRef.collection("PayOut").doc(hostId);
        batch.set(payoutDocRef, payoutData);

        i++;
      }

      // Commit the batch every iteration
      if (i > 0) {
        await batch.commit();
        batch = FirebaseFirestore.instance.batch(); // Reset batch
        print("✅ Batch ${batchIndex + 1} processed.");
      }
    }

    // After processing all batches, export the data to Excel
    await exportPayoutExcel(payoutRef);
  }

  Future<void> exportPayoutExcel(DocumentReference docId) async {
    try {
      final snapshot = await docId
          .collection('PayOut3')
          .where('amount', isGreaterThan: 0)
          .get();

      final payoutList = snapshot.docs.toList()
        ..sort((a, b) {
          final hostA = (a.data()['hostId'] ?? '').toString();
          final hostB = (b.data()['hostId'] ?? '').toString();
          return hostA.compareTo(hostB);
        });

      final excel = ex.Excel.createExcel();
      excel.delete('Sheet1');
      final sheet = excel['Payout'];

      sheet.appendRow([
        ex.TextCellValue('Host Name'),
        ex.TextCellValue('Host ID'),
        ex.TextCellValue('Voice Coin'),
        ex.TextCellValue('Voice Amount'),
        ex.TextCellValue('Video Coin'),
        ex.TextCellValue('Video Amount'),
        ex.TextCellValue('Total Amount'),
      ]);

      double totalAmountSum = 0;

      for (final doc in payoutList) {
        final item = doc.data();
        final hostId = item['hostId']?.toString() ?? '';
        final voiceCoin =
            double.tryParse(item['wallet']?.toString() ?? '0') ?? 0;
        final videoCoin =
            double.tryParse(item['videoWallet']?.toString() ?? '0') ?? 0;
        final voiceAmount = voiceCoin * 3.5 / 180;
        final videoAmount = videoCoin * 10 / 1200;
        final totalAmount =
            double.tryParse(item['amount']?.toString() ?? '0') ?? 0;

        totalAmountSum += totalAmount;

        sheet.appendRow([
          ex.TextCellValue(item['hostName']?.toString() ?? ''),
          ex.TextCellValue(hostId),
          ex.DoubleCellValue(voiceCoin),
          ex.DoubleCellValue(voiceAmount),
          ex.DoubleCellValue(videoCoin),
          ex.DoubleCellValue(videoAmount),
          ex.DoubleCellValue(totalAmount),
        ]);
      }

      sheet.appendRow([
        ex.TextCellValue(''),
        ex.TextCellValue(''),
        ex.TextCellValue(''),
        ex.TextCellValue(''),
        ex.TextCellValue(''),
        ex.TextCellValue('TOTAL →'),
        ex.DoubleCellValue(totalAmountSum),
      ]);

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

  // createBankExcel() async {
  //   try {
  //     final excel = Excel.createExcel();
  //     excel.delete('Sheet1');
  //     final sheet = excel['Input Data'];
  //     sheet.appendRow([
  //       TextCellValue('DEBIT ACCOUNT NUMBER'),
  //       TextCellValue('10210001477816'),
  //     ]);
  //     sheet.appendRow([
  //       TextCellValue('DEBIT ACCOUNT NAME'),
  //       TextCellValue('NAJMAL K'),
  //       ...List.generate(
  //         3,
  //         (index) => TextCellValue(''),
  //       ),
  //       TextCellValue('Total Credit'),
  //       TextCellValue(''),
  //       TextCellValue('Difference (debit=credit)'),
  //     ]);
  //     sheet.appendRow([
  //       TextCellValue('TOTAL AMOUNT OF DEBIT'),
  //       TextCellValue('648419'),
  //     ]);
  //     sheet.appendRow([
  //       TextCellValue('BeneficiaryACNo'),
  //       TextCellValue('Beneficiary AC Type'),
  //       TextCellValue('Beneficiary AC Title'),
  //       TextCellValue('Beneficiary Address'),
  //       TextCellValue('BeneficiaryIFSC'),
  //       TextCellValue('Amount'),
  //       TextCellValue('Beneficiary LEI Number'),
  //       TextCellValue('Remarks'),
  //       ...List.generate(
  //         4,
  //         (index) => TextCellValue(''),
  //       ),
  //       TextCellValue(
  //           'Debtor AC No|Beneficiary AC No|Beneficiary AC Type|Beneficiary AC Title|Beneficiary Address|Beneficiary IFSC|Amount|Beneficairy LEI Number|Remarks'),
  //     ]);

  //     final bytes = excel.encode();
  //     if (bytes == null) throw Exception('Failed to encode Excel');
  //     DateTime now = DateTime.now();
  //     final excelBytes = Uint8List.fromList(bytes);
  //     final blob = html.Blob([excelBytes]);
  //     final url = html.Url.createObjectUrlFromBlob(blob);
  //     final anchor = html.AnchorElement(href: url)
  //       ..setAttribute(
  //           "download", "bankReport ${DateFormat('dd/MMM').format(now)}.xlsx")
  //       ..click();
  //     html.Url.revokeObjectUrl(url);
  //   } catch (e, s) {}
  // }

  hostData() async {
    final hostSnapshot = await FirebaseFirestore.instance
        .collection("host")
        .where("status", isEqualTo: 1)
        .where("block", isEqualTo: false)
        .get();

    if (hostSnapshot.docs.isEmpty) {
      print("⚠️ No active hosts found.");
      return;
    }
    final batches = chunk(hostSnapshot.docs, 50);

    print("Total Hosts: ${hostSnapshot.docs.length}");
    print("Processing in ${batches.length} chunks");

    for (int batchIndex = 0; batchIndex < batches.length; batchIndex++) {
      final currentBatch = batches[batchIndex];

      print("🔄 Processing batch ${batchIndex + 1}/${batches.length}");

      for (final hostDoc in currentBatch) {
        final data = hostDoc.data();
        final hostId = hostDoc.id;

        final payOutRef = FirebaseFirestore.instance
            .collection("NewPayOutBatchNov")
            .doc('iP0DWJftsLBXQISBfdxC')
            .collection("PayOut3")
            .doc(hostId);
        Map<String, dynamic> mapData = await update(hostId);
        final payoutData = {
          "hostId": hostId,
          "hostName": data["name"] ?? "",
          "phone": data["phoneNumber"] ?? "",
          "agentCode": data["agentCode"] ?? "",
          "wallet": mapData['voiceCoin'],
          "videoWallet": mapData['videoCoin'],
          "voiceCallAmountPerMinute":
              double.tryParse("${data["voiceCallAmountPerMinute"]}") ?? 0,
          "videoCallAmountPerMinute":
              double.tryParse("${data["videoCallAmountPerMinute"]}") ?? 0,
          "totalAmount": mapData['amount'],
          "createdTime": DateTime.now(),
          "status": mapData['amount'] > 0 ? 0 : 1,
          "amount": mapData['amount'],
          "payOutRef": payOutRef,
          "search": [],
        };

        await payOutRef.set(payoutData);
      }
    }
  }

  Widget _card({
    required String title,
    required Widget valueWidget,
    required VoidCallback onTap,
    Color color = Palette.primaryColor,
  }) {
    double cardWidth = width < 600
        ? width * 0.9
        : width < 900
            ? width * 0.44
            : width * 0.18;
    return InkWell(
      onTap: onTap,
      child: Container(
        width: cardWidth,
        height: 140,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: color,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.philosopher(
                    fontSize: width < 900 ? 14 : width * 0.011,
                    color: Palette.white,
                    fontWeight: FontWeight.w500),
              ),
              const Spacer(),
              Center(child: valueWidget),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionCard({
    required String title,
    required IconData icon,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 200,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                gradient[0].withOpacity(0.8),
                gradient[1].withOpacity(0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: gradient[0].withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ).animate().fadeIn().scale(),
    );
  }

  Widget _buildAnimatedBackground(Size size) {
    return Stack(
      children: [
        AnimatedBuilder(
          animation: _bgAnimController,
          builder: (context, child) {
            return Positioned(
              top: size.height * 0.1 + (30 * _bgAnimController.value),
              left: size.width * 0.1 - (40 * _bgAnimController.value),
              child: Container(
                width: size.width * 0.4,
                height: size.width * 0.4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFD83B63).withOpacity(0.12),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        AnimatedBuilder(
          animation: _bgAnimController,
          builder: (context, child) {
            return Positioned(
              bottom: size.height * 0.1 - (30 * _bgAnimController.value),
              right: size.width * 0.05 + (40 * _bgAnimController.value),
              child: Container(
                width: size.width * 0.5,
                height: size.width * 0.5,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF7C3AED).withOpacity(0.12),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
            child: Container(color: Colors.transparent),
          ),
        ),
      ],
    );
  }

  Widget _buildTopNav() {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1D1012).withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Dashboard Overview',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              Container(
                width: 250,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.white.withOpacity(0.5), size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Search...',
                          hintStyle: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14),
                          contentPadding: const EdgeInsets.only(bottom: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Stack(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none_rounded, color: Colors.white),
                  ),
                  Positioned(
                    right: 10,
                    top: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFD83B63),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFFD83B63), Color(0xFF7C3AED)],
                  ),
                ),
                child: const Center(
                  child: Text('A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: [
        _buildAnimatedBackground(size),
        SingleChildScrollView(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.02, vertical: height * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopNav().animate().fadeIn(duration: 600.ms).slideY(begin: -0.1, end: 0),
              Text(
                'Dashboard',
                style: GoogleFonts.philosopher(
                    fontWeight: FontWeight.bold,
                    fontSize: width < 900 ? 24 : width * 0.02),
              ),
              const SizedBox(height: 20),
              Wrap(
                alignment: WrapAlignment.start,
                children: [
                  _card(
                    title: 'CoolTalk Users',
                    onTap: () {
                      widget.tabController.animateTo(5);
                      ref.read(selectedIndexProvider.notifier).update((state) => 3);
                    },
                    valueWidget: Consumer(builder: (context, ref, child) {
                      var data = ref.watch(getCoolTalkActiveUsersContProvider);
                      return data.when(
                        data: (data) => Text(data.toString(),
                            style: GoogleFonts.philosopher(
                                fontSize: width < 900 ? 22 : width * 0.018,
                                color: Palette.white)),
                        error: (e, s) => const Text('Error',
                            style: TextStyle(color: Palette.white)),
                        loading: () => const CircularProgressIndicator(
                            color: Palette.white, strokeWidth: 2),
                      );
                    }),
                  ),
                  _card(
                    title: 'Koottukaari Users',
                    onTap: () {
                      widget.tabController.animateTo(5);
                      ref.read(selectedIndexProvider.notifier).update((state) => 3);
                    },
                    valueWidget: Consumer(builder: (context, ref, child) {
                      var data = ref.watch(getActiveUsersContProvider);
                      return data.when(
                        data: (data) => Text(data.toString(),
                            style: GoogleFonts.philosopher(
                                fontSize: width < 900 ? 22 : width * 0.018,
                                color: Palette.white)),
                        error: (e, s) => const Text('Error',
                            style: TextStyle(color: Palette.white)),
                        loading: () => const CircularProgressIndicator(
                            color: Palette.white, strokeWidth: 2),
                      );
                    }),
                  ),
                  _card(
                    title: 'TimePass Users',
                    onTap: () {
                      widget.tabController.animateTo(5);
                      ref.read(selectedIndexProvider.notifier).update((state) => 3);
                    },
                    valueWidget: Consumer(builder: (context, ref, child) {
                      var data = ref.watch(getTimePassUsersCountProvider);
                      return data.when(
                        data: (data) => Text(data.toString(),
                            style: GoogleFonts.philosopher(
                                fontSize: width < 900 ? 22 : width * 0.018,
                                color: Palette.white)),
                        error: (e, s) => const Text('Error',
                            style: TextStyle(color: Palette.white)),
                        loading: () => const CircularProgressIndicator(
                            color: Palette.white, strokeWidth: 2),
                      );
                    }),
                  ),
                  _card(
                    title: 'Cutekaari Users',
                    onTap: () {
                      widget.tabController.animateTo(5);
                      ref.read(selectedIndexProvider.notifier).update((state) => 3);
                    },
                    valueWidget: Consumer(builder: (context, ref, child) {
                      var data = ref.watch(getCuteKaariUsersCountProvider);
                      return data.when(
                        data: (data) => Text(data.toString(),
                            style: GoogleFonts.philosopher(
                                fontSize: width < 900 ? 22 : width * 0.018,
                                color: Palette.white)),
                        error: (e, s) => const Text('Error',
                            style: TextStyle(color: Palette.white)),
                        loading: () => const CircularProgressIndicator(
                            color: Palette.white, strokeWidth: 2),
                      );
                    }),
                  ),
                  _card(
                    title: 'RelaxCall Users',
                    onTap: () {
                      widget.tabController.animateTo(5);
                      ref.read(selectedIndexProvider.notifier).update((state) => 3);
                    },
                    valueWidget: Consumer(builder: (context, ref, child) {
                      var data = ref.watch(getRelaxCallUsersCountProvider);
                      return data.when(
                        data: (data) => Text(data.toString(),
                            style: GoogleFonts.philosopher(
                                fontSize: width < 900 ? 22 : width * 0.018,
                                color: Palette.white)),
                        error: (e, s) => const Text('Error',
                            style: TextStyle(color: Palette.white)),
                        loading: () => const CircularProgressIndicator(
                            color: Palette.white, strokeWidth: 2),
                      );
                    }),
                  ),
                ],
              ),
              if (ref.watch(adminProvider)!.role == 'Super Admin') ...[
                const SizedBox(height: 30),
                Text(
                  'Payment',
                  style: GoogleFonts.philosopher(
                      fontWeight: FontWeight.bold,
                      fontSize: width < 900 ? 20 : width * 0.015),
                ),
                const SizedBox(height: 10),
                Wrap(
                  children: [
                    _buildQuickActionCard(
                      title: 'Add User',
                      icon: Icons.person_add_rounded,
                      gradient: const [Color(0xFFD83B63), Color(0xFF7C3AED)],
                      onTap: () {
                        widget.tabController.animateTo(5);
                        ref.read(selectedIndexProvider.notifier).update((state) => 3);
                      },
                    ),
                    _buildQuickActionCard(
                      title: 'Add Host',
                      icon: Icons.mic_rounded,
                      gradient: const [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
                      onTap: () {
                        widget.tabController.animateTo(3);
                        ref.read(selectedIndexProvider.notifier).update((state) => 2);
                      },
                    ),
                    _buildQuickActionCard(
                      title: 'Manage Plans',
                      icon: Icons.corporate_fare_rounded,
                      gradient: const [Color(0xFF10B981), Color(0xFF3B82F6)],
                      onTap: () {
                        widget.tabController.animateTo(6);
                        ref.read(selectedIndexProvider.notifier).update((state) => 4);
                      },
                    ),
                    _buildQuickActionCard(
                      title: 'Mark all offline',
                      icon: Icons.power_settings_new_rounded,
                      gradient: const [Color(0xFFEF4444), Color(0xFFF59E0B)],
                      onTap: () async {
                        bool proceed = await alert(context, 'Do you want to mark all host as offline ?');
                        if (proceed) {
                          await FirebaseFirestore.instance.collection('host').where('status', isEqualTo: 1).where('inCall', isEqualTo: false).where('available', isEqualTo: true).get().then((value) {
                            for (var a in value.docs) {
                              a.reference.update({"available": false});
                            }
                          });
                        }
                      },
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class CallHistoryRow extends DataTableSource {
  QuerySnapshot plan;
  final bool inCall;
  final BuildContext context;
  final WidgetRef ref;
  CallHistoryRow({
    required this.context,
    required this.ref,
    required this.plan,
    this.inCall = false,
  });

  @override
  DataRow? getRow(int index) {
    DateTime currentTime = DateTime.now();

    CallModel callModel = CallModel.fromJson(
      plan.docs[index].data() as Map<String, dynamic>,
    );

// duration in seconds = total coins / coins per second
    int duration =
        ((callModel.availableCoin ?? 0) / (callModel.coinPerSec ?? 1)).floor();
    Duration callDuration = Duration(seconds: duration);
// Ensure acceptedTime is not null before using
    bool activeCall = false;
    if (inCall && callModel.acceptedTime != null) {
      DateTime callEndTime =
          callModel.acceptedTime!.add(Duration(seconds: duration));
      activeCall = currentTime.isBefore(callEndTime);
    }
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
          if (inCall && activeCall == false)
            DataCell(ElevatedButton(
                onPressed: () {}, child: const Text("End Call"))),
          if (activeCall) const DataCell(Text("")),
          if (inCall)
            DataCell(Text(
                " ${callDuration.inMinutes} min ${callDuration.inSeconds % 60}")),
          DataCell(Text("${callModel.availableCoin}")),
          DataCell(Text(
            DateFormat('dd/MM/yy hh:mm aa').format(callModel.createdDate),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Consumer(builder: (context, ref, _) {
            var data = ref.watch(getUserDataProvider(callModel.userId));
            return data.when(
              data: (data) {
                return Text(
                  callModel.username.toString(),
                  style: const TextStyle(color: Palette.black),
                );
              },
              error: (error, stackTrace) {
                log("error in user Name $error");
                return const SizedBox();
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
          DataCell(Consumer(builder: (context, ref, child) {
            var data = ref.watch(getHostDataProvider(callModel.hostId));
            return data.when(
              data: (data) {
                return Text(
                  data.name.toString(),
                  style: const TextStyle(color: Palette.black),
                );
              },
              error: (error, stackTrace) {
                // print(error.toString());
                return const SizedBox();
              },
              loading: () => const SizedBox(),
            );
          })),
          DataCell(Consumer(builder: (context, ref, child) {
            var data = ref.watch(getHostDataProvider(callModel.hostId));
            return data.when(
              data: (data) {
                return SelectableText(
                  data.id.toString(),
                  style: const TextStyle(color: Palette.black),
                );
              },
              error: (error, stackTrace) {
                // print(error.toString());
                return const SizedBox();
              },
              loading: () => const SizedBox(),
            );
          })),
          DataCell(SelectableText(
            callModel.id.toString(),
            style: const TextStyle(color: Palette.black),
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
