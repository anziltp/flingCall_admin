import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/features/host/controller/host_controller.dart';
import 'package:hello_talk_admin/features/host/screens/edit_host.dart';
import 'package:hello_talk_admin/models/host_model.dart';
import 'package:intl/intl.dart';

import '../../../core/commens/palette.dart';
import '../../../core/commens/utils.dart';
import '../../../main.dart';

class HostList extends ConsumerStatefulWidget {
  const HostList({super.key});

  @override
  ConsumerState<HostList> createState() => _HostListState();
}

class _HostListState extends ConsumerState<HostList> {
  final selectApproveProvider = StateProvider<String>((ref) => "Approved");
  final selectActiveProvider = StateProvider<String>((ref) => "Active");
  TextEditingController searchController = TextEditingController();

  final searchUserProvider = StateProvider<String>((ref) => '');

  final ScrollController _scrollController = ScrollController();

  // var lastDoc;
  // var firstDoc;
  // int docIndex = 0;
  // Map<int, DocumentSnapshot> lastDocuments = {};
  // int pageIndex = 0;
  // int limit = 10;
  // int total = 0;
  // // int totalIndex = 0;
  // List<HostModel> hostModel = [];

  // next() {
  //   pageIndex++;
  //   docIndex = docIndex + limit;
  //   if (lastDoc == null || pageIndex == 0) {
  //     getUsers();
  //   } else if (ref.read(selectActiveProvider) == 'Active') {
  //     FirebaseFirestore.instance
  //         .collection('users')
  //         .where('delete', isEqualTo: false)
  //         .where('status', isEqualTo: 1)
  //         .orderBy("createDate", descending: true)
  //         .startAfterDocument(lastDoc)
  //         .where("search",
  //             arrayContains: searchController.text.trim().isEmpty
  //                 ? null
  //                 : searchController.text.trim().toUpperCase().trim())
  //         .limit(limit)
  //         .snapshots()
  //         .listen((event) {
  //       userModel = [];
  //       for (DocumentSnapshot contract in event.docs) {
  //         dynamic a = contract.data();
  //         userModel.add(UserModel.fromMap(a));
  //       }
  //       lastDoc = event.docs.last;
  //       lastDocuments[pageIndex] = lastDoc;
  //       firstDoc = event.docs.first;
  //       if (mounted) {
  //         setState(() {});
  //       }
  //     });
  //   } else {
  //     FirebaseFirestore.instance
  //         .collection(FirebaseConstants.usersCollection)
  //         .where('delete', isEqualTo: false)
  //         .where('status', isEqualTo: 0)
  //         .where("search",
  //             arrayContains: searchController.text.trim().isEmpty
  //                 ? null
  //                 : searchController.text.trim().toUpperCase().trim())
  //         .orderBy("createDate", descending: true)
  //         .limit(limit)
  //         .snapshots()
  //         .listen((event) {
  //       userModel = [];

  //       if (event.docs.isNotEmpty) {
  //         for (var doc in event.docs) {
  //           userModel.add(UserModel.fromMap(doc.data()));
  //         }
  //         lastDoc = event.docs.last;
  //         lastDocuments[pageIndex] = lastDoc;
  //         firstDoc = event.docs.first;
  //       }

  //       if (mounted) {
  //         setState(() {});
  //       }
  //     });
  //   }

  //   setState(() {});
  // }

  // prev() {
  //   pageIndex--;
  //   docIndex = docIndex - limit;
  //   if (firstDoc == null || pageIndex == 0) {
  //     getUsers();
  //   } else {
  //     FirebaseFirestore.instance
  //         .collection('users')
  //         .orderBy('createDate', descending: true)
  //         // .where('status',
  //         //     isEqualTo: statusTrackFilter.text == 'Ongoing' ? 0 : 1)
  //         .startAfterDocument(lastDocuments[pageIndex - 1]!)
  //         .limit(limit)
  //         .snapshots()
  //         .listen((event) {
  //       userModel = [];
  //       for (DocumentSnapshot contract in event.docs) {
  //         dynamic a = contract.data();
  //         userModel.add(UserModel.fromMap(a));
  //       }
  //       lastDoc = event.docs.last;
  //       lastDocuments[pageIndex] = lastDoc;
  //       firstDoc = event.docs.first;

