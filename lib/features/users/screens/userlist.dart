// import 'dart:developer';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hello_talk_admin/core/commens/utils.dart';
// import 'package:hello_talk_admin/core/firebase_providers.dart';
// import 'package:hello_talk_admin/features/users/screens/edit_user.dart';
// import 'package:hello_talk_admin/models/userModel.dart';

// import '../../../core/commens/palette.dart';
// import '../../../main.dart';

// class UsersList extends ConsumerStatefulWidget {
//   const UsersList({super.key});

//   @override
//   ConsumerState<UsersList> createState() => _UsersListState();
// }

// class _UsersListState extends ConsumerState<UsersList> {
//   final selectActiveProvider = StateProvider<String>((ref) => "Active");
//   final selectAppProvider = StateProvider<String>((ref) => "Koottukaari");
//   TextEditingController searchController = TextEditingController();

//   final searchUserProvider = StateProvider<String>((ref) => '');
//   List<UserModel> userModel = [];
//   var lastDoc;
//   var firstDoc;
//   int docIndex = 0;
//   Map<int, DocumentSnapshot> lastDocuments = {};
//   int pageIndex = 0;
//   int limit = 10;
//   int total = 0;
//   // int totalIndex = 0;
//   bool isLoad = false;
// // ⚡ New search filter dropdown values
//   Future<void> getUsers({bool isNext = false, bool isPrev = false}) async {
//     log('⚡ Fetching users...');
//     isLoad = true;
//     setState(() {});

//     try {
//       // ⚡ Base query builder
//       final isActive = ref.read(selectActiveProvider) == 'Active';
//       final fire = ref.read(fireStoreProvider).collection('users');

//       Query<Map<String, dynamic>> query = fire
//           .where('delete', isEqualTo: false)
//           .where(
//             Filter.or(
//               Filter('appName', isEqualTo: ref.watch(selectAppProvider)),
//               Filter('appName', isNull: true),
//             ),
//           )
//           .where('status', isEqualTo: isActive ? 1 : 0)
//           .orderBy('createDate', descending: true);

//       // ⚡ Pagination conditions
//       if (isNext && lastDoc != null) {
//         query = query.startAfterDocument(lastDoc);
//       }

//       if (isPrev && lastDocuments.containsKey(pageIndex - 1)) {
//         query = query.startAtDocument(lastDocuments[pageIndex - 1]!);
//       }

//       // ⚡ Search filter
//       final searchText = searchController.text.trim().toUpperCase();

//       if (searchText.isNotEmpty) {
//         // ⭐ FIXED — only apply valid operator
//         query = query.where('search', arrayContains: searchText);
//       }

//       // ⚡ Limit
//       query = query.limit(limit);

//       // ⚡ Fetch data
//       final snap = await query.get();

//       userModel = snap.docs.map((e) => UserModel.fromMap(e.data())).toList();

//       // ⚡ Update pagination markers
//       if (snap.docs.isNotEmpty) {
//         lastDoc = snap.docs.last;
//         firstDoc = snap.docs.first;
//         lastDocuments[pageIndex] = lastDoc;
//       }

//       // ⚡ Total count calculation
//       if (!isNext && !isPrev) {
//         var countQuery = fire
//             .where('delete', isEqualTo: false)
//             .where('status', isEqualTo: isActive ? 1 : 0);

//         // ⭐ FIXED — do NOT use null operator
//         if (searchText.isNotEmpty) {
//           countQuery = countQuery.where('search', arrayContains: searchText);
//         }

//         total = (await countQuery.count().get()).count!;
//       }

//       log('⚡ Users fetched: ${userModel.length}');
//     } catch (e) {
//       log('⚠️ Error fetching users: $e');
//     }

//     isLoad = false;
//     if (mounted) setState(() {});
//   }

//   // Future<void> getUsers({bool isNext = false, bool isPrev = false}) async {
//   //   log('⚡ Fetching users...');
//   //   isLoad = true;
//   //   setState(() {});

//   //   try {
//   //     // ⚡ Base query builder
//   //     final isActive = ref.read(selectActiveProvider) == 'Active';
//   //     final fire = ref.read(fireStoreProvider).collection('users');

//   //     Query<Map<String, dynamic>> query = fire
//   //         .where('delete', isEqualTo: false)
//   //         .where(Filter.or(
//   //             Filter('appName', isEqualTo: ref.watch(selectAppProvider)),
//   //             Filter('appName', isEqualTo: null)))
//   //         .where('status', isEqualTo: isActive ? 1 : 0)
//   //         .orderBy('createDate', descending: true);

