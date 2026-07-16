import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/features/auth/screens/splashScreen.dart';

double height = 0.0;
double width = 0.0;
bool dataBase = true;
Future<void> main() async {
  await Firebase.initializeApp(
      options: dataBase
          ? const FirebaseOptions(
              apiKey: "AIzaSyAbVVgE2pRP726NzPViQwYshNECM6sxsbs",
              authDomain: "flingcall.firebaseapp.com",
              projectId: "flingcall",
              storageBucket: "flingcall.firebasestorage.app",
              messagingSenderId: "244155108435",
              appId: "1:244155108435:web:1d6473092a283eaac68aa6",
              measurementId: "G-FY3LB8XP0S")
          : const FirebaseOptions(
              apiKey: "AIzaSyAC8tP0f3zopw70PzcCHZsut9-HDptfSKw",
              authDomain: "hello-talk-admin.firebaseapp.com",
              projectId: "hello-talk-admin",
              storageBucket: "hello-talk-admin.appspot.com",
              messagingSenderId: "1059511927096",
              appId: "1:1059511927096:web:422056da067152c78601cd",
              measurementId: "G-EDX7HQGCXE"));
  runApp(const ProviderScope(child: MyApp()));
  setupLeaveConfirmation();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FlingCall Admin',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
