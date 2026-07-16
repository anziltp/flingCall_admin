// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../core/commens/globals.dart';
// import '../../../core/commens/palette.dart';
// import '../../../main.dart';
//
// class AdminScreen extends StatefulWidget {
//   const AdminScreen({super.key});
//
//   @override
//   State<AdminScreen> createState() => _AdminScreenState();
// }
//
// class _AdminScreenState extends State<AdminScreen> {
//   final dropDownProvider = StateProvider<String?>((ref) {
//     return null;
//   });
//   final pageDropValueProvider = StateProvider((ref) {
//     return "Admin";
//   });
//   TextEditingController searchController = TextEditingController();
//   TextEditingController userNameController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   TextEditingController confirmPasswordController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   final _formKey1 = GlobalKey<FormState>();
//   FocusNode f1 = FocusNode();
//   FocusNode f2 = FocusNode();
//   FocusNode f3 = FocusNode();
//   FocusNode f4 = FocusNode();
//   FocusNode f5 = FocusNode();
//   FocusNode f6 = FocusNode();
//
//   void createAdmin({required BuildContext context, required WidgetRef ref}) {
//     final role = ref.watch(dropDownProvider);
//     if (_formKey1.currentState!.validate()) {
//       ref.watch(adminControllerProvider.notifier).createAdmin(
//         context: context,
//         userName: userNameController.text.trim(),
//         password: passwordController.text.trim(),
//         role: role ?? '',
//         email: emailController.text.trim(),
//       );
//       userNameController.clear();
//       passwordController.clear();
//       emailController.clear();
//       confirmPasswordController.clear();
//       ref.read(dropDownProvider.notifier).update((state) => null);
//       ref
//           .watch(createAdminPasswordVisible2Provider.notifier)
//           .update((state) => false);
//       ref
//           .watch(createAdminPasswordVisible1Provider.notifier)
//           .update((state) => false);
//     }
//   }
//
//   controllerClear(WidgetRef ref) {
//     userNameController.clear();
//     passwordController.clear();
//     emailController.clear();
//     confirmPasswordController.clear();
//     ref.read(dropDownProvider.notifier).update((state) => null);
//     ref
//         .watch(createAdminPasswordVisible2Provider.notifier)
//         .update((state) => false);
//     ref
//         .watch(createAdminPasswordVisible1Provider.notifier)
//         .update((state) => false);
//     if (mounted) {
//       setState(() {});
//     }
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//     userNameController.dispose();
//     passwordController.dispose();
//     emailController.dispose();
//     confirmPasswordController.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: height,
//       width: width * 0.85,
//       child: Consumer(builder: (context, ref, child) {
//         final autoValidate = ref.watch(autoValidateProvider);
//         return SingleChildScrollView(
//           child: Column(
//             children: [
//               SizedBox(
//                 height: height * 0.1,
//                 width: width * 0.8,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Admins',
//                       style: GoogleFonts.philosopher(
//                           fontWeight: FontWeight.bold, fontSize: width * 0.015),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: height * 0.03,
//               ),
//               Consumer(
//                 builder: (context, ref, child) {
//                   return SizedBox(
//                     height: height * 0.33,
//                     child: Form(
//                       key: _formKey1,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               SizedBox(
//                                 width: width * (0.26),
//                                 child: TextFormField(
//                                   controller: userNameController,
//                                   focusNode: f1,
//                                   autofocus: true,
//                                   cursorColor: Palette.primaryColor,
//                                   onFieldSubmitted: (value) {
//                                     FocusScope.of(context).requestFocus(f2);
//                                   },
//                                   onChanged: (value) {
//                                     ref
//                                         .read(autoValidateProvider.notifier)
//                                         .update((state) =>
//                                     AutovalidateMode.onUserInteraction);
//                                   },
//                                   autovalidateMode: autoValidate,
//                                   style: const TextStyle(
//                                       color: Palette.primaryColor),
//                                   decoration: InputDecoration(
//                                     labelText: 'User Name',
//                                     labelStyle: const TextStyle(
//                                         color: Palette.primaryColor),
//                                     focusedBorder: OutlineInputBorder(
//                                         borderRadius:
//                                         BorderRadius.circular(width * 0.01),
//                                         borderSide: const BorderSide(
//                                             color: Palette.primaryColor)),
//                                     enabledBorder: OutlineInputBorder(
//                                         borderRadius:
//                                         BorderRadius.circular(width * 0.01),
//                                         borderSide: const BorderSide(
//                                             color: Palette.primaryColor)),
//                                     border: OutlineInputBorder(
//                                         borderRadius:
//                                         BorderRadius.circular(width * 0.01),
//                                         borderSide: const BorderSide(
//                                             color: Palette.primaryColor)),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: width * (0.26),
//                                 child: TextFormField(
//                                   controller: emailController,
//                                   keyboardType: TextInputType.emailAddress,
//                                   focusNode: f2,
//                                   cursorColor: Palette.primaryColor,
//                                   onFieldSubmitted: (value) {
//                                     FocusScope.of(context).requestFocus(f3);
//                                   },
//                                   onChanged: (value) {
//                                     ref
//                                         .read(autoValidateProvider.notifier)
//                                         .update((state) =>
//                                     AutovalidateMode.onUserInteraction);
//                                   },
//                                   autovalidateMode: autoValidate,
//                                   style: const TextStyle(
//                                       color: Palette.primaryColor),
//                                   decoration: InputDecoration(
//                                     labelText: 'Email',
//                                     labelStyle: const TextStyle(
//                                         color: Palette.primaryColor),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderRadius:
//                                       BorderRadius.circular(width * 0.01),
//                                       borderSide: const BorderSide(
//                                           color: Palette.primaryColor),
//                                     ),
//                                     border: OutlineInputBorder(
//                                       borderRadius:
//                                       BorderRadius.circular(width * 0.01),
//                                       borderSide: const BorderSide(
//                                           color: Palette.primaryColor),
//                                     ),
//                                     enabledBorder: OutlineInputBorder(
//                                         borderRadius:
//                                         BorderRadius.circular(width * 0.01),
//                                         borderSide: const BorderSide(
//                                             color: Palette.primaryColor)),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               Consumer(builder: (context1, ref1, child1) {
//                                 bool passwordVisible1 = ref1
//                                     .watch(createAdminPasswordVisible1Provider);
//                                 return SizedBox(
//                                   width: width * (0.26),
//                                   child: TextFormField(
//                                     controller: passwordController,
//                                     keyboardType: TextInputType.visiblePassword,
//                                     focusNode: f3,
//                                     cursorColor: Palette.primaryColor,
//                                     onFieldSubmitted: (value) {
//                                       FocusScope.of(context).requestFocus(f4);
//                                     },
//                                     obscureText: !passwordVisible1,
//                                     inputFormatters: [
//                                       FilteringTextInputFormatter.deny(
//                                           RegExp(r'\s')),
//                                     ],
//                                     onChanged: (value) {
//                                       ref
//                                           .read(autoValidateProvider.notifier)
//                                           .update((state) => AutovalidateMode
//                                           .onUserInteraction);
//                                     },
//                                     autovalidateMode: autoValidate,
//                                     style: const TextStyle(
//                                         color: Palette.primaryColor),
//                                     decoration: InputDecoration(
//                                       labelText: 'Password',
//                                       suffixIcon: IconButton(
//                                         onPressed: () {
//                                           ref1
//                                               .watch(
//                                               createAdminPasswordVisible1Provider
//                                                   .notifier)
//                                               .update(
//                                                   (state) => !passwordVisible1);
//                                         },
//                                         icon: Icon(passwordVisible1
//                                             ? Icons.visibility
//                                             : Icons.visibility_off),
//                                       ),
//                                       suffixIconColor: Palette.black,
//                                       labelStyle: const TextStyle(
//                                           color: Palette.primaryColor),
//                                       focusedBorder: OutlineInputBorder(
//                                           borderRadius: BorderRadius.circular(
//                                               width * 0.01),
//                                           borderSide: const BorderSide(
//                                               color: Palette.primaryColor)),
//                                       enabledBorder: OutlineInputBorder(
//                                           borderRadius: BorderRadius.circular(
//                                               width * 0.01),
//                                           borderSide: const BorderSide(
//                                               color: Palette.primaryColor)),
//                                       border: OutlineInputBorder(
//                                           borderRadius: BorderRadius.circular(
//                                               width * 0.01),
//                                           borderSide: const BorderSide(
//                                               color: Palette.primaryColor)),
//                                     ),
//                                   ),
//                                 );
//                               }),
//                               Consumer(
//                                 builder: (context2, ref2, child2) {
//                                   bool passwordVisible2 = ref2.watch(
//                                       createAdminPasswordVisible2Provider);
//                                   return SizedBox(
//                                     width: width * (0.26),
//                                     child: TextFormField(
//                                       controller: confirmPasswordController,
//                                       focusNode: f4,
//                                       cursorColor: Palette.secondaryColor,
//                                       onFieldSubmitted: (value) {
//                                         FocusScope.of(context).requestFocus(f5);
//                                       },
//                                       inputFormatters: [
//                                         FilteringTextInputFormatter.deny(
//                                             RegExp(r'\s')),
//                                       ],
//                                       onChanged: (value) {
//                                         ref
//                                             .read(autoValidateProvider.notifier)
//                                             .update((state) => AutovalidateMode
//                                             .onUserInteraction);
//                                       },
//                                       autovalidateMode: autoValidate,
//                                       style: const TextStyle(
//                                           color: Palette.primaryColor),
//                                       obscureText: !passwordVisible2,
//                                       decoration: InputDecoration(
//                                         labelText: 'Confirm Password',
//                                         suffixIcon: IconButton(
//                                           onPressed: () {
//                                             ref2
//                                                 .watch(
//                                                 createAdminPasswordVisible2Provider
//                                                     .notifier)
//                                                 .update((state) =>
//                                             !passwordVisible2);
//                                           },
//                                           icon: Icon(passwordVisible2
//                                               ? Icons.visibility
//                                               : Icons.visibility_off),
//                                         ),
//                                         suffixIconColor: Palette.black,
//                                         labelStyle: const TextStyle(
//                                             color: Palette.primaryColor),
//                                         focusedBorder: OutlineInputBorder(
//                                             borderRadius: BorderRadius.circular(
//                                                 width * 0.01),
//                                             borderSide: const BorderSide(
//                                                 color: Palette.primaryColor)),
//                                         enabledBorder: OutlineInputBorder(
//                                             borderRadius: BorderRadius.circular(
//                                                 width * 0.01),
//                                             borderSide: const BorderSide(
//                                                 color: Palette.primaryColor)),
//                                         border: OutlineInputBorder(
//                                             borderRadius: BorderRadius.circular(
//                                                 width * 0.01),
//                                             borderSide: const BorderSide(
//                                                 color: Palette.primaryColor)),
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ],
//                           ),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               Consumer(builder: (context3, ref3, child3) {
//                                 return SizedBox(
//                                   width: width * (0.26),
//                                   child: Theme(
//                                     data: Theme.of(context).copyWith(
//                                       splashColor: Colors.transparent,
//                                       highlightColor: Colors.transparent,
//                                       hoverColor: Colors.transparent,
//                                     ),
//                                     child: DropdownButtonFormField(
//                                       focusNode: f5,
//                                       decoration: InputDecoration(
//                                         hintText: 'Role',
//                                         hintStyle: const TextStyle(
//                                             color: Palette.primaryColor),
//                                         enabledBorder: OutlineInputBorder(
//                                           borderRadius: BorderRadius.circular(
//                                               height * 0.015),
//                                           borderSide: const BorderSide(
//                                               color: Palette.primaryColor),
//                                         ),
//                                         border: OutlineInputBorder(
//                                             borderRadius: BorderRadius.circular(
//                                                 width * 0.01),
//                                             borderSide: const BorderSide(
//                                                 color: Palette.primaryColor)),
//                                         focusedBorder: OutlineInputBorder(
//                                           borderRadius: BorderRadius.circular(
//                                               height * 0.015),
//                                           borderSide: const BorderSide(
//                                             color: Palette.primaryColor,
//                                           ),
//                                         ),
//                                       ),
//                                       dropdownColor: Palette.white,
//                                       value: ref3.watch(dropDownProvider),
//                                       onChanged: (String? newValue) {
//                                         ref3
//                                             .read(dropDownProvider.notifier)
//                                             .update((state) => newValue);
//                                         FocusScope.of(context).requestFocus(f6);
//                                       },
//                                       items: <String>[
//                                         'Super Admin',
//                                         'Admin',
//                                         'Receptionist',
//                                       ].map<DropdownMenuItem<String>>(
//                                               (String value) {
//                                             return DropdownMenuItem<String>(
//                                               value: value,
//                                               child: Text(
//                                                 value,
//                                                 style: TextStyle(
//                                                     fontSize: width * 0.011,
//                                                     color: Palette.primaryColor),
//                                               ),
//                                             );
//                                           }).toList(),
//                                     ),
//                                   ),
//                                 );
//                               }),
//                               SizedBox(
//                                 width: width * (0.26),
//                                 child: Row(
//                                   mainAxisAlignment:
//                                   MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     ElevatedButton(
//                                       onPressed: () {
//                                         controllerClear(ref);
//                                       },
//                                       style: ElevatedButton.styleFrom(
//                                         minimumSize:
//                                         Size(width * 0.13, height * 0.08),
//                                         backgroundColor: Palette.white,
//                                         shape: RoundedRectangleBorder(
//                                             borderRadius: BorderRadius.circular(
//                                                 height * 0.02),
//                                             side: const BorderSide(
//                                                 color: Colors.red)),
//                                       ),
//                                       child: Text(
//                                         'Clear',
//                                         style: TextStyle(
//                                             fontSize: width * 0.011,
//                                             fontWeight: FontWeight.bold,
//                                             color:Colors.red),
//                                       ),
//                                     ),
//                                     ElevatedButton(
//                                       focusNode: f6,
//                                       onPressed: () async {
//                                         if (userNameController.text
//                                             .trim()
//                                             .isEmpty) {
//                                           return showSnackBarOfFailure(
//                                               context, 'Please enter Username');
//                                         } else if (userNameController.text
//                                             .trim()
//                                             .length <
//                                             3) {
//                                           return showSnackBarOfFailure(
//                                               context, 'At least 3 Characters');
//                                         } else if (emailController.text
//                                             .trim()
//                                             .isEmpty) {
//                                           return showSnackBarOfFailure(
//                                               context, 'Please enter Email');
//                                         } else if (!RegExp(
//                                             r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
//                                             .hasMatch(
//                                             emailController.text.trim())) {
//                                           return showSnackBarOfFailure(context,
//                                               'Required a Valid Email');
//                                         } else if (passwordController.text
//                                             .trim()
//                                             .isEmpty) {
//                                           return showSnackBarOfFailure(
//                                               context, "Password is Required");
//                                         } else if (passwordController.text
//                                             .trim()
//                                             .length <
//                                             6) {
//                                           return showSnackBarOfFailure(context,
//                                               "Password must have\nat least 6 characters");
//                                         } else if (confirmPasswordController
//                                             .text
//                                             .trim()
//                                             .isEmpty) {
//                                           return showSnackBarOfFailure(context,
//                                               'Please Re-enter Password');
//                                         }
//                                         if (passwordController.text.trim() !=
//                                             confirmPasswordController.text
//                                                 .trim()) {
//                                           return showSnackBarOfFailure(
//                                               context, 'Password Mismatch');
//                                         } else if (ref.read(dropDownProvider) ==
//                                             null ||
//                                             ref
//                                                 .read(dropDownProvider)!
//                                                 .isEmpty) {
//                                           return showSnackBarOfFailure(
//                                               context, 'Please Select a Role');
//                                         } else {
//                                           bool proceed = await alert(context,
//                                               'Do you want to Create New Admin ?');
//
//                                           if (proceed) {
//                                             ref
//                                                 .read(autoValidateProvider
//                                                 .notifier)
//                                                 .update((state) =>
//                                             AutovalidateMode.disabled);
//                                             createAdmin(
//                                                 context: context, ref: ref);
//                                           }
//                                         }
//                                       },
//                                       style: ElevatedButton.styleFrom(
//                                         minimumSize:
//                                         Size(width * 0.13, height * 0.08),
//                                         backgroundColor: Palette.primaryColor,
//                                         shape: RoundedRectangleBorder(
//                                             borderRadius: BorderRadius.circular(
//                                                 height * 0.02),
//                                             side: const BorderSide(
//                                                 color: Palette.white)),
//                                       ),
//                                       child: Text(
//                                         'Create',
//                                         style: TextStyle(
//                                             fontSize: width * 0.011,
//                                             fontWeight: FontWeight.bold,
//                                             color: Palette.white),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           )
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//               SizedBox(
//                 height: height * 0.03,
//               )
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }
//
// class AdminRow extends DataTableSource {
//   QuerySnapshot adminSnap;
//   final BuildContext context;
//   final String dropValue;
//   final WidgetRef ref;
//
//   // Function set;
//
//   AdminRow(
//       {required this.adminSnap,
//         required this.dropValue,
//         required this.context,
//         required this.ref});
//   blockAdmin(
//       {required AdminModel adminModel,
//         required WidgetRef ref,
//         required BuildContext context}) {
//     ref
//         .read(adminControllerProvider.notifier)
//         .blockAdmin(adminModel: adminModel, context: context);
//     Navigator.pop(context);
//   }
//
//   unBlockedAdmin(
//       {required AdminModel adminModel,
//         required WidgetRef ref,
//         required BuildContext context}) {
//     ref
//         .read(adminControllerProvider.notifier)
//         .unBlockAdmin(adminModel: adminModel, context: context);
//     Navigator.pop(context);
//   }
//
//   void blockConfirmAlertBox(
//       {required WidgetRef ref, required AdminModel adminModel}) {
//     showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (context1) => AlertDialog(
//         contentTextStyle: TextStyle(
//             fontWeight: FontWeight.w500,
//             color: Palette.whiteColor,
//             fontSize: width * 0.015),
//         actionsAlignment: MainAxisAlignment.center,
//         backgroundColor: Palette.primaryColor,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(width * 0.01)),
//         actionsPadding: EdgeInsets.only(bottom: height * 0.05),
//         content: SizedBox(
//           height: height * 0.15,
//           width: width * 0.25,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text('Are you sure Block this \n ${adminModel.role}?'),
//             ],
//           ),
//         ),
//         actions: [
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             style: ElevatedButton.styleFrom(
//               minimumSize: Size(width * 0.11, height * 0.06),
//               backgroundColor: Palette.primaryColor,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(height * 0.02),
//                   side: const BorderSide(color: Palette.whiteColor)),
//             ),
//             child: Text(
//               'Cancel',
//               style: TextStyle(
//                   fontSize: width * 0.0125,
//                   fontWeight: FontWeight.bold,
//                   color: Palette.whiteColor),
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               blockAdmin(context: context, ref: ref, adminModel: adminModel);
//             },
//             style: ElevatedButton.styleFrom(
//               minimumSize: Size(width * 0.11, height * 0.06),
//               backgroundColor: Palette.whiteColor,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(height * 0.02),
//                   side: const BorderSide(color: Palette.primaryColor)),
//             ),
//             child: Text(
//               'Block',
//               style: TextStyle(
//                   fontSize: width * 0.0125,
//                   fontWeight: FontWeight.bold,
//                   color: Palette.primaryColor),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void unBlockConfirmAlertBox(
//       {required WidgetRef ref, required AdminModel adminModel}) {
//     showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (context1) => AlertDialog(
//         contentTextStyle: TextStyle(
//             fontWeight: FontWeight.w500,
//             color: Palette.whiteColor,
//             fontSize: width * 0.015),
//         actionsAlignment: MainAxisAlignment.center,
//         backgroundColor: Palette.primaryColor,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(width * 0.01)),
//         actionsPadding: EdgeInsets.only(bottom: height * 0.05),
//         content: SizedBox(
//           height: height * 0.15,
//           width: width * 0.25,
//           child: const Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text('Are you sure Unblock this \n Admin?'),
//             ],
//           ),
//         ),
//         actions: [
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             style: ElevatedButton.styleFrom(
//               minimumSize: Size(width * 0.11, height * 0.06),
//               backgroundColor: Palette.primaryColor,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(height * 0.02),
//                   side: const BorderSide(color: Palette.whiteColor)),
//             ),
//             child: Text(
//               'Cancel',
//               style: TextStyle(
//                   fontSize: width * 0.0125,
//                   fontWeight: FontWeight.bold,
//                   color: Palette.whiteColor),
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               unBlockedAdmin(
//                 context: context,
//                 ref: ref,
//                 adminModel: adminModel,
//               );
//             },
//             style: ElevatedButton.styleFrom(
//               minimumSize: Size(width * 0.11, height * 0.06),
//               backgroundColor: Palette.whiteColor,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(height * 0.02),
//                   side: const BorderSide(color: Palette.whiteColor)),
//             ),
//             child: Text(
//               'Unblock',
//               style: TextStyle(
//                   fontSize: width * 0.0125,
//                   fontWeight: FontWeight.bold,
//                   color: Palette.primaryColor),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   bool get isRowCountApproximate => false;
//
//   @override
//   int get rowCount => adminSnap.docs.length;
//
//   @override
//   int get selectedRowCount => 0;
//
//   @override
//   DataRow getRow(int index) {
//     AdminModel adminModel = AdminModel.fromMap(
//         adminSnap.docs[index].data() as Map<String, dynamic>);
//     return DataRow(
//         color: index.isOdd
//             ? WidgetStateProperty.all(Colors.grey[50]!.withOpacity(0.9))
//             : WidgetStateProperty.all(
//             Colors.blueGrey.shade100.withOpacity(0.5)),
//         cells: [
//           DataCell(Text(
//             '${index + 1}',
//             style: const TextStyle(color: Palette.blackColor),
//           )),
//           DataCell(Text(
//             adminModel.name,
//             style: const TextStyle(color: Palette.blackColor),
//           )),
//           DataCell(
//             Text(
//               adminModel.role,
//               style: const TextStyle(color: Palette.blackColor),
//             ),
//           ),
//           DataCell(
//             Text(
//               adminModel.email,
//               style: const TextStyle(color: Palette.blackColor),
//             ),
//           ),
//           DataCell(
//             Text(
//               DateFormat('dd/MM/yyyy  hh:mm:ss a')
//                   .format(adminModel.createdTime),
//               style: const TextStyle(color: Palette.blackColor),
//             ),
//           ),
//           ref.watch(adminProvider)!.id == adminModel.id ||
//               ref.watch(adminProvider)!.role == 'Admin'
//               ? const DataCell(SizedBox())
//               : DataCell(
//             dropValue == "Admins"
//                 ? ElevatedButton(
//                 onPressed: () {
//                   blockConfirmAlertBox(
//                       ref: ref, adminModel: adminModel);
//                 },
//                 child: const Text('Block'))
//                 : ElevatedButton(
//                 onPressed: () {
//                   unBlockConfirmAlertBox(
//                       ref: ref, adminModel: adminModel);
//                 },
//                 child: const Text("Unblock")),
//           ),
//           DataCell(ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => AdminView(adminModel: adminModel),
//                     ));
//               },
//               child: const Text("View"))),
//         ]);
//   }
// }