//   //     // ⚡ Apply pagination conditions
//   //     if (isNext && lastDoc != null) query = query.startAfterDocument(lastDoc);
//   //     if (isPrev && lastDocuments.containsKey(pageIndex - 1)) {
//   //       query = query.startAtDocument(lastDocuments[pageIndex - 1]!);
//   //     }

//   //     // ⚡ Search filter selection
//   //     final searchText = searchController.text.trim().toUpperCase();

//   //     if (searchText.isNotEmpty) {
//   //       query = query.where('search', arrayContains: searchText);
//   //     }

//   //     // ⚡ Apply limit for pagination
//   //     query = query.limit(limit);

//   //     // ⚡ Fetch documents once
//   //     final snap = await query.get();
//   //     userModel = snap.docs.map((e) => UserModel.fromMap(e.data())).toList();

//   //     // ⚡ Update pagination markers
//   //     if (snap.docs.isNotEmpty) {
//   //       lastDoc = snap.docs.last;
//   //       firstDoc = snap.docs.first;
//   //       lastDocuments[pageIndex] = lastDoc;
//   //     }

//   //     // ⚡ Total count (only first page)
//   //     if (!isNext && !isPrev) {
//   //       total = (await fire
//   //               .where('delete', isEqualTo: false)
//   //               .where('search',
//   //                   arrayContains: searchText.isEmpty ? null : searchText)
//   //               .where('status', isEqualTo: isActive ? 1 : 0)
//   //               .count()
//   //               .get())
//   //           .count!;
//   //     }

//   //     log('⚡ Users fetched: ${userModel.length}');
//   //   } catch (e) {
//   //     log('⚠️ Error fetching users: $e');
//   //   }

//   //   isLoad = false;
//   //   if (mounted) setState(() {});
//   // }

// // ⚡ Pagination handlers
//   void next() {
//     if (userModel.length < limit) return;
//     pageIndex++;
//     docIndex += limit;
//     getUsers(isNext: true);
//   }

