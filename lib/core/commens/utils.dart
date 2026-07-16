import 'dart:convert';
import 'dart:developer';
import 'dart:html' as html;
import 'dart:io';

import 'package:excel/excel.dart' as ex;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/features/host/controller/host_controller.dart';
import 'package:hello_talk_admin/models/userModel.dart';

import '../../main.dart';
import '../../models/userModel.dart';

setSearchParam(String caseNumber) {
  List<String> caseSearchList = <String>[];
  String temp = "";

  List<String> nameSplits = caseNumber.split(" ");
  for (int i = 0; i < nameSplits.length; i++) {
    String name = "";

    for (int k = i; k < nameSplits.length; k++) {
      name = "$name${nameSplits[k]} ";
    }
    temp = "";

    for (int j = 0; j < name.length; j++) {
      temp = temp + name[j];
      caseSearchList.add(temp.toUpperCase());
    }
  }
  return caseSearchList;
}

void createSingleExcelFile(List<UserModel> users, BuildContext context) async {
  var excel = ex.Excel.createExcel();
  ex.Sheet sheet = excel['Users'];
  ex.CellStyle style = ex.CellStyle(
    fontFamily: ex.getFontFamily(ex.FontFamily.Calibri),
  );

  // Header
  final headers = ['SL NO', 'ID', 'Name', 'Coins'];
  for (int i = 0; i < headers.length; i++) {
    final cell =
        sheet.cell(ex.CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0));
    cell.value = ex.TextCellValue(headers[i]);
    cell.cellStyle = style;
  }

  // Data rows
  for (int i = 0; i < users.length; i++) {
    final user = users[i];
    sheet
        .cell(ex.CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: i + 1))
        .value = ex.TextCellValue('${i + 1}');
    sheet
        .cell(ex.CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: i + 1))
        .value = ex.TextCellValue(user.uid);
    sheet
        .cell(ex.CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: i + 1))
        .value = ex.TextCellValue(user.name);
    sheet
        .cell(ex.CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: i + 1))
        .value = ex.IntCellValue(user.coins);
  }

  // Export
  var fileBytes = excel.encode();
  final content = base64Encode(fileBytes!);
  final anchor = html.AnchorElement(
    href: "data:application/octet-stream;charset=utf-16le;base64,$content",
  )
    ..setAttribute("download",
        "AllUsers-${DateTime.now().toIso8601String().split('T').first}.xlsx")
    ..click();
}

Future<bool> downloadExcel(
  BuildContext context,
) async {
  bool result = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
            backgroundColor: Palette.primaryColor,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.0)),
            title: Text(
              'Are you sure ?\nYou Want to Download Host data?',
              style: TextStyle(
                  fontSize: width * 0.0125,
                  fontWeight: FontWeight.bold,
                  color: Palette.white),
              textAlign: TextAlign.center,
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(width * 0.11, height * 0.06),
                  backgroundColor: Palette.primaryColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(height * 0.02),
                      side: const BorderSide(color: Palette.white)),
                ),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                      fontSize: width * 0.0125,
                      fontWeight: FontWeight.bold,
                      color: Palette.white),
                ),
              ),
              Consumer(builder: (context, ref, child) {
                return ElevatedButton(
                  onPressed: () {
                    ref
                        .read(hostControllerProvider.notifier)
                        .getHostEarnings(context: context);
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(width * 0.11, height * 0.06),
                    backgroundColor: Palette.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(height * 0.02),
                        side: const BorderSide(color: Palette.primaryColor)),
                  ),
                  child: Text(
                    'Sure',
                    style: TextStyle(
                        fontSize: width * 0.0125,
                        fontWeight: FontWeight.bold,
                        color: Palette.primaryColor),
                  ),
                );
              }),
            ],
          ));
  return result;
}

Future<bool> alert(BuildContext context, String message,
    {FocusNode? focusNode}) async {
  bool result = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
            backgroundColor: Palette.primaryColor,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.0)),
            title: Text(
              'Are you sure,',
              style: TextStyle(
                  fontSize: width * 0.0125,
                  fontWeight: FontWeight.bold,
                  color: Palette.white),
            ),
            content: Text(
              message,
              style: const TextStyle(color: Palette.white),
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context, rootNavigator: true).pop(false);
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(width * 0.11, height * 0.06),
                  backgroundColor: Palette.primaryColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(height * 0.02),
                      side: const BorderSide(color: Palette.white)),
                ),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                      fontSize: width * 0.0125,
                      fontWeight: FontWeight.bold,
                      color: Palette.white),
                ),
              ),
              ElevatedButton(
                focusNode: focusNode,
                onPressed: () async {
                  log("true");
                  Navigator.of(context, rootNavigator: true).pop(true);
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(width * 0.11, height * 0.06),
                  backgroundColor: Palette.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(height * 0.02),
                      side: const BorderSide(color: Palette.primaryColor)),
                ),
                child: Text(
                  'Sure',
                  style: TextStyle(
                      fontSize: width * 0.0125,
                      fontWeight: FontWeight.bold,
                      color: Palette.primaryColor),
                ),
              ),
            ],
          ));
  return result;
}