  //       if (mounted) {
  //         setState(() {});
  //       }
  //     });
  //   }
  //   setState(() {});
  // }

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
                  'Host',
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
                              searchController.clear();
                              ref
                                  .read(searchUserProvider.notifier)
                                  .update((state) => '');
                            }
                          },
                          icon: const Icon(
                            Icons.clear,
                            color: Colors.red,
                          )),
                  border: InputBorder.none,
                  hintText: 'Search "Host Name"',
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
                    var active = ref.watch(selectApproveProvider);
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
                                .read(selectApproveProvider.notifier)
                                .update((state) => newValue!);
                          },
                          items: <String>[
                            'Approved',
                            'Waiting',
                            'Rejected',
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
              if (ref.watch(selectApproveProvider) == "Approved")
                Padding(
                  padding: EdgeInsets.only(left: width * 0.03),
                  child: Consumer(
                    builder: (context, ref00, child) {
                      var active = ref.watch(selectActiveProvider);
                      return Container(
                        width: width * 0.1,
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
                                overlayColor: WidgetStatePropertyAll(
                                    Palette.primaryColor)),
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
                              'Blocked',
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
              // if (ref.watch(selectApproveProvider) == "Approved" &&
              //     ref.watch(selectActiveProvider) == "Active")
              //   Padding(
              //     padding: EdgeInsets.only(left: width * 0.03),
              //     child: GestureDetector(
              //       onTap: () {
              //         downloadExcel(
              //           context,
              //         );
              //       },
              //       child: Container(
              //           width: width * 0.2,
              //           height: height * 0.06,
              //           decoration: BoxDecoration(
              //             color: Palette.primaryColor,
              //             borderRadius: BorderRadius.circular(height * 0.02),
              //             boxShadow: [
              //               BoxShadow(
              //                   blurRadius: height * 0.01,
              //                   blurStyle: BlurStyle.outer)
              //             ],
              //           ),
              //           child: const Text('Download')),
              //     ),
              //   ),
            ],
          ),
          SizedBox(
            height: height * 0.025,
          ),
          Consumer(builder: (context, ref, child) {
            final searchData = ref.watch(searchUserProvider);
            Map<String, dynamic> mapData = {
              "status": ref.watch(selectApproveProvider),
              "search": searchData,
              "active": ref.watch(selectActiveProvider) == "Blocked"
            };
            var data = ref.watch(getApprovedHostProvider(jsonEncode(mapData)));
            String approve = ref.watch(selectApproveProvider);
            String active = ref.watch(selectActiveProvider);

            return data.when(
              data: (data) {
                if (data.docs.isEmpty) {
                  return const Center(child: Text("No Data"));
                }

                return SizedBox(
                  width: width * 0.8,
                  child: Scrollbar(
                    thumbVisibility: true,
                    controller: _scrollController,
                    child: PaginatedDataTable(
                        controller: _scrollController,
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
                              "Created Date",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Palette.white),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Email",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Palette.white),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Name",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Palette.white),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Phone",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Palette.white),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Coins per Second\nVideo/Audio",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Palette.white),
                            ),
                          ),
                          if (active != "Blocked")
                            const DataColumn(
                              label: Text(
                                "Action",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              ),
                            ),
                          if (approve == 'Approved')
                            const DataColumn(
                              label: Text(
                                "View",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              ),
                            ),
                          if (approve == 'Approved')
                            DataColumn(
                              label: Text(
                                active == "Active" ? "Block" : "Unblock",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              ),
                            ),
                        ],
                        source: HostRow(
                            active: active == "Active",
                            context: context,
                            ref: ref,
                            host: data,
                            status: approve)),
                  ),
                );
              },
              error: (error, stackTrace) {
                print(error.toString());
                return const SizedBox();
              },
              loading: () => const SizedBox(),
            );
          }),

          /* Builder(builder: (context) {
            String approve = ref.watch(selectApproveProvider);
            String active = ref.watch(selectActiveProvider);
            return Container(
              decoration: const BoxDecoration(
                color: Palette.primaryColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  bottomLeft: Radius.circular(30),
                ),
              ),
              width: width * 0.8,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: DataTable(
                    border: const TableBorder.symmetric(
                      inside: BorderSide.none,
                      outside: BorderSide(style: BorderStyle.none),
                    ),
                    dataRowColor: WidgetStateProperty.all(Colors.white),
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
                          "Created Date",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      const DataColumn(
                        label: Text(
                          "Email",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      const DataColumn(
                        label: Text(
                          "Name",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      const DataColumn(
                        label: Text(
                          "Phone",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      const DataColumn(
                        label: Text(
                          "Coins per Second\nVideo/Audio",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Palette.white),
                        ),
                      ),
                      if (active != "Blocked")
                        const DataColumn(
                          label: Text(
                            "Action",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                      if (approve == 'Approved')
                        const DataColumn(
                          label: Text(
                            "View",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                      if (approve == 'Approved')
                        DataColumn(
                          label: Text(
                            active == "Active" ? "Block" : "Unblock",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                    ],
                    rows: List.generate(hostModel.length, (index) {
                      String status = ref.watch(selectApproveProvider);
                      bool active = ref.watch(selectActiveProvider) == "Active";
                      bool isHovering = false;
                      bool isHovering2 = false;
                      bool isHovering3 = false;
                      TextEditingController phoneNumber = TextEditingController(
                          text: hostModel[index].phoneNumber);
                      TextEditingController name =
                          TextEditingController(text: hostModel[index].name);
                      TextEditingController email =
                          TextEditingController(text: hostModel[index].email);
                      TextEditingController coin = TextEditingController(
                          text: hostModel[index].coinPerSecond < 3
                              ? "3"
                              : hostModel[index].coinPerSecond.toString());
                      TextEditingController VideoCoin = TextEditingController(
                          text: hostModel[index].videoCoinPerSecond < 4
                              ? "4"
                              : hostModel[index].videoCoinPerSecond.toString());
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
                              DateFormat('dd/MM/yy')
                                  .format(hostModel[index].createdDate),
                              style: const TextStyle(color: Palette.black),
                            )),
                            DataCell(Text(
                              hostModel[index].email,
                              style: const TextStyle(color: Palette.black),
                            )),
                            DataCell(Text(
                              hostModel[index].name,
                              style: const TextStyle(color: Palette.black),
                            )),
                            DataCell(Text(
                              hostModel[index].phoneNumber,
                              style: const TextStyle(color: Palette.black),
                            )),
                            DataCell(Text(
                              "${hostModel[index].videoCoinPerSecond}/${hostModel[index].coinPerSecond}",
                              style: const TextStyle(color: Palette.black),
                            )),
                            if (active)
                              DataCell(ElevatedButton(
                                onPressed: () async {
                                  showDialog(
                                    context: context,
                                    builder: (ctx) => StatefulBuilder(
                                        builder: (context, set) {
                                      return AlertDialog(
                                        backgroundColor: Palette.primaryColor,
                                        content: SizedBox(
                                          height: height * 0.5,
                                          width: width * 0.55,
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                height: height * 0.1,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  SizedBox(
                                                    width: width * 0.26,
                                                    child: TextFormField(
                                                      readOnly: true,
                                                      controller: name,
                                                      keyboardType:
                                                          TextInputType.name,
                                                      cursorColor:
                                                          Palette.white,
                                                      style: const TextStyle(
                                                          color: Palette.white),
                                                      decoration:
                                                          InputDecoration(
                                                        labelText: 'Name',
                                                        labelStyle:
                                                            const TextStyle(
                                                                color: Palette
                                                                    .white),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      width *
                                                                          0.01),
                                                          borderSide:
                                                              const BorderSide(
                                                                  color: Palette
                                                                      .white),
                                                        ),
                                                        border:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      width *
                                                                          0.01),
                                                          borderSide:
                                                              const BorderSide(
                                                                  color: Palette
                                                                      .white),
                                                        ),
                                                        enabledBorder: OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        width *
                                                                            0.01),
                                                            borderSide:
                                                                const BorderSide(
                                                                    color: Palette
                                                                        .white)),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width * 0.26,
                                                    child: TextFormField(
                                                      readOnly: true,
                                                      controller: email,
                                                      keyboardType:
                                                          TextInputType.name,
                                                      cursorColor:
                                                          Palette.white,
                                                      style: const TextStyle(
                                                          color: Palette.white),
                                                      decoration:
                                                          InputDecoration(
                                                        labelText: 'Email',
                                                        labelStyle:
                                                            const TextStyle(
                                                                color: Palette
                                                                    .white),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      width *
                                                                          0.01),
                                                          borderSide:
                                                              const BorderSide(
                                                                  color: Palette
                                                                      .white),
                                                        ),
                                                        border:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      width *
                                                                          0.01),
                                                          borderSide:
                                                              const BorderSide(
                                                                  color: Palette
                                                                      .white),
                                                        ),
                                                        enabledBorder: OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        width *
                                                                            0.01),
                                                            borderSide:
                                                                const BorderSide(
                                                                    color: Palette
                                                                        .white)),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: height * 0.03,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  SizedBox(
                                                    width: width * 0.26,
                                                    child: TextFormField(
                                                      readOnly: true,
                                                      controller: phoneNumber,
                                                      keyboardType:
                                                          TextInputType.name,
                                                      cursorColor:
                                                          Palette.white,
                                                      style: const TextStyle(
                                                          color: Palette.white),
                                                      decoration:
                                                          InputDecoration(
                                                        labelText:
                                                            'Phone Number',
                                                        labelStyle:
                                                            const TextStyle(
                                                                color: Palette
                                                                    .white),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      width *
                                                                          0.01),
                                                          borderSide:
                                                              const BorderSide(
                                                                  color: Palette
                                                                      .white),
                                                        ),
                                                        border:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      width *
                                                                          0.01),
                                                          borderSide:
                                                              const BorderSide(
                                                                  color: Palette
                                                                      .white),
                                                        ),
                                                        enabledBorder: OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        width *
                                                                            0.01),
                                                            borderSide:
                                                                const BorderSide(
                                                                    color: Palette
                                                                        .white)),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width * 0.26,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        SizedBox(
                                                          width: width * 0.12,
                                                          child: TextFormField(
                                                            inputFormatters: [
                                                              FilteringTextInputFormatter
                                                                  .digitsOnly
                                                            ],
                                                            // readOnly:
                                                            //     coin.text == '0' ? false : true,
                                                            controller: coin,
                                                            keyboardType:
                                                                TextInputType
                                                                    .name,
                                                            cursorColor:
                                                                Palette.white,
                                                            style:
                                                                const TextStyle(
                                                                    color: Palette
                                                                        .white),
                                                            decoration:
                                                                InputDecoration(
                                                              labelText:
                                                                  'Coins',
                                                              labelStyle:
                                                                  const TextStyle(
                                                                      color: Palette
                                                                          .white),
                                                              focusedBorder:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(width *
                                                                            0.01),
                                                                borderSide: const BorderSide(
                                                                    color: Palette
                                                                        .white),
                                                              ),
                                                              border:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(width *
                                                                            0.01),
                                                                borderSide: const BorderSide(
                                                                    color: Palette
                                                                        .white),
                                                              ),
                                                              enabledBorder: OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                          width *
                                                                              0.01),
                                                                  borderSide:
                                                                      const BorderSide(
                                                                          color:
                                                                              Palette.white)),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width * 0.12,
                                                          child: TextFormField(
                                                            inputFormatters: [
                                                              FilteringTextInputFormatter
                                                                  .digitsOnly
                                                            ],
                                                            controller:
                                                                VideoCoin,
                                                            keyboardType:
                                                                TextInputType
                                                                    .name,
                                                            cursorColor:
                                                                Palette.white,
                                                            style:
                                                                const TextStyle(
                                                                    color: Palette
                                                                        .white),
                                                            decoration:
                                                                InputDecoration(
                                                              labelText:
                                                                  'Video Coin per Second',
                                                              labelStyle:
                                                                  const TextStyle(
                                                                      color: Palette
                                                                          .white),
                                                              focusedBorder:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(width *
                                                                            0.01),
                                                                borderSide: const BorderSide(
                                                                    color: Palette
                                                                        .white),
                                                              ),
                                                              border:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(width *
                                                                            0.01),
                                                                borderSide: const BorderSide(
                                                                    color: Palette
                                                                        .white),
                                                              ),
                                                              enabledBorder: OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                          width *
                                                                              0.01),
                                                                  borderSide:
                                                                      const BorderSide(
                                                                          color:
                                                                              Palette.white)),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: height * 0.05,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceAround,
                                                children: [
                                                  if (status != 'Waiting')
                                                    MouseRegion(
                                                      onEnter: (_) {
                                                        set(() {
                                                          isHovering = true;
                                                        });
                                                      },
                                                      onExit: (_) {
                                                        set(() {
                                                          isHovering = false;
                                                        });
                                                      },
                                                      child: InkWell(
                                                        onTap: () {
                                                          Navigator.pop(
                                                              context);
                                                          // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const HostList(),), (route) => false,);
                                                        },
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                              border: Border.all(
                                                                  color: isHovering
                                                                      ? Palette
                                                                          .primaryColor
                                                                      : Palette
                                                                          .white),
                                                              color: isHovering
                                                                  ? Palette
                                                                      .white
                                                                  : Palette
                                                                      .primaryColor,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          width *
                                                                              0.015)),
                                                          height: height * 0.05,
                                                          width: width * 0.15,
                                                          child: Center(
                                                            child: Text(
                                                              "Cancel",
                                                              style: TextStyle(
                                                                  color: isHovering
                                                                      ? Palette
                                                                          .primaryColor
                                                                      : Palette
                                                                          .white),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  // SizedBox(width: width*0.05,),

                                                  // SizedBox(width: width*0.05,),
                                                  if (status != 'Rejected')
                                                    MouseRegion(
                                                      onEnter: (_) {
                                                        set(() {
                                                          isHovering3 = true;
                                                        });
                                                      },
                                                      onExit: (_) {
                                                        set(() {
                                                          isHovering3 = false;
                                                        });
                                                      },
                                                      child: InkWell(
                                                        onTap: () async {
                                                          bool proeed = await alert(
                                                              context,
                                                              'Do you want to reject this host?');
                                                          if (proeed) {
                                                            HostModel host =
                                                                hostModel[index]
                                                                    .copyWith(
                                                                        status:
                                                                            2);
                                                            hostModel[index]
                                                                .reference
                                                                .update(host
                                                                    .toJson());
                                                          }
                                                          Navigator.pop(
                                                              context);
                                                        },
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                              border: Border.all(
                                                                  color: isHovering3
                                                                      ? Palette
                                                                          .primaryColor
                                                                      : Palette
                                                                          .white),
                                                              color: isHovering3
                                                                  ? Palette
                                                                      .white
                                                                  : Palette
                                                                      .primaryColor,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          width *
                                                                              0.015)),
                                                          height: height * 0.05,
                                                          width: width * 0.15,
                                                          child: Center(
                                                            child: Text(
                                                              "Reject",
                                                              style: TextStyle(
                                                                  color: isHovering3
                                                                      ? Palette
                                                                          .primaryColor
                                                                      : Palette
                                                                          .white),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  if (status != 'Approved')
                                                    MouseRegion(
                                                      onEnter: (_) {
                                                        set(() {
                                                          isHovering2 = true;
                                                        });
                                                      },
                                                      onExit: (_) {
                                                        set(() {
                                                          isHovering2 = false;
                                                        });
                                                      },
                                                      child: InkWell(
                                                        onTap: () async {
                                                          if (coin.text ==
                                                              '0') {
                                                            return showSnackBarOfFailure(
                                                                context,
                                                                'Please Enter Coins Per Second');
                                                          } else if (VideoCoin
                                                                  .text ==
                                                              '0') {
                                                            return showSnackBarOfFailure(
                                                                context,
                                                                'Please Enter Video Call Coins Per Second');
                                                          }

                                                          bool proeed = await alert(
                                                              context,
                                                              'Do you want to Approve this host?');
                                                          if (proeed) {
                                                            HostModel host =
                                                                hostModel[index]
                                                                    .copyWith(
                                                              status: 1,
                                                              coinPerSecond: double
                                                                  .tryParse(coin
                                                                      .text
                                                                      .trim()),
                                                              videoCoinPerSecond:
                                                                  double.tryParse(
                                                                      VideoCoin
                                                                          .text
                                                                          .trim()),
                                                            );
                                                            hostModel[index]
                                                                .reference
                                                                .update(host
                                                                    .toJson());
                                                            showSnackBarOfSuccess(
                                                                context,
                                                                'Approved This Host');
                                                          }
                                                          Navigator.pop(
                                                              context);
                                                        },
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                              border: Border.all(
                                                                  color: isHovering2
                                                                      ? Palette
                                                                          .primaryColor
                                                                      : Palette
                                                                          .white),
                                                              color: isHovering2
                                                                  ? Palette
                                                                      .white
                                                                  : Palette
                                                                      .primaryColor,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          width *
                                                                              0.015)),
                                                          height: height * 0.05,
                                                          width: width * 0.15,
                                                          child: Center(
                                                            child: Text(
                                                              "Approve",
                                                              style: TextStyle(
                                                                  color: isHovering2
                                                                      ? Palette
                                                                          .primaryColor
                                                                      : Palette
                                                                          .white),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    }),
                                  );
                                },
                                child: const Text("Action"),
                              )),
                            if (status == 'Approved')
                              DataCell(ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => EditHost(
                                            hostModel: hostModel[index]),
                                      ));
                                },
                                child: const Text('View'),
                              )),
                            if (status == 'Approved')
                              DataCell(ElevatedButton(
                                onPressed: () async {
                                  if (active) {
                                    bool proceed = await alert(context,
                                        'Do You Want To Block This Host?');
                                    if (proceed) {
                                      hostModel[index]
                                          .reference
                                          .update(hostModel[index]
                                              .copyWith(
                                                block: true,
                                                available: false,
                                              )
                                              .toJson());
                                    }
                                  } else {
                                    bool proceed = await alert(context,
                                        'Do You Want To Unblock This Host?');
                                    if (proceed) {
                                      hostModel[index]
                                          .reference
                                          .update(hostModel[index]
                                              .copyWith(
                                                block: false,
                                              )
                                              .toJson());
                                    }
                                  }
                                },
                                child: Text(
                                  active ? 'Block' : "Unblock",
                                  style: const TextStyle(color: Palette.red),
                                ),
                              ))
                          ]);
                    }),
                  ),
                ),
              ),
            );
          }),
       */
          SizedBox(
            height: height * 0.1,
          ),
        ],
      ),
    );
  }
}