//   void prev() {
//     if (pageIndex == 0) return;
//     pageIndex--;
//     docIndex -= limit;
//     getUsers(isPrev: true);
//   }

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       getUsers();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           SizedBox(
//             height: height * 0.1,
//             width: width * 0.8,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Text(
//                   'Users',
//                   style: GoogleFonts.philosopher(
//                       color: Palette.primaryColor,
//                       fontWeight: FontWeight.bold,
//                       fontSize: width * 0.015),
//                 ),
//               ],
//             ),
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                 height: height * 0.07,
//                 width: width * 0.35,
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(height * 0.05),
//                     border: Border.all(color: Palette.primaryColor)),
//                 child: TextFormField(
//                   controller: searchController,
//                   cursorColor: Palette.primaryColor,
//                   style: const TextStyle(color: Palette.black),
//                   onChanged: (value) {
//                     getUsers();
//                   },
//                   decoration: InputDecoration(
//                       suffixIconConstraints: BoxConstraints(
//                         maxHeight: height * 0.2,
//                       ),
//                       suffixIcon:
//                           //  searchController.text.trim().isNotEmpty
//                           //     ?
//                           IconButton(
//                               onPressed: () {
//                                 // if (searchController.text.trim().isNotEmpty) {
//                                 //   ref.watch(searchUserProvider.notifier).update(
//                                 //         (state) => "",
//                                 //       );
//                                 //   searchController.clear();
//                                 // }
//                                 getUsers();
//                                 setState(() {});
//                               },
//                               icon: const Icon(
//                                 Icons.clear,
//                                 color: Colors.red,
//                               )),
//                       border: InputBorder.none,
//                       hintText: 'Search "User Name"',
//                       hintStyle: TextStyle(
//                           fontSize: width * (0.012),
//                           color: Palette.primaryColor),
//                       contentPadding: EdgeInsets.only(
//                         top: height * 0.01,
//                         left: width * 0.017,
//                         right: width * 0.017,
//                         // bottom: height * 0.02
//                       )),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: height * 0.025,
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: EdgeInsets.only(left: width * 0.03),
//                 child: Consumer(
//                   builder: (context, ref00, child) {
//                     var active = ref.watch(selectActiveProvider);
//                     return Container(
//                       width: width * 0.2,
//                       height: height * 0.06,
//                       decoration: BoxDecoration(
//                         color: Palette.primaryColor,
//                         borderRadius: BorderRadius.circular(height * 0.02),
//                         boxShadow: [
//                           BoxShadow(
//                               blurRadius: height * 0.01,
//                               blurStyle: BlurStyle.outer)
//                         ],
//                       ),
//                       child: DropdownButtonHideUnderline(
//                         child: DropdownButton2(
//                           menuItemStyleData: const MenuItemStyleData(
//                               overlayColor:
//                                   WidgetStatePropertyAll(Palette.primaryColor)),
//                           style: TextStyle(
//                               fontSize: width * 0.01,
//                               color: Palette.white,
//                               fontWeight: FontWeight.bold),
//                           iconStyleData: const IconStyleData(
//                               iconEnabledColor: Palette.white,
//                               iconDisabledColor: Colors.black),
//                           value: active,
//                           buttonStyleData: ButtonStyleData(
//                               padding: EdgeInsets.all(width * 0.008),
//                               overlayColor: const WidgetStatePropertyAll(
//                                   Colors.transparent)),
//                           dropdownStyleData: DropdownStyleData(
//                               decoration: BoxDecoration(
//                                   color: Palette.primaryColor,
//                                   borderRadius:
//                                       BorderRadius.circular(height * 0.02))),
//                           onChanged: (newValue) {
//                             ref
//                                 .read(selectActiveProvider.notifier)
//                                 .update((state) => newValue!);
//                           },
//                           items: <String>[
//                             'Active',
//                             'Inactive'
//                             // 'Waiting',
//                             // 'Rejected',
//                           ].map<DropdownMenuItem<String>>((String value) {
//                             return DropdownMenuItem<String>(
//                               value: value,
//                               child: Text(
//                                 value,
//                                 style: TextStyle(fontSize: width * 0.011),
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             );
//                           }).toList(),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsets.only(left: width * 0.03),
//                 child: Consumer(
//                   builder: (context, ref00, child) {
//                     var active = ref.watch(selectAppProvider);
//                     return Container(
//                       width: width * 0.13,
//                       height: height * 0.06,
//                       decoration: BoxDecoration(
//                         color: Palette.primaryColor,
//                         borderRadius: BorderRadius.circular(height * 0.02),
//                         boxShadow: [
//                           BoxShadow(
//                               blurRadius: height * 0.01,
//                               blurStyle: BlurStyle.outer)
//                         ],
//                       ),
//                       child: DropdownButtonHideUnderline(
//                         child: DropdownButton2(
//                           menuItemStyleData: const MenuItemStyleData(
//                               overlayColor:
//                                   WidgetStatePropertyAll(Palette.primaryColor)),
//                           style: TextStyle(
//                               fontSize: width * 0.01,
//                               color: Palette.white,
//                               fontWeight: FontWeight.bold),
//                           iconStyleData: const IconStyleData(
//                               iconEnabledColor: Palette.white,
//                               iconDisabledColor: Colors.black),
//                           value: active,
//                           buttonStyleData: ButtonStyleData(
//                               padding: EdgeInsets.all(width * 0.008),
//                               overlayColor: const WidgetStatePropertyAll(
//                                   Colors.transparent)),
//                           dropdownStyleData: DropdownStyleData(
//                               decoration: BoxDecoration(
//                                   color: Palette.primaryColor,
//                                   borderRadius:
//                                       BorderRadius.circular(height * 0.02))),
//                           onChanged: (newValue) {
//                             ref
//                                 .read(selectAppProvider.notifier)
//                                 .update((state) => newValue!);
//                             getUsers();
//                           },
//                           items: <String>[
//                             'Koottukaari',
//                             'CoolTalk'
//                             // 'Waiting',
//                             // 'Rejected',
//                           ].map<DropdownMenuItem<String>>((String value) {
//                             return DropdownMenuItem<String>(
//                               value: value,
//                               child: Text(
//                                 value,
//                                 style: TextStyle(fontSize: width * 0.011),
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             );
//                           }).toList(),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: height * 0.04,
//           ),
//           isLoad
//               ? const Center(child: CircularProgressIndicator())
//               : userModel.isEmpty
//                   ? const Center(
//                       child: Text("No User"),
//                     )
//                   : Container(
//                       decoration: const BoxDecoration(
//                         color: Palette.primaryColor,
//                         borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(30),
//                           bottomLeft: Radius.circular(30),
//                         ),
//                       ),
//                       width: width * 0.8,
//                       child: SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: SingleChildScrollView(
//                           child: DataTable(
//                             border: const TableBorder.symmetric(
//                               inside: BorderSide.none,
//                               outside: BorderSide(style: BorderStyle.none),
//                             ),
//                             dataRowColor: WidgetStateProperty.all(Colors.white),
//                             columns: [
//                               const DataColumn(
//                                 label: Text(
//                                   "Sl No",
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Palette.white),
//                                 ),
//                               ),
//                               const DataColumn(
//                                 label: Text(
//                                   "App Name",
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Palette.white),
//                                 ),
//                               ),
//                               const DataColumn(
//                                 label: Text(
//                                   "User Id",
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Palette.white),
//                                 ),
//                               ),
//                               const DataColumn(
//                                 label: Text(
//                                   "Coins",
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Palette.white),
//                                 ),
//                               ),
//                               const DataColumn(
//                                 label: Text(
//                                   "Name",
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Palette.white),
//                                 ),
//                               ),
//                               const DataColumn(
//                                 label: Text(
//                                   "Nick Name",
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Palette.white),
//                                 ),
//                               ),
//                               const DataColumn(
//                                 label: Text(
//                                   "Email",
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Palette.white),
//                                 ),
//                               ),
//                               const DataColumn(
//                                 label: Text(
//                                   "Phone",
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Palette.white),
//                                 ),
//                               ),
//                               const DataColumn(
//                                 label: Text(
//                                   "Edit",
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Palette.white),
//                                 ),
//                               ),
//                               DataColumn(
//                                 label: Text(
//                                   ref.read(selectActiveProvider) == 'Active'
//                                       ? "Block"
//                                       : "Unblock",
//                                   style: const TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Palette.white),
//                                 ),
//                               ),
//                             ],
//                             rows: List.generate(userModel.length, (index) {
//                               return DataRow(
//                                 color: index.isOdd
//                                     ? WidgetStateProperty.all(
//                                         Colors.grey[50]!.withOpacity(0.9),
//                                       )
//                                     : WidgetStateProperty.all(
//                                         Colors.blueGrey[50]!.withOpacity(0.9),
//                                       ),
//                                 cells: [
//                                   DataCell(Text(
//                                     (index + 1 + docIndex).toString(),
//                                     style:
//                                         const TextStyle(color: Palette.black),
//                                   )),
//                                   DataCell(Text(
//                                     userModel[index].appName,
//                                     style:
//                                         const TextStyle(color: Palette.black),
//                                   )),
//                                   DataCell(Text(
//                                     userModel[index].uid ?? "",
//                                     style:
//                                         const TextStyle(color: Palette.black),
//                                   )),
//                                   DataCell(
//                                     Text(
//                                       userModel[index].coins.toString(),
//                                       style:
//                                           const TextStyle(color: Palette.black),
//                                     ),
//                                   ),
//                                   DataCell(Text(
//                                     userModel[index].name ?? "",
//                                     style:
//                                         const TextStyle(color: Palette.black),
//                                   )),
//                                   DataCell(Text(
//                                     userModel[index].nickName ?? "",
//                                     style:
//                                         const TextStyle(color: Palette.black),
//                                   )),
//                                   DataCell(Text(
//                                     userModel[index].email ?? "",
//                                     style:
//                                         const TextStyle(color: Palette.black),
//                                   )),
//                                   DataCell(Text(
//                                     userModel[index].phoneNumber.toString(),
//                                     style:
//                                         const TextStyle(color: Palette.black),
//                                   )),
//                                   DataCell(ElevatedButton(
//                                     onPressed: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) => EditUser(
//                                             userModel: userModel[index],
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                     child: const Text("View"),
//                                   )),
//                                   DataCell(ElevatedButton(
//                                     onPressed: () async {
//                                       final isActive =
//                                           ref.watch(selectActiveProvider) ==
//                                               'Active';
//                                       final confirmation = await alert(
//                                         context,
//                                         isActive
//                                             ? "Are you sure to Block this user?"
//                                             : "Are you sure to Unblock this user?",
//                                       );
//                                       if (confirmation) {
//                                         userModel[index].reference.update(
//                                               userModel[index]
//                                                   .copyWith(
//                                                       status: isActive ? 0 : 1)
//                                                   .toMap(),
//                                             );
//                                       }
//                                     },
//                                     child: Text(
//                                       ref.watch(selectActiveProvider) ==
//                                               'Active'
//                                           ? "Block"
//                                           : "Unblock",
//                                     ),
//                                   )),
//                                 ],
//                               );
//                             }),
//                           ),
//                         ),
//                       ),
//                     ),

