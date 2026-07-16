import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/commens/palette.dart';
import '../../../main.dart';
import '../../../models/admin_model.dart';
import '../controller/auth_controller.dart';
import 'homepage.dart';
import 'login.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState createState() => _SplashscreenState();
}

class _SplashscreenState extends ConsumerState<SplashScreen> {
  getLocalStatus() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    // pref.clear();
    String? aid = pref.getString('uid');
    print(aid);
    if (aid != null) {
      log("a id $aid");
      AdminModel adminModel =
          await ref.watch(authControllerProvider.notifier).getLoggedAdmin(aid);
      log("adminModel ${adminModel.toJson()}");
      ref.read(adminProvider.notifier).update(adminModel);
      Future.delayed(
        const Duration(seconds: 2),
        () {
          if (mounted) {
            if (adminModel.toJson().isEmpty) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
                (route) => false,
              );
            } else {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const Homepage(),
                ),
                (route) => false,
              );
            }
          }
        },
      );
    } else {
      print("lllllllllllllllllllllll");
      if (mounted) {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const LoginScreen(),
            ),
            (route) => false);
      }
    }
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getLocalStatus();
    });
    super.initState();
  }

  hostData() async {
    DateTime now = DateTime.now();
    AggregateQuerySnapshot query = await FirebaseFirestore.instance
        .collection("users")
        .where('createDate',
            isGreaterThanOrEqualTo:
                DateTime(now.year, now.month, now.day - 1, 0, 0, 0))
        .count()
        .get();

    log("count ${query.count}");
  }

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      body:
          //  (height < 500 || width < 1060)
          //     ? Container(
          //         height: double.maxFinite,
          //         width: double.maxFinite,
          //         color: Palette.primaryColor,
          //         child: Center(
          //           child: Column(
          //             mainAxisAlignment: MainAxisAlignment.center,
          //             children: [
          //               // SizedBox(
          //               //   height: height*0.6,
          //               //   width: width*0.6,
          //               //   child: Lottie.asset(AssetConstants.errorLottie),
          //               // ),
          //               Text(
          //                 "Sorry..!! Works better on Full-Screen",
          //                 style: GoogleFonts.shadowsIntoLight(
          //                   fontWeight: FontWeight.bold,
          //                   decoration: TextDecoration.none,
          //                   color: Palette.white,
          //                   fontSize: width * 0.025,
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ),
          //       )
          //     :
          Container(
        height: double.maxFinite,
        width: double.maxFinite,
        decoration: const BoxDecoration(
            gradient: LinearGradient(
          colors: [
            Palette.primaryColor,
            Palette.primaryColor,
          ],
          // stops: [100,50],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        )),
        child: Center(
          child: SizedBox(
            height: height * (0.5),
            width: width * (0.45),
            child: Column(
              children: [
                Text('KOOTTUKAARI',
                    style: GoogleFonts.philosopher(
                        color: Palette.white,
                        fontSize: width * 0.06,
                        fontWeight: FontWeight.w300)
                    // TextStyle(
                    //   color: Palette.whiteColor,
                    //   // fontFamily: 'Rage',
                    //   fontSize: width*0.06,
                    // ),
                    )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
