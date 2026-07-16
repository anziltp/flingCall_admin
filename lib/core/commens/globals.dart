import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

String version = 'V 0.5.9';
final createAdminPasswordVisible2Provider = StateProvider<bool>((ref) => false);
final createAdminPasswordVisible1Provider = StateProvider<bool>((ref) => false);
final autoValidateProvider =
    StateProvider((ref) => AutovalidateMode.onUserInteraction);
// final extensionProvider = StateProvider<String>((ref) => '');
