import 'package:flutter/services.dart';
import 'package:hello_talk_admin/models/coin_wallet_model.dart';
import 'package:hello_talk_admin/models/userModel.dart';
import 'package:indian_currency_to_word/indian_currency_to_word.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:universal_html/html.dart' as html;

Future<void> printDoc({
  required CoinWallet? orderData,
  required UserModel userData,
}) async {
  final doc = pw.Document();

  final font = pw.Font.ttf(
      await rootBundle.load('assets/font/noto-sans/NotoSans-Regular.ttf'));
  final boldFont = pw.Font.ttf(
      await rootBundle.load('assets/font/noto-sans/NotoSans-Bold.ttf'));

  final image = await imageFromAssetBundle('assets/logo/logo_10-2.jpg');
  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a3,
      build: (pw.Context context) => [
        _detailTable(context,
            boldFont: boldFont,
            data: orderData,
            userData: userData,
            logo: image,
            font: font),
      ],
    ),
  );

  // await Printing.layoutPdf(
  //     onLayout: (PdfPageFormat format) async => doc.save());

  // Convert PDF document to bytes
  final Uint8List pdfBytes = await doc.save();

  // Trigger download manually
  final blob = html.Blob([pdfBytes]);
  final url = html.Url.createObjectUrlFromBlob(blob);
  final anchor = html.AnchorElement(href: url)
    ..setAttribute("download",
        "Invoice-AKHILA-ANTAPPAN-${DateFormat("dd/MM/yyyy").format(DateTime.now())}.pdf")
    ..click();
  html.Url.revokeObjectUrl(url);
}

