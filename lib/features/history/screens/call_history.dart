import 'dart:convert';
import 'dart:developer';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/features/history/controller/wallet_controller.dart';
import 'package:hello_talk_admin/features/host/controller/host_controller.dart';
import 'package:hello_talk_admin/features/host/screens/edit_host.dart';
import 'package:hello_talk_admin/features/users/controller/user_controller.dart';
import 'package:hello_talk_admin/main.dart';
import 'package:hello_talk_admin/models/call_model.dart';
import 'package:intl/intl.dart';

class CallHistory extends ConsumerStatefulWidget {
  const CallHistory({super.key});

  @override
  ConsumerState<CallHistory> createState() => _CallHistoryState();
}

class _CallHistoryState extends ConsumerState<CallHistory> {
  final selectActiveProvider = StateProvider<String>((ref) => "Attend");
  final selectedApp = StateProvider<String>((ref) => "Koottukaari");
  TextEditingController searchController = TextEditingController();
  final searchUserProvider = StateProvider<String>((ref) => '');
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

  @override
  void initState() {
    fromDate = DateTime(now.year, now.month, now.day, 0, 0, 0);
    toDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
    super.initState();
  }

  Map<String, Map<String, dynamic>> getMissedCount(QuerySnapshot event) {
    Map<String, Map<String, dynamic>> missedHost = {};

    for (var doc in event.docs) {
      var data = doc.data() as Map<String, dynamic>;

      String hostId = data["hostId"];
      String name = data["hostName"];

      if (missedHost.containsKey(hostId)) {
        // Increase the count if hostId already exists
        missedHost[hostId]!["count"] =
            (missedHost[hostId]!["count"] as int) + 1;
      } else {
        // Add a new entry for this hostId
        missedHost[hostId] = {
          "name": name,
          "count": 1,
        };
      }
    }

    // Convert map to list for sorting
    var sortedList = missedHost.entries.toList()
      ..sort((a, b) =>
          (b.value["count"] as int).compareTo(a.value["count"] as int));

    // Convert back to LinkedHashMap to preserve order
    var sortedMap = Map.fromEntries(sortedList);

    log("missedHost $sortedMap");
    return sortedMap;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Call History',
                  style: GoogleFonts.philosopher(
                      color: Palette.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: width < 900 ? 22 : width * 0.015),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Container(
              height: 50,
              width: width < 900 ? width * 0.9 : width * 0.35,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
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
                    suffixIcon: IconButton(
                        onPressed: () {
                          if (searchController.text.trim().isNotEmpty) {
                            searchController.clear();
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
                        fontSize: width < 900 ? 14 : width * (0.012),
                        color: Palette.primaryColor),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10)),
              ),
            ),
          ),
          SizedBox(
            height: height * 0.025,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Wrap(
              spacing: 15,
              runSpacing: 10,
              alignment: WrapAlignment.start,
              children: [
                Consumer(
                  builder: (context, ref00, child) {
                    var active = ref.watch(selectActiveProvider);
                    return Container(
                      width: width < 600 ? width * 0.9 : 180,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Palette.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton2(
                          style: const TextStyle(
                              fontSize: 14,
                              color: Palette.white,
                              fontWeight: FontWeight.bold),
                          iconStyleData: const IconStyleData(
                              iconEnabledColor: Palette.white),
                          value: active,
                          onChanged: (newValue) {
                            ref
                                .read(selectActiveProvider.notifier)
                                .update((state) => newValue!);
                          },
                          items: <String>[
                            'Attend',
                            'Rejected',
                            'Missed',
                          ].map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: const TextStyle(fontSize: 14),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    );
                  },
                ),
                Consumer(
                  builder: (context, ref00, child) {
                    var active = ref.watch(selectedApp);
                    return Container(
                      width: width < 600 ? width * 0.9 : 180,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Palette.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton2(
                          style: const TextStyle(
                              fontSize: 14,
                              color: Palette.white,
                              fontWeight: FontWeight.bold),
                          iconStyleData: const IconStyleData(
                              iconEnabledColor: Palette.white),
                          value: active,
                          onChanged: (newValue) {
                            ref
                                .read(selectedApp.notifier)
                                .update((state) => newValue!);
                          },
                          items: <String>[
                            'Koottukaari',
                            'CoolTalk',
                            'TimePass',
                            'All',
                          ].map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: const TextStyle(fontSize: 14),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    );
                  },
                ),
                GestureDetector(
                  onTap: () {
                    selectFromDate(context);
                  },
                  child: Container(
                    width: width < 600 ? width * 0.9 : 140,
                    height: 45,
                    decoration: BoxDecoration(
                      color: Palette.primaryColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        fromDate == null ? "From Date" : DateFormat('dd-MM-yy').format(fromDate!),
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Palette.white),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    selectTodDate(context);
                  },
                  child: Container(
                    width: width < 600 ? width * 0.9 : 140,
                    height: 45,
                    decoration: BoxDecoration(
                      color: Palette.primaryColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        toDate == null ? "To Date" : DateFormat('dd-MM-yy').format(toDate!),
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
          SizedBox(
            height: height * 0.04,
          ),
          Consumer(builder: (context, ref, child) {
            Map<String, dynamic> mapData = {
              "search": ref.watch(searchUserProvider),
              "endDate": toDate!.toIso8601String(),
              "startDat": fromDate!.toIso8601String(),
              "status": ref.watch(selectActiveProvider),
              "appName": ref.watch(selectedApp),
            };
            var data = ref.watch(getCallHistoryProvider(jsonEncode(mapData)));

            return data.when(
              data: (data) {
                log('data ${data.docs.length}');
                if (data.docs.isEmpty) {
                  return const Text("No Data");
                }
                Map<String, Map<String, dynamic>> missedHost = {};
                if (ref.watch(selectActiveProvider) == "Missed") {
                  missedHost = getMissedCount(data);
                }

                return SizedBox(
                  width: width * 0.95,
                  child: Column(
                    children: [
                      if (ref.watch(selectActiveProvider) == "Missed")
                        MissedHostGrid(missedHost: missedHost),
                      PaginatedDataTable(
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
                            if (ref.watch(selectActiveProvider) == "Attend")
                              const DataColumn(
                                label: Text(
                                  "Accepted time",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Palette.white),
                                ),
                              ),
                            if (ref.watch(selectActiveProvider) == "Attend")
                              const DataColumn(
                                label: Text(
                                  "EndTime",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Palette.white),
                                ),
                              ),
                            if (ref.watch(selectActiveProvider) == "Attend")
                              const DataColumn(
                                label: Text(
                                  "Call Duration",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Palette.white),
                                ),
                              ),
                            if (ref.watch(selectActiveProvider) == "Attend")
                              const DataColumn(
                                label: Text(
                                  "Coin",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Palette.white),
                                ),
                              ),
                            if (ref.watch(selectActiveProvider) == "Rejected")
                              const DataColumn(
                                label: Text(
                                  "Rejected By",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Palette.white),
                                ),
                              ),
                            const DataColumn(
                              label: Text(
                                "User",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              ),
                            ),
                            const DataColumn(
                              label: Text(
                                "Host ",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              ),
                            ),
                            const DataColumn(
                              label: Text(
                                "Call Id",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              ),
                            ),
                          ],
                          source: CallHistoryRow(
                              context: context,
                              ref: ref,
                              plan: data,
                              states: ref.watch(selectActiveProvider) ==
                                      "Attend"
                                  ? 1
                                  : ref.watch(selectActiveProvider) == "Missed"
                                      ? 2
                                      : ref.watch(selectActiveProvider) ==
                                              "Rejected"
                                          ? 3
                                          : 0)),
                    ],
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

class CallHistoryRow extends DataTableSource {
  QuerySnapshot plan;
  final BuildContext context;
  final WidgetRef ref;
  final int states;
  CallHistoryRow(
      {required this.context,
      required this.ref,
      required this.plan,
      required this.states});

  @override
  DataRow? getRow(int index) {
    CallModel callModel =
        CallModel.fromJson(plan.docs[index].data() as Map<String, dynamic>);

    DateTime? startTime =
        callModel.acceptedTime; // Convert Timestamp to DateTime
    DateTime? endTime = callModel.endTime; // Convert Timestamp to DateTime

    // Duration? difference = endTime?.difference(startTime!);

    String formattedDuration = "";

    if (endTime != null && callModel.accepted == true && startTime != null) {
      Duration? difference = endTime.difference(startTime);
      // print("ddddddddddddddddddddd${difference}");

      int hours = difference.inHours;
      int minutes = difference.inMinutes % 60; // Get remaining minutes
      int seconds = difference.inSeconds % 60; // Get remaining seconds

      // Format hours, minutes, and seconds to have two digits using padLeft
      String formattedHours = hours.toString().padLeft(2, '0');
      String formattedMinutes = minutes.toString().padLeft(2, '0');
      String formattedSeconds = seconds.toString().padLeft(2, '0');

      // Combine into formatted string
      formattedDuration = '$formattedHours:$formattedMinutes:$formattedSeconds';
      // print("jjjjjjjjjjjjjjjjjjjjjj");
      // print( callModel.endTime);
      // print(callModel.acceptedTime);
      // print(formattedDuration);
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
          DataCell(Text(
            DateFormat('dd/MM/yy hh:mm aa').format(callModel.createdDate),
            style: const TextStyle(color: Palette.black),
          )),
          if (states == 1)
            DataCell(Text(
              DateFormat(' hh:mm:ss aa').format(callModel.acceptedTime!),
              style: const TextStyle(color: Palette.black),
            )),
          if (states == 1)
            DataCell(Text(
              DateFormat(' hh:mm:ss aa').format(callModel.endTime!),
              style: const TextStyle(color: Palette.black),
            )),
          if (states == 1)
            DataCell(Text(
              formattedDuration.isNotEmpty ? formattedDuration : "Not Attended",
              style: const TextStyle(
                  fontSize: 16), // Optional: you can adjust the style as needed
            )),
          if (states == 1)
            DataCell(Text(
              callModel.coinUsed.toString(),
              style: const TextStyle(color: Palette.black),
            )),
          if (states == 3)
            DataCell(Text(
              callModel.rejectedBy.toString(),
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

class MissedHostGrid extends StatefulWidget {
  final Map<String, Map<String, dynamic>> missedHost;

  const MissedHostGrid({super.key, required this.missedHost});

  @override
  State<MissedHostGrid> createState() => _MissedHostGridState();
}

class _MissedHostGridState extends State<MissedHostGrid> {
  final int _rowsPerPage = 10; // total items per page
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    var keys = widget.missedHost.keys.toList();

    // pagination logic
    int startIndex = _currentPage * _rowsPerPage;
    int endIndex = (_currentPage + 1) * _rowsPerPage;
    if (endIndex > keys.length) endIndex = keys.length;

    var pageItems = keys.sublist(startIndex, endIndex);

    return Column(
      children: [
        // grid layout
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: pageItems.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: width < 600 ? 1 : (width < 1200 ? 2 : 3), // dynamic columns
            mainAxisExtent: 60, // row height
          ),
          itemBuilder: (context, index) {
            String hostId = pageItems[index];
            var data = widget.missedHost[hostId]!;

            return Consumer(builder: (context, ref, child) {
              return GestureDetector(
                onTap: () async {
                  // show loader immediately
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) =>
                        const Center(child: CircularProgressIndicator()),
                  );

                  // wait for data
                  ref.read(getHostByIdProvider(hostId).future).then((value) {
                    Navigator.pop(context); // close loader
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditHost(hostModel: value),
                      ),
                    );
                  }).catchError((e) {
                    Navigator.pop(context); // close loader on error
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Failed to load host: $e")),
                    );
                  });
                },
                child: Card(
                  margin: const EdgeInsets.all(6),
                  child: Center(
                    child: Text(
                      "${data["name"]} (${data["count"]})",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              );
            });
          },
        ),

        // pagination controls
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: _currentPage > 0
                  ? () => setState(() => _currentPage--)
                  : null,
              icon: const Icon(Icons.chevron_left),
            ),
            Text("Page ${_currentPage + 1}"),
            IconButton(
              onPressed: endIndex < keys.length
                  ? () => setState(() => _currentPage++)
                  : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }
}