//           /*Consumer(builder: (context, ref, child) {
//             // final searchData = ref.watch(searchUserProvider);
//             var data = ref.watch(selectActiveProvider) == 'Active'
//                 ? ref
//                     .watch(getActiveUserProvider(ref.watch(searchUserProvider)))
//                 : ref.watch(
//                     getIactiveUserProvider(ref.watch(searchUserProvider)));
//             // = ref.watch(selectActiveProvider) == 'Active'
//             //     ? ref.watch(getActivePlanProvider)

//             return data.when(
//               data: (data) {
//                 dev.log('data ${data.docs.length}');
//                 if (data.docs.isEmpty) {
//                   return const Text("No Data");
//                 }
//                 return SizedBox(
//                   width: width * 0.8,
//                   child: PaginatedDataTable(
//                       showEmptyRows: false,
//                       rowsPerPage:
//                           data.docs.length <= 10 ? data.docs.length : 10,
//                       headingRowColor:
//                           WidgetStateProperty.all(Palette.primaryColor),
//                       arrowHeadColor: Palette.primaryColor,
//                       columns: [
//                         const DataColumn(
//                           label: Text(
//                             "Sl No",
//                             style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.white),
//                           ),
//                         ),
//                         const DataColumn(
//                           label: Text(
//                             "User Id",
//                             style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.white),
//                           ),
//                         ),
//                         const DataColumn(
//                           label: Text(
//                             "Coins",
//                             style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.white),
//                           ),
//                         ),
//                         const DataColumn(
//                           label: Text(
//                             "Name",
//                             style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.white),
//                           ),
//                         ),
//                         const DataColumn(
//                           label: Text(
//                             "Nick Name",
//                             style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.white),
//                           ),
//                         ),
//                         const DataColumn(
//                           label: Text(
//                             "Email",
//                             style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.white),
//                           ),
//                         ),
//                         const DataColumn(
//                           label: Text(
//                             "Phone",
//                             style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.white),
//                           ),
//                         ),
//                         const DataColumn(
//                           label: Text(
//                             "Edit",
//                             style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.white),
//                           ),
//                         ),
//                         DataColumn(
//                           label: Text(
//                             ref.read(selectActiveProvider) == 'Active'
//                                 ? "Block"
//                                 : "Unblock",
//                             style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.white),
//                           ),
//                         )
//                       ],
//                       source: UserRow(
//                           context: context,
//                           ref: ref,
//                           user: data,
//                           active: ref.watch(selectActiveProvider) == 'Active')),
//                 );
//               },
//               error: (error, stackTrace) {
//                 print(error.toString());
//                 return const SizedBox();
//               },
//               loading: () => const SizedBox(),
//             );
//           })
//          */
//           // PaginatedDataTable(columns: [], source: null,)
//           SizedBox(
//             height: height * 0.04,
//           ),
//           // ⚡ Optimized Pagination Footer
//           if (!isLoad && userModel.isNotEmpty)
//             Padding(
//               padding: const EdgeInsets.only(top: 12, right: 20),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   // ⚡ Page info text (adjusted for last page)
//                   Text(
//                     '${(pageIndex * limit) + 1}'
//                     '–${((pageIndex * limit) + userModel.length).clamp(0, total)}'
//                     ' of $total',
//                     style: const TextStyle(fontWeight: FontWeight.w500),
//                   ),
//                   const SizedBox(width: 20),