class HostRow extends DataTableSource {
  QuerySnapshot host;
  final BuildContext context;
  final WidgetRef ref;
  final String status;
  final bool active;

  HostRow(
      {required this.context,
      required this.host,
      required this.ref,
      required this.active,
      required this.status});

  @override
  DataRow? getRow(int index) {
    bool isHovering = false;
    bool isHovering2 = false;
    bool isHovering3 = false;

    HostModel hostModel =
        HostModel.fromJson(host.docs[index].data() as Map<String, dynamic>);
    TextEditingController phoneNumber =
        TextEditingController(text: hostModel.phoneNumber);
    TextEditingController name = TextEditingController(text: hostModel.name);
    TextEditingController email = TextEditingController(text: hostModel.email);
    TextEditingController coin = TextEditingController(
        text: hostModel.coinPerSecond < 3
            ? "3"
            : hostModel.coinPerSecond.toString());
    TextEditingController VideoCoin = TextEditingController(
        text: hostModel.videoCoinPerSecond < 4
            ? "4"
            : hostModel.videoCoinPerSecond.toString());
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
            DateFormat('dd/MM/yy').format(hostModel.createdDate),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            hostModel.email,
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            hostModel.name,
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            hostModel.phoneNumber,
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            "${hostModel.videoCoinPerSecond}/${hostModel.coinPerSecond}",
            style: const TextStyle(color: Palette.black),
          )),
          if (active)
            DataCell(ElevatedButton(
              onPressed: () async {
                showDialog(
                  context: context,
                  builder: (ctx) => StatefulBuilder(builder: (context, set) {
                    return AlertDialog(
                      backgroundColor: Palette.primaryColor,
                      content: SizedBox(
                        height: height * 0.5,
                        width: width * 0.55,
                        child: Column(
                          children: [
                            SizedBox(
                              height: height * 0.1,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: width * 0.26,
                                  child: TextFormField(
                                    readOnly: true,
                                    controller: name,
                                    keyboardType: TextInputType.name,
                                    cursorColor: Palette.white,
                                    style:
                                        const TextStyle(color: Palette.white),
                                    decoration: InputDecoration(
                                      labelText: 'Name',
                                      labelStyle:
                                          const TextStyle(color: Palette.white),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(width * 0.01),
                                        borderSide: const BorderSide(
                                            color: Palette.white),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(width * 0.01),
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
                                SizedBox(
                                  width: width * 0.26,
                                  child: TextFormField(
                                    readOnly: true,
                                    controller: email,
                                    keyboardType: TextInputType.name,
                                    cursorColor: Palette.white,
                                    style:
                                        const TextStyle(color: Palette.white),
                                    decoration: InputDecoration(
                                      labelText: 'Email',
                                      labelStyle:
                                          const TextStyle(color: Palette.white),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(width * 0.01),
                                        borderSide: const BorderSide(
                                            color: Palette.white),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(width * 0.01),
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
                              ],
                            ),
                            SizedBox(
                              height: height * 0.03,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: width * 0.26,
                                  child: TextFormField(
                                    readOnly: true,
                                    controller: phoneNumber,
                                    keyboardType: TextInputType.name,
                                    cursorColor: Palette.white,
                                    style:
                                        const TextStyle(color: Palette.white),
                                    decoration: InputDecoration(
                                      labelText: 'Phone Number',
                                      labelStyle:
                                          const TextStyle(color: Palette.white),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(width * 0.01),
                                        borderSide: const BorderSide(
                                            color: Palette.white),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(width * 0.01),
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
                                SizedBox(
                                  width: width * 0.26,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: width * 0.12,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly
                                          ],
                                          // readOnly:
                                          //     coin.text == '0' ? false : true,
                                          controller: coin,
                                          keyboardType: TextInputType.name,
                                          cursorColor: Palette.white,
                                          style: const TextStyle(
                                              color: Palette.white),
                                          decoration: InputDecoration(
                                            labelText: 'Coins',
                                            labelStyle: const TextStyle(
                                                color: Palette.white),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.white),
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.white),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        width * 0.01),
                                                borderSide: const BorderSide(
                                                    color: Palette.white)),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width * 0.12,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly
                                          ],
                                          controller: VideoCoin,
                                          keyboardType: TextInputType.name,
                                          cursorColor: Palette.white,
                                          style: const TextStyle(
                                              color: Palette.white),
                                          decoration: InputDecoration(
                                            labelText: 'Video Coin per Second',
                                            labelStyle: const TextStyle(
                                                color: Palette.white),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.white),
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.white),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        width * 0.01),
                                                borderSide: const BorderSide(
                                                    color: Palette.white)),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: height * 0.05,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                if (status != 'Waiting')
                                  MouseRegion(
                                    onEnter: (_) {
                                      set(() {
                                        isHovering = true;
                                      });
                                    },
                                    onExit: (_) {
                                      set(() {
                                        isHovering = false;
                                      });
                                    },
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                        // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const HostList(),), (route) => false,);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: isHovering
                                                    ? Palette.primaryColor
                                                    : Palette.white),
                                            color: isHovering
                                                ? Palette.white
                                                : Palette.primaryColor,
                                            borderRadius: BorderRadius.circular(
                                                width * 0.015)),
                                        height: height * 0.05,
                                        width: width * 0.15,
                                        child: Center(
                                          child: Text(
                                            "Cancel",
                                            style: TextStyle(
                                                color: isHovering
                                                    ? Palette.primaryColor
                                                    : Palette.white),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                // SizedBox(width: width*0.05,),

                                // SizedBox(width: width*0.05,),
                                if (status != 'Rejected')
                                  MouseRegion(
                                    onEnter: (_) {
                                      set(() {
                                        isHovering3 = true;
                                      });
                                    },
                                    onExit: (_) {
                                      set(() {
                                        isHovering3 = false;
                                      });
                                    },
                                    child: InkWell(
                                      onTap: () async {
                                        bool proeed = await alert(context,
                                            'Do you want to reject this host?');
                                        if (proeed) {
                                          HostModel host =
                                              hostModel.copyWith(status: 2);
                                          hostModel.reference
                                              .update(host.toJson());
                                        }
                                        Navigator.pop(context);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: isHovering3
                                                    ? Palette.primaryColor
                                                    : Palette.white),
                                            color: isHovering3
                                                ? Palette.white
                                                : Palette.primaryColor,
                                            borderRadius: BorderRadius.circular(
                                                width * 0.015)),
                                        height: height * 0.05,
                                        width: width * 0.15,
                                        child: Center(
                                          child: Text(
                                            "Reject",
                                            style: TextStyle(
                                                color: isHovering3
                                                    ? Palette.primaryColor
                                                    : Palette.white),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                if (status != 'Approved')
                                  MouseRegion(
                                    onEnter: (_) {
                                      set(() {
                                        isHovering2 = true;
                                      });
                                    },
                                    onExit: (_) {
                                      set(() {
                                        isHovering2 = false;
                                      });
                                    },
                                    child: InkWell(
                                      onTap: () async {
                                        if (coin.text == '0') {
                                          return showSnackBarOfFailure(context,
                                              'Please Enter Coins Per Second');
                                        } else if (VideoCoin.text == '0') {
                                          return showSnackBarOfFailure(context,
                                              'Please Enter Video Call Coins Per Second');
                                        }

                                        bool proeed = await alert(context,
                                            'Do you want to Approve this host?');
                                        if (proeed) {
                                          HostModel host = hostModel.copyWith(
                                            status: 1,
                                            voiceCall: true,
                                            coinPerSecond: double.tryParse(
                                                coin.text.trim()),
                                            videoCoinPerSecond: double.tryParse(
                                                VideoCoin.text.trim()),
                                          );
                                          hostModel.reference
                                              .update(host.toJson());
                                          showSnackBarOfSuccess(
                                              context, 'Approved This Host');
                                        }
                                        Navigator.pop(context);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: isHovering2
                                                    ? Palette.primaryColor
                                                    : Palette.white),
                                            color: isHovering2
                                                ? Palette.white
                                                : Palette.primaryColor,
                                            borderRadius: BorderRadius.circular(
                                                width * 0.015)),
                                        height: height * 0.05,
                                        width: width * 0.15,
                                        child: Center(
                                          child: Text(
                                            "Approve",
                                            style: TextStyle(
                                                color: isHovering2
                                                    ? Palette.primaryColor
                                                    : Palette.white),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                );
              },
              child: const Text("Action"),
            )),
          if (status == 'Approved')
            DataCell(ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditHost(hostModel: hostModel),
                    ));
              },
              child: const Text('View'),
            )),
          if (status == 'Approved')
            DataCell(ElevatedButton(
              onPressed: () async {
                if (active) {
                  bool proceed =
                      await alert(context, 'Do You Want To Block This Host?');
                  if (proceed) {
                    hostModel.reference.update(hostModel
                        .copyWith(
                          block: true,
                          available: false,
                        )
                        .toJson());
                  }
                } else {
                  bool proceed =
                      await alert(context, 'Do You Want To Unblock This Host?');
                  if (proceed) {
                    hostModel.reference.update(hostModel
                        .copyWith(
                          block: false,
                        )
                        .toJson());
                  }
                }
              },
              child: Text(
                active ? 'Block' : "Unblock",
                style: const TextStyle(color: Palette.red),
              ),
            ))
        ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  // TODO: implement rowCount
  int get rowCount => host.docs.length;

  @override
  // TODO: implement selectedRowCount
  int get selectedRowCount => 0;
}
