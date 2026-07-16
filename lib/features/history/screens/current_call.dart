import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/features/auth/screens/dashboad.dart';
import 'package:hello_talk_admin/features/history/controller/wallet_controller.dart';
import 'package:hello_talk_admin/main.dart';

class CurrentCall extends ConsumerStatefulWidget {
  const CurrentCall({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CurrentCallState();
}

class _CurrentCallState extends ConsumerState<CurrentCall> {
  DateTime now = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
          Column(
            children: [
              const Text("Connecting"),
              Consumer(builder: (context, ref, child) {
                var data = ref.watch(getRingingCallsProvider);
                return data.when(
                  data: (data) {
                    return SizedBox(
                      width: width < 1200 ? width * 0.95 : width * 0.3,
                      child: Column(
                        children: [
                          PaginatedDataTable(
                              showEmptyRows: false,
                              rowsPerPage: data.docs.length <= 10
                                  ? data.docs.length
                                  : 10,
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
                                    "Available Coin",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Call Start Time",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "User",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Host ",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Host Id",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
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
                              )),
                        ],
                      ),
                    );
                  },
                  error: (error, stackTrace) {
                    log("connecting call error $error");
                    return const SizedBox();
                  },
                  loading: () => const SizedBox(),
                );
              }),
            ],
          ),
          Column(
            children: [
              const Text("In Call"),
              Consumer(builder: (context, ref, child) {
                var data = ref.watch(getInCallCallsProvider);
                return data.when(
                  data: (data) {
                    return SizedBox(
                      width: width < 1200 ? width * 0.95 : width * 0.3,
                      child: Column(
                        children: [
                          PaginatedDataTable(
                              showEmptyRows: false,
                              rowsPerPage: data.docs.length <= 10
                                  ? data.docs.length
                                  : 10,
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
                                    "Action",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Duration",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Available Coin",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Call Start Time",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "User",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Host ",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Host Id",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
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
                                inCall: true,
                                ref: ref,
                                plan: data,
                              )),
                        ],
                      ),
                    );
                  },
                  error: (error, stackTrace) {
                    log("connecting call error $error");
                    return const SizedBox();
                  },
                  loading: () => const SizedBox(),
                );
              }),
            ],
          ),
          Column(
            children: [
              const Text("Missed"),
              Consumer(builder: (context, ref, child) {
                DateTime toDate = DateTime(
                  now.year,
                  now.month,
                  now.day,
                  23,
                  59,
                  59,
                );
                DateTime fromDate = DateTime(
                  now.year,
                  now.month,
                  now.day,
                  0,
                  0,
                  0,
                );
                Map<String, dynamic> mapData = {
                  'search': '',
                  "endDate": toDate.toIso8601String(),
                  "startDat": fromDate.toIso8601String(),
                  "status": 'Missed',
                };
                var data =
                    ref.watch(getCallHistoryProvider(jsonEncode(mapData)));
                return data.when(
                  data: (data) {
                    return SizedBox(
                      width: width < 1200 ? width * 0.95 : width * 0.3,
                      child: Column(
                        children: [
                          PaginatedDataTable(
                              showEmptyRows: false,
                              rowsPerPage: data.docs.length <= 10
                                  ? data.docs.length
                                  : 10,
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
                                    "Available Coin",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Call Start Time",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "User",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Host ",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Host Id",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Palette.white),
                                  ),
                                ),
                                DataColumn(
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
                              )),
                        ],
                      ),
                    );
                  },
                  error: (error, stackTrace) {
                    log("connecting call error $error");
                    return const SizedBox();
                  },
                  loading: () => const SizedBox(),
                );
              }),
            ],
          ),
        ]));
  }
}