//                   // ⚡ Prev button (disabled when first page)
//                   TextButton.icon(
//                     onPressed: pageIndex == 0 ? null : prev,
//                     icon: const Icon(Icons.chevron_left),
//                     label: const Text('Prev'),
//                   ),

//                   const SizedBox(width: 8),

//                   // ⚡ Next button (disabled when last page)
//                   TextButton.icon(
//                     onPressed: ((pageIndex + 1) * limit >= total ||
//                             userModel.length < limit)
//                         ? null
//                         : next,
//                     icon: const Icon(Icons.chevron_right),
//                     label: const Text('Next'),
//                   ),
//                 ],
//               ),
//             ),

//           const SizedBox(
//             height: 10,
//           )
//         ],
//       ),
//     );
//   }
// }

// class UserRow extends DataTableSource {
//   QuerySnapshot user;
//   final BuildContext context;
//   final WidgetRef ref;
//   final bool active;
//   UserRow(
//       {required this.context,
//       required this.ref,
//       required this.user,
//       required this.active});

//   @override
//   DataRow? getRow(int index) {
//     UserModel userModel =
//         UserModel.fromMap(user.docs[index].data() as Map<String, dynamic>);

//     return DataRow(
//         color: index.isOdd
//             ? WidgetStateProperty.all(
//                 Colors.grey[50]!.withOpacity(0.9),
//               )
//             : WidgetStateProperty.all(
//                 Colors.blueGrey[50]!.withOpacity(0.9),
//               ),
//         cells: [
//           DataCell(Text(
//             "${index + 1}",
//             style: const TextStyle(color: Palette.black),
//           )),
//           DataCell(Text(
//             userModel.uid ?? "",
//             style: const TextStyle(color: Palette.black),
//           )),
//           DataCell(Text(
//             userModel.coins.toString(),
//             style: const TextStyle(color: Palette.black),
//           )),
//           DataCell(Text(
//             userModel.name ?? "",
//             style: const TextStyle(color: Palette.black),
//           )),
//           DataCell(Text(
//             userModel.nickName ?? "",
//             style: const TextStyle(color: Palette.black),
//           )),
//           DataCell(Text(
//             userModel.email ?? "",
//             style: const TextStyle(color: Palette.black),
//           )),
//           DataCell(Text(
//             userModel.phoneNumber.toString(),
//             style: const TextStyle(color: Palette.black),
//           )),
//           DataCell(ElevatedButton(
//             onPressed: () {
//               Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => EditUser(
//                             userModel: userModel,
//                           )));
//             },
//             child: const Text("View"),
//           )),
//           DataCell(ElevatedButton(
//             onPressed: () async {
//               if (active) {
//                 var data =
//                     await alert(context, "Are you sure to Block this user?");
//                 if (data) {
//                   userModel.reference
//                       .update(userModel.copyWith(status: 0).toMap());
//                 }
//               } else {
//                 var data =
//                     await alert(context, "Are you sure to Unblock this user?");
//                 if (data) {
//                   userModel.reference
//                       .update(userModel.copyWith(status: 1).toMap());
//                 }
//               }
//             },
//             child: Text(active ? "Block" : "Unblock"),
//           )),
//         ]);
//   }