void showSnackBarOfFailure(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Center(child: Text(message)),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        width: 500,
        elevation: 30,
      ),
    );
}

void showSnackBarOfSuccess(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Center(child: Text(message)),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        width: 500,
        elevation: 30,
      ),
    );
}

// Future<File?> fileFromGallery({
//   required WidgetRef ref,
//   required BuildContext context,
//   required String storeFolder,
// }) async {
//   try {
//     // Open the file picker to select an image.
//     FilePickerResult? result =
//         await FilePicker.platform.pickFiles(type: FileType.image);

//     if (result == null) {
//       return null; // User canceled the picker.
//     }

//     // Get the file extension and validate it.
//     String extension = result.files.first.name.split('.').last.toLowerCase();
//     if (!["png", "jpg", "jpeg"].contains(extension)) {
//       if (context.mounted) {
//         showSnackBarOfFailure(
//             context, "Please upload only jpg, jpeg, or png images.");
//       }
//       return null;
//     }

//     // Update the extension in the provider.
//     // ref.watch(extensionProvider.notifier).update((state) => extension);

//     // Get the image bytes or fallback to a path.
//     Uint8List? selectedImageInBytes = result.files.first.bytes;
//     if (selectedImageInBytes == null) {
//       return null; // Fallback to file path logic if needed.
//     }
//     return result.files.first.path;
//     // Upload to Firebase Storage.
//     // var storageRef = ref
//     //     .watch(storageProvider)
//     //     .ref()
//     //     .child("$storeFolder/${DateTime.now().microsecondsSinceEpoch}");

//     // final metaData = SettableMetadata(contentType: 'image/$extension');
//     // log("aaa");
//     // var uploadTask = await storageRef.putData(selectedImageInBytes, metaData);
//     // log("bb");
//     // log("bb2 $storageRef");
//     // log("bb3 $uploadTask");
//     // String downloadUrl = await uploadTask.ref.getDownloadURL();
//     // log("cc");
//     // return downloadUrl;
//   } catch (e, s) {
//     log("Error uploading file: $e");
//     log("Error : $s");
//     if (context.mounted) {
//       showSnackBarOfFailure(context, "An error occurred while uploading.");
//     }
//     return null;
//   }
// }

class PickedImageResult {
  final File? file; // Mobile / Desktop
  final Uint8List? bytes; // Web
  final String extension;

  PickedImageResult({
    this.file,
    this.bytes,
    required this.extension,
  });
}

Future<PickedImageResult?> fileFromGallery({
  required BuildContext context,
  // required String storeFolder,
}) async {
  try {
    // -------------------------------
    // 1️⃣ Pick image
    // -------------------------------
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true, // 🔹 CHANGE: REQUIRED for web
    );

    if (result == null) return null;

    final pickedFile = result.files.first;

    // -------------------------------
    // 2️⃣ Validate extension
    // -------------------------------
    final extension = pickedFile.extension?.toLowerCase();
    if (extension == null || !["png", "jpg", "jpeg"].contains(extension)) {
      if (context.mounted) {
        showSnackBarOfFailure(
          context,
          "Please upload only jpg, jpeg, or png images.",
        );
      }
      return null;
    }

    // -------------------------------
    // 3️⃣ PLATFORM-SPECIFIC HANDLING
    // -------------------------------

    if (kIsWeb) {
      // 🌐 WEB → bytes only (NO File, NO path)
      final Uint8List? bytes = pickedFile.bytes;

      if (bytes == null) return null;

      return PickedImageResult(
        bytes: bytes,
        extension: extension,
      );
    } else {
      // 📱 MOBILE / DESKTOP → File
      final path = pickedFile.path;
      if (path == null) return null;

      return PickedImageResult(
        file: File(path),
        extension: extension,
      );
    }
  } catch (e, s) {
    debugPrint("Error picking file: $e");
    debugPrint("StackTrace: $s");

    if (context.mounted) {
      showSnackBarOfFailure(
        context,
        "An error occurred while selecting image.",
      );
    }
    return null;
  }
}

void setupLeaveConfirmation() {
  html.window.onBeforeUnload.listen((event) {
    // Cast the event to BeforeUnloadEvent
    final beforeUnloadEvent = event as html.BeforeUnloadEvent;
    beforeUnloadEvent.returnValue = 'Are you sure you want to leave this page?';
  });
}
