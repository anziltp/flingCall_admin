import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/globals.dart';

import '../../../core/commens/palette.dart';
import '../../../main.dart';
import '../controller/auth_controller.dart';
import 'colapseItem.dart';

final selectedIndexProvider = StateProvider<int>((ref) => 0);
final subTabIndexProvider = StateProvider<int>((ref) => 0);
final searchUserProvider = StateProvider<String>((ref) => '');

class SideMenu extends StatefulWidget {
  final TabController tabController;
  final bool drawer;
  const SideMenu({super.key, required this.tabController, this.drawer = false});

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  void logOut({required WidgetRef ref, required BuildContext context}) {
    ref.read(authControllerProvider.notifier).logOut(context, ref);
  }

  void logOutConfirmBox(
      {required BuildContext context, required WidgetRef ref}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        contentTextStyle: TextStyle(
            fontWeight: FontWeight.w500,
            color: Palette.white,
            fontSize: width * 0.015),
        actionsAlignment: MainAxisAlignment.center,
        backgroundColor: Palette.primaryColor,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width * 0.02)),
        actionsPadding: EdgeInsets.only(bottom: height * 0.05),
        content: SizedBox(
          height: height * 0.15,
          width: width * 0.25,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Are you sure you want to logout?'),
            ],
          ),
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
          ElevatedButton(
            onPressed: () {
              logOut(ref: ref, context: context);
            },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(width * 0.11, height * 0.06),
              backgroundColor: Palette.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(height * 0.02),
                  side: const BorderSide(color: Palette.primaryColor)),
            ),
            child: Text(
              'Logout',
              style: TextStyle(
                  fontSize: width * 0.0125,
                  fontWeight: FontWeight.bold,
                  color: Palette.primaryColor),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    double textSize = width < 900 ? 14 : width * 0.01;
    return SingleChildScrollView(
      child: Container(
        height: height,
        width: width < 900 ? width * 0.75 : width * 0.18,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(height * 0.02),
              bottomRight: Radius.circular(height * 0.02)),
        ),
        child: Consumer(builder: (context1, ref1, child1) {
          String adminRole = ref1.watch(adminProvider)?.role ?? "";
          String adminName = ref1.watch(adminProvider)?.name ?? "";
          int selectedIndex = ref1.watch(selectedIndexProvider);
          int subTab = ref1.watch(subTabIndexProvider);
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: height * 0.20,
                  width: width < 900 ? width * 0.75 : width * 0.18,
                  // decoration: BoxDecoration(
                  //     color: Colors.transparent,
                  //     borderRadius: BorderRadius.only(
                  //         topRight: Radius.circular(height * 0.02))),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "KOOTTUKKARI",
                          style: GoogleFonts.montserrat(
                            color: Palette.white,
                            fontSize: width < 900 ? 20 : width * 0.015,
                          ),
                        ),
                        Consumer(
                          builder: (context0, ref0, child0) {
                            return Text(
                              adminRole == 'Super Admin'
                                  ? 'SUPER ADMIN'
                                  : 'ADMIN',
                              style: GoogleFonts.ebGaramond(
                                  color: Palette.white,
                                  fontSize: width < 900 ? 12 : width * 0.01,
                                  fontWeight: FontWeight.bold),
                            );
                          },
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Text(
                          adminName,
                          style: GoogleFonts.ebGaramond(
                              color: Palette.white,
                              fontSize: width < 900 ? 12 : width * 0.01,
                              fontWeight: FontWeight.bold),
                        ),
                        if (dataBase == false)
                          Text(
                            "Only For Testing",
                            style: GoogleFonts.ebGaramond(
                                color: Palette.white,
                                fontSize: width < 900 ? 12 : width * 0.01,
                                fontWeight: FontWeight.bold),
                          ),
                      ],
                    ),
                  ),
                ),
                Divider(
                  color: Palette.white,
                  height: height * (0.0003),
                ),
                const SizedBox(height: 8),
                // if (roleData[adminRole]?.contains('Dashboard') ?? false)
                ListTile(
                  onTap: () {
                    widget.tabController.animateTo(0);
                    ref1
                        .read(selectedIndexProvider.notifier)
                        .update((state) => 0);
                    ref1
                        .read(searchUserProvider.notifier)
                        .update((state) => '');
                  },
                  title: Text("Dashboard",
                      style: TextStyle(
                          color: selectedIndex == 0
                              ? Palette.white
                              : Palette.secondaryColor,
                          fontSize: textSize)),
                  leading: Icon(
                    Icons.dashboard,
                    color: selectedIndex == 0
                        ? Palette.white
                        : Palette.secondaryColor,
                  ),
                ),
                const SizedBox(height: 8),
                ExpandablePanel(
                  theme: const ExpandableThemeData(iconColor: Palette.white),
                  header: Container(
                    // height: height * (0.06),
                    width: width,
                    color: Colors.transparent,
                    child: ListTile(
                      title: Text('Admin',
                          style: TextStyle(
                              color: selectedIndex == 1
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize)),
                      leading: Icon(
                        Icons.person_sharp,
                        color: selectedIndex == 1
                            ? Palette.white
                            : Palette.secondaryColor,
                      ),
                    ),
                  ),
                  collapsed: Container(),
                  expanded: Column(
                    children: [
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(1);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 1);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 1);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.add_task_sharp,
                          selectedIndex: selectedIndex == 1 && subTab == 1,
                          label: "Add Admin",
                          textStyle: TextStyle(
                              color: selectedIndex == 1 && subTab == 1
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading:  Icon(Icons.manage_accounts_outlined,size:  width*(0.01)),
                      ),
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(2);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 1);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 2);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.list,
                          selectedIndex: selectedIndex == 1 && subTab == 2,
                          label: "Admins List",
                          textStyle: TextStyle(
                              color: selectedIndex == 1 && subTab == 2
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading: Icon(Icons.manage_accounts_outlined)
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                ExpandablePanel(
                  theme: const ExpandableThemeData(iconColor: Palette.white),
                  header: Container(
                    // height: height * (0.06),
                    width: width,
                    color: Colors.transparent,
                    child: ListTile(
                      title: Text('Host',
                          style: TextStyle(
                              color: selectedIndex == 2
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize)),
                      leading: Icon(
                        Icons.call,
                        color: selectedIndex == 2
                            ? Palette.white
                            : Palette.secondaryColor,
                      ),
                    ),
                  ),
                  collapsed: Container(),
                  expanded: Column(
                    children: [
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(3);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 2);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 1);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.add_task_sharp,
                          selectedIndex: selectedIndex == 2 && subTab == 1,
                          label: "Add Host",
                          textStyle: TextStyle(
                              color: selectedIndex == 2 && subTab == 1
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading:  Icon(Icons.manage_accounts_outlined,size:  width*(0.01)),
                      ),
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(4);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 2);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 2);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.list,
                          selectedIndex: selectedIndex == 2 && subTab == 2,
                          label: "Host List",
                          textStyle: TextStyle(
                              color: selectedIndex == 2 && subTab == 2
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading: Icon(Icons.manage_accounts_outlined)
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),
                Container(
                  // height: height * (0.06),
                  width: width,
                  color: Colors.transparent,
                  child: GestureDetector(
                    onTap: () {
                      widget.tabController.animateTo(14);
                      ref1
                          .read(selectedIndexProvider.notifier)
                          .update((state) => 7);
                    },
                    child: ListTile(
                      title: Text('Agents',
                          style: TextStyle(
                              color: selectedIndex == 7
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize)),
                      leading: Icon(
                        Icons.people_alt_outlined,
                        color: selectedIndex == 7
                            ? Palette.white
                            : Palette.secondaryColor,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),
                Container(
                  // height: height * (0.06),
                  width: width,
                  color: Colors.transparent,
                  child: GestureDetector(
                    onTap: () {
                      widget.tabController.animateTo(5);
                      ref1
                          .read(selectedIndexProvider.notifier)
                          .update((state) => 3);
                    },
                    child: ListTile(
                      title: Text('Users',
                          style: TextStyle(
                              color: selectedIndex == 3
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize)),
                      leading: Icon(
                        Icons.people_alt_outlined,
                        color: selectedIndex == 3
                            ? Palette.white
                            : Palette.secondaryColor,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),
                ExpandablePanel(
                  theme: const ExpandableThemeData(iconColor: Palette.white),
                  header: Container(
                    // height: height * (0.06),
                    width: width,
                    color: Colors.transparent,
                    child: ListTile(
                      title: Text('Plan',
                          style: TextStyle(
                              color: selectedIndex == 4
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize)),
                      leading: Icon(
                        Icons.corporate_fare_rounded,
                        color: selectedIndex == 4
                            ? Palette.white
                            : Palette.secondaryColor,
                      ),
                    ),
                  ),
                  collapsed: Container(),
                  expanded: Column(
                    children: [
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(6);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 4);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 1);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.control_point_duplicate_sharp,
                          label: "Add Plan",
                          selectedIndex: selectedIndex == 4 && subTab == 1,
                          textStyle: TextStyle(
                              color: selectedIndex == 4 && subTab == 1
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading:  Icon(Icons.manage_accounts_outlined,size:  width*(0.01)),
                      ),
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(7);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 4);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 2);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.list,
                          selectedIndex: selectedIndex == 4 && subTab == 2,
                          label: "Plan List",
                          textStyle: TextStyle(
                              color: selectedIndex == 4 && subTab == 2
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading: Icon(Icons.manage_accounts_outlined)
                      ),
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(16);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 4);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 3);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.list,
                          selectedIndex: selectedIndex == 4 && subTab == 3,
                          label: "Offer Plan",
                          textStyle: TextStyle(
                              color: selectedIndex == 4 && subTab == 3
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading: Icon(Icons.manage_accounts_outlined)
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                ExpandablePanel(
                  theme: const ExpandableThemeData(iconColor: Palette.white),
                  header: Container(
                    // height: height * (0.06),
                    width: width,
                    color: Colors.transparent,
                    child: ListTile(
                      title: Text('History',
                          style: TextStyle(
                              color: selectedIndex == 5
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize)),
                      leading: Icon(
                        Icons.history,
                        color: selectedIndex == 5
                            ? Palette.white
                            : Palette.secondaryColor,
                      ),
                    ),
                  ),
                  collapsed: Container(),
                  expanded: Column(
                    children: [
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(8);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 5);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 1);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.call_outlined,
                          label: "Call History",
                          selectedIndex: selectedIndex == 5 && subTab == 1,
                          textStyle: TextStyle(
                              color: selectedIndex == 5 && subTab == 1
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading:  Icon(Icons.manage_accounts_outlined,size:  width*(0.01)),
                      ),
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(15);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 5);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 4);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.call_outlined,
                          label: "Active Calls",
                          selectedIndex: selectedIndex == 5 && subTab == 4,
                          textStyle: TextStyle(
                              color: selectedIndex == 5 && subTab == 4
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading:  Icon(Icons.manage_accounts_outlined,size:  width*(0.01)),
                      ),
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(9);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 5);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 2);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.wallet,
                          label: "Wallet History",
                          selectedIndex: selectedIndex == 5 && subTab == 2,
                          textStyle: TextStyle(
                              color: selectedIndex == 5 && subTab == 2
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading:  Icon(Icons.manage_accounts_outlined,size:  width*(0.01)),
                      ),
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(13);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 5);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 3);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.wallet,
                          label: "Pay Out History",
                          selectedIndex: selectedIndex == 5 && subTab == 3,
                          textStyle: TextStyle(
                              color: selectedIndex == 5 && subTab == 3
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading:  Icon(Icons.manage_accounts_outlined,size:  width*(0.01)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                ExpandablePanel(
                  theme: const ExpandableThemeData(iconColor: Palette.white),
                  header: Container(
                    // height: height * (0.06),
                    width: width,
                    color: Colors.transparent,
                    child: ListTile(
                      title: Text('Settings',
                          style: TextStyle(
                              color: selectedIndex == 6
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize)),
                      leading: Icon(
                        Icons.settings,
                        color: selectedIndex == 6
                            ? Palette.white
                            : Palette.secondaryColor,
                      ),
                    ),
                  ),
                  collapsed: Container(),
                  expanded: Column(
                    children: [
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(10);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 6);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 1);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.language_outlined,
                          label: "Language",
                          selectedIndex: selectedIndex == 6 && subTab == 1,
                          textStyle: TextStyle(
                              color: selectedIndex == 6 && subTab == 1
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading:  Icon(Icons.manage_accounts_outlined,size:  width*(0.01)),
                      ),
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(11);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 6);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 2);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.notification_add,
                          label: "Notification",
                          selectedIndex: selectedIndex == 6 && subTab == 2,
                          textStyle: TextStyle(
                              color: selectedIndex == 6 && subTab == 2
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading:  Icon(Icons.manage_accounts_outlined,size:  width*(0.01)),
                      ),
                      ListTile(
                        onTap: () {
                          widget.tabController.animateTo(12);
                          ref1
                              .read(selectedIndexProvider.notifier)
                              .update((state) => 6);
                          ref1
                              .read(subTabIndexProvider.notifier)
                              .update((state) => 3);
                          ref1
                              .read(searchUserProvider.notifier)
                              .update((state) => '');
                        },
                        title: ColaspeItem(
                          icon: Icons.settings,
                          label: "Settings",
                          selectedIndex: selectedIndex == 6 && subTab == 3,
                          textStyle: TextStyle(
                              color: selectedIndex == 6 && subTab == 3
                                  ? Palette.white
                                  : Palette.secondaryColor,
                              fontSize: textSize),
                        ),
                        // leading:  Icon(Icons.manage_accounts_outlined,size:  width*(0.01)),
                      ),
                    ],
                  ),
                ),

                Container(
                  height: height * 0.01,
                  decoration: BoxDecoration(
                      color: Palette.white,
                      border:
                          Border.all(color: Colors.transparent, width: 0.0)),
                ),
                Consumer(
                  builder: (context2, ref2, child2) {
                    return ListTile(
                      onTap: () {
                        logOutConfirmBox(context: context, ref: ref2);
                      },
                      title: Text("Logout",
                          style: TextStyle(
                              color: Palette.white, fontSize: textSize)),
                      tileColor: Palette.primaryColor,
                      leading: const Icon(Icons.logout_sharp),
                    );
                  },
                ),
                SizedBox(
                  // color: Palette.black,
                  height: height * 0.15,
                  width: widget.drawer ? width * 0.4 : width * 0.15,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "From",
                          style: GoogleFonts.pacifico(
                              color: Palette.white,
                              fontSize:
                                  widget.drawer ? width * 0.017 : width * 0.006,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "First Logic Meta Lab Pvt Ltd",
                          style: GoogleFonts.crimsonText(
                              color: Palette.white,
                              fontSize:
                                  widget.drawer ? width * 0.019 : width * 0.008,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          version,
                          style: GoogleFonts.caveat(
                              color: Palette.white,
                              fontWeight: FontWeight.bold,
                              fontSize:
                                  widget.drawer ? width * 0.02 : width * 0.009),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