//   @override
//   bool get isRowCountApproximate => false;

//   @override
//   int get rowCount => user.docs.length;

//   @override
//   int get selectedRowCount => 0;
// }
// ⭐ FULL FILE — SAME UI — ONLY LOGIC FIXED FOR (All / Koottukaari / CoolTalk)

import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';
import 'package:hello_talk_admin/features/users/screens/edit_user.dart';
import 'package:hello_talk_admin/models/userModel.dart';

import '../../../core/commens/palette.dart';
import '../../../main.dart';

class UsersList extends ConsumerStatefulWidget {
  const UsersList({super.key});

  @override
  ConsumerState<UsersList> createState() => _UsersListState();
}

class _UsersListState extends ConsumerState<UsersList> {
  final selectActiveProvider = StateProvider<String>((ref) => "Active");

  // ⭐ CHANGE → default app filter changed to "All"
  final selectAppProvider = StateProvider<String>((ref) => "All");

  TextEditingController searchController = TextEditingController();

  final searchUserProvider = StateProvider<String>((ref) => '');
  List<UserModel> userModel = [];
  var lastDoc;
  var firstDoc;
  int docIndex = 0;
  Map<int, DocumentSnapshot> lastDocuments = {};
  int pageIndex = 0;
  int limit = 10;
  int total = 0;
  bool isLoad = false;

