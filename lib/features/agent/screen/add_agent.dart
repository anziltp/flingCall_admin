import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/features/host/controller/host_controller.dart';
import 'package:hello_talk_admin/main.dart';
import 'package:intl/intl.dart';

class AddAgent extends StatefulWidget {
  const AddAgent({super.key});

  @override
  State<AddAgent> createState() => _AddAgentState();
}

class _AddAgentState extends State<AddAgent> {
  TextEditingController agentName = TextEditingController();
  TextEditingController agentCode = TextEditingController();
  TextEditingController voiceCallAmount = TextEditingController();
  TextEditingController videoCallAmount = TextEditingController();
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
                  'Add Agent',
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
                  controller: agentName,
                  keyboardType: TextInputType.emailAddress,
                  cursorColor: Palette.primaryColor,
                  style: TextStyle(color: Palette.primaryColor),
                  decoration: InputDecoration(
                    labelText: 'Agent Name',
                    labelStyle:TextStyle(color: Palette.primaryColor),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(width * 0.01),
                      borderSide:  BorderSide(color: Palette.primaryColor),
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
                width: width * (0.3),
                child: TextFormField(
                  controller: agentCode,
                  keyboardType: TextInputType.emailAddress,
                  cursorColor: Palette.primaryColor,
                  style: const TextStyle(color: Palette.primaryColor),
                  decoration: InputDecoration(
                    labelText: 'Agent Code',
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
            ],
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
                  controller: voiceCallAmount,
                  keyboardType: TextInputType.number,
                  cursorColor: Palette.primaryColor,
                  style: const TextStyle(color: Palette.primaryColor),
                  decoration: InputDecoration(
                    labelText: 'Voice Call Amount',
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
                width: width * (0.3),
                child: TextFormField(
                  controller: videoCallAmount,
                  keyboardType: TextInputType.number,
                  cursorColor: Palette.primaryColor,
                  style: const TextStyle(color: Palette.primaryColor),
                  decoration: InputDecoration(
                    labelText: 'Video Call Amount',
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
            ],
          ),
          SizedBox(
            height: height * 0.05,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {
                  agentCode.clear();
                  agentName.clear();
                  voiceCallAmount.clear();
                  videoCallAmount.clear();
                  setState(() {});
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
              ElevatedButton(
                onPressed: () async {
                  if (agentName.text.trim().isEmpty) {
                    return showSnackBarOfFailure(context, 'Enter Agent Name');
                  } else if (agentCode.text.trim().isEmpty) {
                    return showSnackBarOfFailure(context, 'Enter Agent Code');
                  } else if (voiceCallAmount.text.trim().isEmpty) {
                    return showSnackBarOfFailure(
                        context, 'Enter Agent Voice Call Amount');
                  } else if (videoCallAmount.text.trim().isEmpty) {
                    return showSnackBarOfFailure(
                        context, 'Enter Agent Video Call Amount');
                  } else {
                    bool proceed =
                        await alert(context, "Do you want to add this Agent");

                    if (proceed) {
                      var data = await FirebaseFirestore.instance
                          .collection(FirebaseConstants.agentsCollections)
                          .where('deleted', isEqualTo: false)
                          .where('agentCode', isEqualTo: agentCode.text.trim())
                          .get();
                      if (data.docs.isNotEmpty) {
                        showSnackBarOfFailure(context,
                            'Agent ID has already been taken, Please change ID');
                      } else {
                        FirebaseFirestore.instance
                            .collection(FirebaseConstants.agentsCollections)
                            .doc(agentCode.text.trim())
                            .set({
                          "agentName": agentName.text.trim(),
                          'agentCode': agentCode.text.trim(),
                          "deleted": false,
                          "videoCallAmount":
                              double.tryParse(videoCallAmount.text.trim()),
                          "voiceCallAmount":
                              double.tryParse(voiceCallAmount.text.trim()),
                          "createdDate": DateTime.now(),
                          'search': setSearchParam(
                              '${agentName.text.trim().toUpperCase()} ${agentCode.text.trim()}')
                        }).then(
                          (value) {
                            agentCode.clear();
                            agentName.clear();
                            voiceCallAmount.clear();
                            videoCallAmount.clear();
                            setState(() {});
                            showSnackBarOfSuccess(context,
                                'Agent creation completed successfully');
                          },
                        );
                      }
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(width * 0.14, height * 0.08),
                  backgroundColor: Palette.primaryColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(height * 0.02),
                      side: const BorderSide(color: Palette.primaryColor)),
                ),
                child: Text(
                  'Add',
                  style: TextStyle(
                      fontSize: width * 0.0125,
                      fontWeight: FontWeight.bold,
                      color: Palette.white),
                ),
              )
            ],
          ),
          const AgentsList(),
        ],
      ),
    );
  }
}

class AgentsList extends ConsumerStatefulWidget {
  const AgentsList({super.key});

  @override
  ConsumerState<AgentsList> createState() => _AgentsListState();
}

class _AgentsListState extends ConsumerState<AgentsList> {
  final searchUserProvider = StateProvider<String>((ref) => '');
  TextEditingController searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final selectApproveProvider = StateProvider<String>((ref) => "Active");

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(children: [
        SizedBox(
          height: height * (0.03),
        ),
        SizedBox(
          height: height * 0.1,
          width: width * 0.8,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Agents',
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
                hintText: 'Search Agent Name or ID',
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
            ),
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
          };
          var data = ref.watch(getAllAgentsProvider(jsonEncode(mapData)));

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
                            "Created Date",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Agent Name",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Palette.white),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Agent Code",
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
                      source: AgentRow(
                          context: context,
                          ref: ref,
                          host: data,
                          status: ref.watch(selectApproveProvider))),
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
      ]),
    );
  }
}

class AgentRow extends DataTableSource {
  QuerySnapshot host;
  final BuildContext context;
  final WidgetRef ref;
  final String status;

  AgentRow(
      {required this.context,
      required this.host,
      required this.ref,
      required this.status});

  @override
  DataRow? getRow(int index) {
    DocumentSnapshot agent = host.docs[index];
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
            DateFormat('dd/MM/yy').format(agent['createdDate'].toDate()),
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            agent['agentName'],
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(Text(
            agent['agentCode'],
            style: const TextStyle(color: Palette.black),
          )),
          DataCell(ElevatedButton(
            onPressed: () async {
              if (status == 'Active') {
                bool proceed =
                    await alert(context, 'Do You Want To Delete This Host?');
                if (proceed) {
                  agent.reference.update({'deleted': true});
                }
              } else {
                bool proceed =
                    await alert(context, 'Do You Want To Active This Host?');
                if (proceed) {
                  agent.reference.update({'deleted': false});
                }
              }
            },
            child: Text(
              status == 'Active' ? 'Block' : "Unblock",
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