pw.Widget _detailTable(pw.Context context,
    {required CoinWallet? data,
    required UserModel userData,
    required pw.Font font,
    required pw.Font boldFont,
    required var logo}) {
  // DateTime now = DateTime.now();
  // DateTime date = DateTime(data!.createdDate);
  final converter = AmountToWords();
  // PdfColor boldBlack = PdfColors.black;
  // PdfColor normalBlack = PdfColor(54, 54, 54, 1);
  // PdfColor green = PdfColors.green;
  return pw.Align(
    alignment: pw.Alignment.center,
    child: pw.Container(
      padding: const pw.EdgeInsets.all(70),
      child: pw.Column(
        children: [
          // Header Section

          // pw.Align(
          //   alignment: pw.Alignment.centerLeft,
          //   child: pw.Container(
          //     width: 300,
          //     height: 100,
          //     // child: pw.Image(logo),
          //   ),
          // ),
          pw.Align(
            alignment: pw.Alignment.center,
            child: pw.Container(
                // width: 300,
                // height: 100,
                // child: pw.Text(
                //   "Koottukaari",
                //   style: const pw.TextStyle(
                //     color: PdfColors.grey600,
                //     fontSize: 14,
                //   ),
                // ),
                ),
          ),

//                   pw.Padding(
//                     padding: const pw.EdgeInsets.only(left: 75, top: 5),
//                     child: pw.Container(
//                       padding: const pw.EdgeInsets.all(5),
//                       child: pw.Text(
//                         '''ZAPPY GROUP PVT.LTD
// Platinum Workspace,Angadippuram
// Malappuram,Kerala,India-679321
// +91 7736 855 056
// koottukaari@gmail.com
// GSTIN : 32AADFZ8429K1ZR''',
//                         textAlign: pw.TextAlign.right,
//                         style: pw.TextStyle(
//                             fontSize: 10, fontWeight: pw.FontWeight.bold),
//                       ),
//                     ),
//                   ),

          // User Details
          pw.SizedBox(height: 20),
          // pw.Align(
          //   alignment: pw.Alignment.centerLeft,
          //   child: pw.RichText(
          //       text: pw.TextSpan(
          //     children: [
          //       const pw.TextSpan(
          //           text: "Hello,",
          //           style: pw.TextStyle(
          //             color: PdfColors.grey600,
          //             fontSize: 14,
          //           )),
          //       pw.TextSpan(
          //         text: userData.nickName,
          //         style: pw.TextStyle(
          //           fontWeight: pw.FontWeight.bold,
          //           color: PdfColors.grey600,
          //           fontSize: 14,
          //         ),
          //       ),
          //     ],
          //   )),
          // ),
          // Invoice Details
          pw.SizedBox(height: 20),
          pw.Align(
            alignment: pw.Alignment.centerLeft,
            child: pw.Text("Thank you for payment",
                style: const pw.TextStyle(
                  color: PdfColors.grey600,
                  fontSize: 14,
                )),
          ),
          // Invoice Details
          pw.SizedBox(height: 20),
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text("Invoice",
                style: const pw.TextStyle(
                  color: PdfColors.red,
                  fontSize: 20,
                )),
          ),

          pw.SizedBox(height: 20),
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.RichText(
                text: pw.TextSpan(
              children: [
                pw.TextSpan(
                    text: "Invoice No ",
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.grey600,
                      fontSize: 14,
                    )),
                pw.TextSpan(
                  text: ": ${data?.invoiceNo ?? 0}",
                  style: const pw.TextStyle(
                    color: PdfColors.grey600,
                    fontSize: 14,
                  ),
                ),
              ],
            )),
          ),
          pw.SizedBox(height: 10),
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.RichText(
                text: pw.TextSpan(
              children: [
                pw.TextSpan(
                    text: "Order Id ",
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.grey600,
                      fontSize: 14,
                    )),
                pw.TextSpan(
                  text: ": ${data!.docId}",
                  style: pw.TextStyle(
                    color: PdfColors.grey600,
                    fontSize: 14,
                  ),
                ),
              ],
            )),
          ),
          pw.SizedBox(height: 10),
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              DateFormat("MMM dd,yyyy hh:mm a").format(DateTime(2026,3,12,23,16,32)),
              style: const pw.TextStyle(
                color: PdfColors.grey600,
                fontSize: 14,
              ),
            ),
          ),
          pw.SizedBox(height: 20),

          pw.Column(children: [
            pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    color: PdfColors.grey50,
                    width: 280,
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Text("PlanId",
                          style: const pw.TextStyle(
                              color: PdfColors.grey600, fontSize: 10)),
                    ),
                  ),
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    color: PdfColors.grey50,
                    width: 100,
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Text("Coins",
                          style: const pw.TextStyle(
                              color: PdfColors.grey600, fontSize: 10)),
                    ),
                  ),
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    color: PdfColors.grey50,
                    width: 100,
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Text("Quantity",
                          style: const pw.TextStyle(
                              color: PdfColors.grey600, fontSize: 10)),
                    ),
                  ),
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    color: PdfColors.grey50,
                    width: 100,
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Text("Amount",
                          style: const pw.TextStyle(
                              color: PdfColors.grey600, fontSize: 10)),
                    ),
                  ),
                ]),
            pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    width: 280,
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Text("1",
                          style: const pw.TextStyle(
                              color: PdfColors.grey600, fontSize: 10)),
                    ),
                  ),
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    width: 100,
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Text("${55000}",
                          style: const pw.TextStyle(
                              color: PdfColors.grey600, fontSize: 10)),
                    ),
                  ),
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    width: 100,
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Text("1",
                          style: const pw.TextStyle(
                              color: PdfColors.grey600, fontSize: 10)),
                    ),
                  ),
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    width: 100,
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Text("₹ ${1999}",
                          style: pw.TextStyle(
                              font: font,
                              color: PdfColors.grey600,
                              fontSize: 10)),
                    ),
                  ),
                ]),
            pw.Divider(
              thickness: 3,
              color: PdfColors.grey600,
            ),
            pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    width: 280,
                  ),
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    width: 100,
                  ),
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    width: 100,
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Text("Grand Total",
                          style: pw.TextStyle(
                              color: PdfColors.black,
                              fontSize: 10,
                              fontWeight: pw.FontWeight.bold)),
                    ),
                  ),
                  pw.Container(
                    height: 20,
                    padding: const pw.EdgeInsets.only(left: 5),
                    width: 100,
                    child: pw.Align(
                      alignment: pw.Alignment.centerLeft,
                      child: pw.Text("₹ ${1999}",
                          style: pw.TextStyle(
                              font: boldFont,
                              color: PdfColors.black,
                              fontSize: 10)),
                    ),
                  ),
                ]),
          ]),

          pw.SizedBox(height: 20),
          pw.Padding(
            padding: const pw.EdgeInsets.only(left: 15),
            child: pw.Align(
              alignment: pw.Alignment.centerLeft,
              child: pw.Text("BILLING INFORMATION",
                  style: pw.TextStyle(
                      color: PdfColors.red,
                      fontSize: 12,
                      fontWeight: pw.FontWeight.bold)),
            ),
          ),
          pw.SizedBox(height: 20),

          pw.Padding(
            padding: const pw.EdgeInsets.only(left: 15),
            child: pw.Align(
              alignment: pw.Alignment.centerLeft,
              child: pw.Container(
                // padding: const pw.EdgeInsets.all(5),
                child: pw.Text(
                  // '''ZAPPY GROUP PVT.LTD
                  '''SOFTCODE IT SERVICE
Platinum Workspace,Angadippuram
Malappuram,Kerala,India-679321
+91 7736 855 056
koottukaari@gmail.com
GSTIN : 32AADFZ8429K1ZR''',
                  textAlign: pw.TextAlign.left,
                  style: const pw.TextStyle(fontSize: 10),
                ),
              ),
            ),
          ),

          pw.SizedBox(height: 20),
          pw.Padding(
            padding: const pw.EdgeInsets.only(left: 15),
            child: pw.Align(
              alignment: pw.Alignment.centerLeft,
              child: pw.Text("PAYMENT DETAILS",
                  style: pw.TextStyle(
                      color: PdfColors.red,
                      fontSize: 12,
                      fontWeight: pw.FontWeight.bold)),
            ),
          ),

          pw.SizedBox(height: 20),

          pw.Padding(
            padding: const pw.EdgeInsets.only(left: 15),
            child: pw.Align(
              alignment: pw.Alignment.centerLeft,
              child: pw.Container(
                // padding: const pw.EdgeInsets.all(5),
                child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.RichText(
                          textAlign: pw.TextAlign.left,
                          text: pw.TextSpan(
                            children: [
                              pw.TextSpan(
                                  text: "Payer Name : ",
                                  style: pw.TextStyle(
                                    color: PdfColors.grey600,
                                    fontSize: 14,
                                  )),
                              pw.TextSpan(
                                // text: userData.nickName,
                                text: 'AKHILA ANTAPPAN',
                                style: pw.TextStyle(
                                  color: PdfColors.grey600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          )),
                      pw.SizedBox(height: 10),
                      pw.RichText(
                          textAlign: pw.TextAlign.left,
                          text: pw.TextSpan(
                            children: [
                              pw.TextSpan(
                                  text: "Phone number : ",
                                  style: pw.TextStyle(
                                    color: PdfColors.grey600,
                                    fontSize: 14,
                                  )),
                              pw.TextSpan(
                                text: "+91 9778571841",
                                // text: "+91 ${userData.phoneNumber}",
                                style: pw.TextStyle(
                                  color: PdfColors.grey600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          )),
                      pw.SizedBox(height: 10),
                      pw.RichText(
                          textAlign: pw.TextAlign.left,
                          text: const pw.TextSpan(
                            children: [
                              pw.TextSpan(
                                  text: "Paygic reference number : ",
                                  // text: "Payment via : ",
                                  style: pw.TextStyle(
                                    color: PdfColors.grey600,
                                    fontSize: 14,
                                  )),
                              pw.TextSpan(
                                // text: "${data!.paymentMethod}",
                                text: "PAYGIC1773337578253F8C9A",
                                style: pw.TextStyle(
                                  color: PdfColors.grey600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          )),
                      pw.SizedBox(height: 10),
                      pw.RichText(
                          textAlign: pw.TextAlign.left,
                          text: const pw.TextSpan(
                            children: [
                              pw.TextSpan(
                                  text: "UTR : ",
                                  style: pw.TextStyle(
                                    color: PdfColors.grey600,
                                    fontSize: 14,
                                  )),
                              pw.TextSpan(
                                text: "119931559064",
                                style: pw.TextStyle(
                                  color: PdfColors.grey600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          )),
                      pw.SizedBox(height: 10),
                      pw.RichText(
                          textAlign: pw.TextAlign.left,
                          text: const pw.TextSpan(
                            children: [
                              pw.TextSpan(
                                  text: "Payment Status : ",
                                  style: pw.TextStyle(
                                    color: PdfColors.grey600,
                                    fontSize: 14,
                                  )),
                              pw.TextSpan(
                                text: 'Payment Successful',
                                style: pw.TextStyle(
                                  color: PdfColors.green,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          )),
                    ]),
              ),
            ),
          ),
          pw.SizedBox(height: 30),
          pw.Table(
            columnWidths: {
              0: const pw.FlexColumnWidth(1),
              1: const pw.FlexColumnWidth(1),
            },
            border: pw.TableBorder.all(),
            children: [
              pw.TableRow(
                children: [
                  pw.Container(
                    padding: const pw.EdgeInsets.all(5),
                    child: pw.Text('Invoice total in words',
                        style: pw.TextStyle(
                            fontSize: 10, fontWeight: pw.FontWeight.bold)),
                  ),
                  pw.Container(
                    padding: const pw.EdgeInsets.all(5),
                    child: pw.Text(converter.convertAmountToWords(1999),
                        style: pw.TextStyle(
                            fontSize: 10, fontWeight: pw.FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),

          pw.Table(
            // border: pw.TableBorder.all(),
            children: [
              pw.TableRow(
                decoration: pw.BoxDecoration(border: pw.Border.all()),
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(
                      left: 10,
                      top: 10,
                      bottom: 10,
                    ),
                    child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        // padding: const pw.EdgeInsets.all(5),
                        pw.Text(
                          'Digitally Signed by',
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.Text(
                          'SOFTCODE IT SERVICE',
                          // 'ZAPPY GROUP PVT.LTD',
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.Text(
                          DateFormat("dd-MM-yyyy").format(DateTime.now()),
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(
                        left: 140, top: 10, bottom: 10, right: 10),
                    child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        // padding: const pw.EdgeInsets.all(5),
                        pw.Text(
                          'SOFTCODE IT SERVICE',
                          // 'ZAPPY GROUP PVT.LTD',
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.Text(
                          'Customer Care Number',
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.Text(
                          '+91 7736 855 056',
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