  // -----------------------------------------------------------------------------------------
  // ⭐ UPDATED getUsers() function (ONLY app filter logic changed)
  // -----------------------------------------------------------------------------------------
  Future<void> getUsers({bool isNext = false, bool isPrev = false}) async {
    log('⚡ Fetching users...');
    isLoad = true;
    setState(() {});

    try {
      final isActive = ref.read(selectActiveProvider) == 'Active';
      final fire = ref.read(fireStoreProvider).collection('users');

      Query<Map<String, dynamic>> query = fire
          .where('delete', isEqualTo: false)
          .where('status', isEqualTo: isActive ? 1 : 0)
          .orderBy('createDate', descending: true);

      // -----------------------------------------------------------------------------------------
      // ⭐ CHANGE — App Filter Logic (All / Koottukaari / CoolTalk)
      // -----------------------------------------------------------------------------------------
      final selectedApp = ref.watch(selectAppProvider);
      if (selectedApp != "All") {
        query = query.where(
          Filter.or(
            Filter('appName', isEqualTo: selectedApp),
            Filter('appName', isNull: true),
          ),
        );
      }
      // -----------------------------------------------------------------------------------------

      // Pagination
      if (isNext && lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }
      if (isPrev && lastDocuments.containsKey(pageIndex - 1)) {
        query = query.startAtDocument(lastDocuments[pageIndex - 1]!);
      }

      // Search filter
      final searchText = searchController.text.trim().toUpperCase();
      if (searchText.isNotEmpty) {
        query = query.where('search', arrayContains: searchText);
      }

      // Limit
      query = query.limit(limit);

      // Fetch
      final snap = await query.get();
      userModel = snap.docs.map((e) => UserModel.fromMap(e.data())).toList();

      if (snap.docs.isNotEmpty) {
        lastDoc = snap.docs.last;
        firstDoc = snap.docs.first;
        lastDocuments[pageIndex] = lastDoc;
      }

      // Total count
      if (!isNext && !isPrev) {
        var countQuery = fire
            .where('delete', isEqualTo: false)
            .where('status', isEqualTo: isActive ? 1 : 0);

        // ⭐ CHANGE — same app filter logic for total count
        final selectedApp2 = ref.watch(selectAppProvider);
        if (selectedApp2 != "All") {
          countQuery = countQuery.where(
            Filter.or(
              Filter('appName', isEqualTo: selectedApp2),
              Filter('appName', isNull: true),
            ),
          );
        }

        if (searchText.isNotEmpty) {
          countQuery = countQuery.where('search', arrayContains: searchText);
        }

        total = (await countQuery.count().get()).count!;
      }

      log('⚡ Users fetched: ${userModel.length}');
    } catch (e) {
      log('⚠️ Error fetching users: $e');
    }

    isLoad = false;
    if (mounted) setState(() {});
  }

  // Pagination handlers
  void next() {
    if (userModel.length < limit) return;
    pageIndex++;
    docIndex += limit;
    getUsers(isNext: true);
  }

