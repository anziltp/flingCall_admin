import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/features/auth/screens/sidemenu.dart';
import 'package:hello_talk_admin/main.dart';

import '../controller/admin_controller.dart';
import 'admin_screen.dart';

class AdminList extends ConsumerStatefulWidget {
  const AdminList({super.key});

  @override
  ConsumerState<AdminList> createState() => _AdminListState();
}

class _AdminListState extends ConsumerState<AdminList> {
  final addWareHousePageDropValueProvider = StateProvider((ref) {
    return "Admins";
  });

  final selectRoleProvider = StateProvider((ref) {
    return 'Super Admin';
  });
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final dropDownValue = ref.watch(addWareHousePageDropValueProvider);
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: height * (0.03),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Wrap(
              spacing: 15,
              runSpacing: 10,
              children: [
                Consumer(builder: (context0, ref0, child0) {
                  return ElevatedButton(
                      onPressed: () {
                        ref0
                            .read(addWareHousePageDropValueProvider.notifier)
                            .update((state) => 'Admins');
                        ref0
                            .read(searchUserProvider.notifier)
                            .update((state) => "");
                        searchController.clear();
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: dropDownValue == "Admins"
                              ? Palette.primaryColor
                              : Palette.backGroundColor),
                      child: Text(
                        'Admins List',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: dropDownValue == "Admins"
                                ? Palette.white
                                : Palette.primaryColor),
                      ));
                }),
                Consumer(builder: (context0, ref0, child0) {
                  return ElevatedButton(
                      onPressed: () {
                        ref0
                            .read(addWareHousePageDropValueProvider.notifier)
                            .update((state) => 'Blocked Admins');
                        ref0
                            .read(searchUserProvider.notifier)
                            .update((state) => "");
                        searchController.clear();
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: dropDownValue == "Blocked Admins"
                              ? Palette.primaryColor
                              : Palette.backGroundColor),
                      child: Text(
                        'Blocked Admins List',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: dropDownValue == "Blocked Admins"
                                ? Palette.white
                                : Palette.primaryColor),
                      ));
                }),
              ],
            ),
          ),
          SizedBox(
            height: height * 0.02,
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
                onChanged: (value) {
                  ref
                      .read(searchUserProvider.notifier)
                      .update((state) => value.trim());
                },
                style: const TextStyle(color: Palette.black),
                decoration: InputDecoration(
                    suffixIcon: IconButton(
                        onPressed: () {
                          if (searchController.text.trim().isNotEmpty) {
                            ref.watch(searchUserProvider.notifier).update(
                                  (state) => '',
                                );
                            searchController.clear();
                          }
                        },
                        icon: const Icon(
                          Icons.clear,
                          color: Colors.red,
                        )),
                    border: InputBorder.none,
                    hintText: 'Search "Name or Email"',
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
          Consumer(builder: (context2, ref2, child2) {
            final searchData = ref2.watch(searchUserProvider);
            return ref2
                .watch(dropDownValue == "Admins"
                    ? getAdminProvider(searchData)
                    : getBlockedAdminProvider(searchData))
                .when(
                  data: (adminSnap) {
                    log(adminSnap.docs.length.toString());
                    log('-============================');
                    // log(adminSnap.docs.first.data().toString());
                    if (adminSnap.docs.isEmpty) {
                      log('doc empty');
                      return SizedBox(
                        height: height * 0.4,
                        width: width * 0.6,
                        child: const Center(
                          //   child: Lottie.asset(
                          //       ImageConstants.noDataLottie),
                          child: Text('No Data'),
                        ),
                      );
                    } else {
                      return SizedBox(
                        width: width * 0.95,
                        child: Theme(
                          data: Theme.of(context).copyWith(
                            dividerColor: Colors.transparent,
                            cardColor: Palette.primaryColor,
                            textTheme: const TextTheme(
                                bodySmall: TextStyle(color: Palette.black)),
                          ),
                          child: PaginatedDataTable(
                            rowsPerPage: adminSnap.docs.length <= 10
                                ? adminSnap.docs.length
                                : 10,
                            headingRowColor:
                                WidgetStateProperty.all(Palette.primaryColor),
                            arrowHeadColor: Palette.primaryColor,
                            columns: [
                              const DataColumn(
                                  label: Text(
                                'SI.No.',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              )),
                              const DataColumn(
                                  label: Text(
                                ' Name',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              )),
                              const DataColumn(
                                  label: Text(
                                'Role',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              )),
                              const DataColumn(
                                  label: Text(
                                'Email',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              )),
                              const DataColumn(
                                  label: Text(
                                'Created Time',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              )),
                              DataColumn(
                                  label: Text(
                                dropDownValue == "Admins" ? 'Block' : "Unblock",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              )),
                              const DataColumn(
                                  label: Text(
                                'View',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Palette.white),
                              )),
                            ],
                            source: AdminRow(
                                adminSnap: adminSnap,
                                context: context,
                                dropValue: dropDownValue,
                                ref: ref2),
                          ),
                        ),
                      );
                    }
                  },
                  error: (error, stackTrace) {
                    log(error.toString());
                    return const SizedBox();
                  },
                  loading: () => const SizedBox(),
                );
          }),
          SizedBox(
            height: height * (0.05),
          )
        ],
      ),
    );
  }
}