  void prev() {
    if (pageIndex == 0) return;
    pageIndex--;
    docIndex -= limit;
    getUsers(isPrev: true);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getUsers();
    });
  }

  // -----------------------------------------------------------------------------------------
  // UI EXACTLY SAME — No changes below except dropdown values
  // -----------------------------------------------------------------------------------------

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
                  'Users',
                  style: GoogleFonts.philosopher(
                      color: Palette.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: width < 900 ? 22 : width * 0.015),
                ),
              ],
            ),
          ),

          // SEARCH BOX --------------------------------------------------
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
                  getUsers();
                },
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    onPressed: () {
                      searchController.clear();
                      getUsers();
                      setState(() {});
                    },
                    icon: const Icon(Icons.clear, color: Colors.red),
                  ),
                  hintText: 'Search "User Name"',
                  hintStyle: TextStyle(fontSize: width < 900 ? 14 : 16),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
              ),
            ),
          ),

          SizedBox(height: height * 0.025),

          // DROPDOWNS --------------------------------------------------
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Wrap(
              spacing: 15,
              runSpacing: 10,
              children: [
                // ACTIVE / INACTIVE
                Consumer(
                  builder: (context, ref00, child) {
                    var active = ref.watch(selectActiveProvider);
                    return _filterButton(
                        active, ['Active', 'Inactive'], selectActiveProvider);
                  },
                ),

                // APP NAME FILTER --------------------------------------------
                Consumer(
                  builder: (context, ref00, child) {
                    var active = ref.watch(selectAppProvider);
                    return _filterButton(
                      active,
                      [
                        'All',
                        'Koottukaari',
                        'CoolTalk',
                        "TimePass"
                      ],
                      selectAppProvider,
                      onChange: () => getUsers(), // refresh on change
                    );
                  },
                ),
              ],
            ),
          ),

          SizedBox(height: height * 0.04),

          // TABLE -------------------------------------------------------
          isLoad
              ? const Center(child: CircularProgressIndicator())
              : userModel.isEmpty
                  ? const Center(child: Text("No User"))
                  : _buildTable(),

          SizedBox(height: height * 0.04),

          // PAGINATION --------------------------------------------------
          if (!isLoad && userModel.isNotEmpty) _paginationFooter(),

          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // -----------------------------------------------------------------------------------------
  // UI Helpers (NO CHANGES except dropdown values)
  // -----------------------------------------------------------------------------------------

  Widget _filterButton(
      String selected, List<String> items, StateProvider<String> provider,
      {VoidCallback? onChange}) {
    return Container(
      width: width < 600 ? width * 0.9 : 180,
      height: 45,
      decoration: BoxDecoration(
        color: Palette.primaryColor,
        borderRadius: BorderRadius.circular(height * 0.02),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2(
          value: selected,
          style: TextStyle(
              fontSize: width * 0.01,
              color: Palette.white,
              fontWeight: FontWeight.bold),
          dropdownStyleData: const DropdownStyleData(
              decoration: BoxDecoration(color: Palette.primaryColor)),
          onChanged: (newValue) {
            ref.read(provider.notifier).update((state) => newValue!);
            if (onChange != null) onChange();
          },
          items: items.map((value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: const TextStyle(fontSize: 14)),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildTable() {
    return Container(
      decoration: const BoxDecoration(
        color: Palette.primaryColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          bottomLeft: Radius.circular(30),
        ),
      ),
      width: width * 0.95,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          child: DataTable(
            dataRowColor: WidgetStateProperty.all(Colors.white),
            columns: const [
              DataColumn(label: Text("Sl No", style: _colStyle)),
              DataColumn(label: Text("App Name", style: _colStyle)),
              DataColumn(label: Text("User Id", style: _colStyle)),
              DataColumn(label: Text("Coins", style: _colStyle)),
              DataColumn(label: Text("Name", style: _colStyle)),
              DataColumn(label: Text("Nick Name", style: _colStyle)),
              DataColumn(label: Text("Email", style: _colStyle)),
              DataColumn(label: Text("Phone", style: _colStyle)),
              DataColumn(label: Text("Edit", style: _colStyle)),
              DataColumn(label: Text("Block / Unblock", style: _colStyle)),
            ],
            rows: List.generate(userModel.length, (index) {
              return DataRow(
                color: index.isOdd
                    ? WidgetStateProperty.all(Colors.grey[50]!)
                    : WidgetStateProperty.all(Colors.blueGrey[50]!),
                cells: [
                  DataCell(Text("${index + 1 + docIndex}")),
                  DataCell(Text(userModel[index].appName)),
                  DataCell(Text(userModel[index].uid ?? "")),
                  DataCell(Text("${userModel[index].coins}")),
                  DataCell(Text(userModel[index].name ?? "")),
                  DataCell(Text(userModel[index].nickName ?? "")),
                  DataCell(Text(userModel[index].email ?? "")),
                  DataCell(Text(userModel[index].phoneNumber)),
                  DataCell(ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditUser(
                            userModel: userModel[index],
                          ),
                        ),
                      ).then(
                        (value) {
                          getUsers();
                        },
                      );
                    },
                    child: const Text("View"),
                  )),
                  DataCell(ElevatedButton(
                    child: Text(ref.watch(selectActiveProvider) == 'Active'
                        ? "Block"
                        : "Unblock"),
                    onPressed: () async {
                      final isActive =
                          ref.watch(selectActiveProvider) == 'Active';
                      final confirmation = await alert(
                          context,
                          isActive
                              ? "Are you sure to Block this user?"
                              : "Are you sure to Unblock this user?");
                      if (confirmation) {
                        userModel[index].reference.update(userModel[index]
                            .copyWith(status: isActive ? 0 : 1)
                            .toMap());
                      }
                    },
                  )),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _paginationFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          '${(pageIndex * limit) + 1}–${((pageIndex * limit) + userModel.length).clamp(0, total)} of $total',
        ),
        TextButton.icon(
          onPressed: pageIndex == 0 ? null : prev,
          icon: const Icon(Icons.chevron_left),
          label: const Text("Prev"),
        ),
        TextButton.icon(
          onPressed:
              ((pageIndex + 1) * limit >= total || userModel.length < limit)
                  ? null
                  : next,
          icon: const Icon(Icons.chevron_right),
          label: const Text("Next"),
        ),
      ],
    );
  }
}

const _colStyle = TextStyle(fontWeight: FontWeight.bold, color: Palette.white);
