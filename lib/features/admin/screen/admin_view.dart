import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_talk_admin/core/commens/palette.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/features/admin/controller/admin_controller.dart';
import 'package:hello_talk_admin/features/auth/controller/auth_controller.dart';
import 'package:hello_talk_admin/main.dart';
import 'package:hello_talk_admin/models/admin_model.dart';

class AdminView extends ConsumerStatefulWidget {
  final AdminModel adminModel;
  const AdminView({super.key, required this.adminModel});

  @override
  ConsumerState<AdminView> createState() => _WareHouseManagerViewState();
}

class _WareHouseManagerViewState extends ConsumerState<AdminView> {
  final dropDownProvider = StateProvider<String?>((ref) {
    return null;
  });
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController roleController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
  FocusNode f3 = FocusNode();
  FocusNode f4 = FocusNode();
  final readProvider = StateProvider<bool>((ref) {
    return true;
  });

  update() {
    Future.delayed(const Duration(milliseconds: 5), () {
      ref
          .watch(dropDownProvider.notifier)
          .update((state) => widget.adminModel.role);
    });
  }

  void editConfirmAlertBox({required WidgetRef ref}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context1) => AlertDialog(
        contentTextStyle: TextStyle(
            fontWeight: FontWeight.w500,
            color: Palette.white,
            fontSize: width * 0.015),
        actionsAlignment: MainAxisAlignment.center,
        backgroundColor: Palette.primaryColor,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width * 0.01)),
        actionsPadding: EdgeInsets.only(bottom: height * 0.05),
        content: SizedBox(
          height: height * 0.15,
          width: width * 0.25,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Are you sure Edit this ?'),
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
              editAdmin(context: context, ref: ref);
            },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(width * 0.11, height * 0.06),
              backgroundColor: Palette.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(height * 0.02),
                  side: const BorderSide(color: Palette.primaryColor)),
            ),
            child: Text(
              'Edit',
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

  void editAlert({required WidgetRef ref}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context1) => AlertDialog(
        contentTextStyle: TextStyle(
            fontWeight: FontWeight.w500,
            color: Palette.white,
            fontSize: width * 0.015),
        actionsAlignment: MainAxisAlignment.center,
        backgroundColor: Palette.primaryColor,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width * 0.01)),
        actionsPadding: EdgeInsets.only(bottom: height * 0.05),
        content: SizedBox(
          height: height * 0.15,
          width: width * 0.25,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Are you sure Edit this ?'),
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
              ref.watch(readProvider.notifier).update((state) => false);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(width * 0.11, height * 0.06),
              backgroundColor: Palette.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(height * 0.02),
                  side: const BorderSide(color: Palette.primaryColor)),
            ),
            child: Text(
              'Edit',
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

  editAdmin({required BuildContext context, required WidgetRef ref}) {
    if (_formKey.currentState!.validate()) {
      final role = ref.read(dropDownProvider);
      ref.read(adminControllerProvider.notifier).editAdmin(
          existName: widget.adminModel.name,
          password: passwordController.text.trim(),
          email: emailController.text.trim(),
          name: nameController.text.trim(),
          context: context,
          adminId: widget.adminModel.id,
          role: role!);
    }
  }

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.adminModel.name);
    emailController = TextEditingController(text: widget.adminModel.email);
    roleController = TextEditingController(text: widget.adminModel.role);

    passwordController =
        TextEditingController(text: widget.adminModel.password);
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    update();
  }

  @override
  Widget build(BuildContext context) {
    final delete = widget.adminModel.delete;
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Palette.white,
      body: (height < 500 || width < 1060)
          ? Container(
              height: double.maxFinite,
              width: double.maxFinite,
              color: Palette.primaryColor,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: height * 0.6,
                      width: width * 0.6,
                      // child: Lottie.asset(AssetConstants.errorLottie),
                    ),
                    Text(
                      "Sorry..!! Works better on Full-Screen",
                      style: GoogleFonts.shadowsIntoLight(
                        color: Palette.white,
                        decoration: TextDecoration.none,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.025,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : SingleChildScrollView(
              child: Consumer(builder: (context, ref, child) {
                final read = ref.watch(readProvider);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: height * (0.03),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(width: width * (0.005)),
                        IconButton(
                            hoverColor: Palette.backGroundColor,
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: Icon(
                              CupertinoIcons.arrow_left_circle,
                              color: Palette.primaryColor,
                              size: width * (0.02),
                            )),
                        SizedBox(
                          width: width * (0.35),
                        ),
                        SizedBox(
                            height: height * (0.06),
                            child: Center(
                                child: Text(
                              'Admin View',
                              style: GoogleFonts.philosopher(
                                  color: Palette.primaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: width * 0.02),
                            ))),
                        SizedBox(
                          width: width * (0.35),
                        ),
                        read == true && delete == false
                            ? ElevatedButton(
                                onPressed: () {
                                  ref.watch(adminProvider)!.role ==
                                          'Super Admin'
                                      ? editAlert(ref: ref)
                                      : showSnackBarOfFailure(context,
                                          'You Have No Editing Permission');
                                },
                                style: ElevatedButton.styleFrom(
                                  minimumSize:
                                      Size(width * 0.13, height * 0.08),
                                  backgroundColor: Palette.backGroundColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(height * 0.02),
                                      side: const BorderSide(
                                          color: Palette.white)),
                                ),
                                child: Text(
                                  'Edit',
                                  style: TextStyle(
                                      fontSize: width * 0.011,
                                      fontWeight: FontWeight.bold,
                                      color: Palette.primaryColor),
                                ),
                              )
                            : const SizedBox(),
                      ],
                    ),
                    SizedBox(
                      height: height * 0.04,
                    ),
                    Consumer(
                      builder: (context, ref, child) {
                        return Container(
                          height: height * 0.4,
                          color: Palette.white,
                          child: Form(
                            key: _formKey,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    SizedBox(
                                      width: width * 0.26,
                                      child: TextFormField(
                                        readOnly: read,
                                        style: const TextStyle(
                                            color: Palette.primaryColor),
                                        controller: nameController,
                                        focusNode: f1,
                                        autofocus: true,
                                        cursorColor: Palette.primaryColor,
                                        onFieldSubmitted: (value) {
                                          FocusScope.of(context)
                                              .requestFocus(f2);
                                        },
                                        validator: (value) {
                                          var val = value ?? '';
                                          if (val.trim().isEmpty) {
                                            return 'Please enter Name';
                                          }
                                          if (val.trim().length < 3) {
                                            return 'At least 3 Characters';
                                          }
                                          return null;
                                        },
                                        autovalidateMode:
                                            AutovalidateMode.onUserInteraction,
                                        decoration: InputDecoration(
                                          labelText: ' Name',
                                          labelStyle: const TextStyle(
                                              color: Palette.primaryColor),
                                          focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.primaryColor)),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.primaryColor)),
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.primaryColor)),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width * 0.26,
                                      child: TextFormField(
                                        readOnly: read,
                                        style: const TextStyle(
                                            color: Palette.primaryColor),
                                        keyboardType:
                                            TextInputType.emailAddress,
                                        controller: emailController,
                                        focusNode: f2,
                                        cursorColor: Palette.primaryColor,
                                        onFieldSubmitted: (value) {
                                          FocusScope.of(context)
                                              .requestFocus(f3);
                                        },
                                        validator: (value1) {
                                          var val1 = value1 ?? '';
                                          if (val1.isEmpty) {
                                            return 'Please enter Email';
                                          } else if (!RegExp(
                                                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                              .hasMatch(val1)) {
                                            return 'Required a Valid Email';
                                          } else {
                                            return null;
                                          }
                                        },
                                        autovalidateMode:
                                            AutovalidateMode.onUserInteraction,
                                        decoration: InputDecoration(
                                          labelText: 'Email',
                                          labelStyle: const TextStyle(
                                              color: Palette.primaryColor),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                width * 0.01),
                                            borderSide: const BorderSide(
                                                color: Palette.primaryColor),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                width * 0.01),
                                            borderSide: const BorderSide(
                                                color: Palette.primaryColor),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.primaryColor)),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    SizedBox(
                                      width: width * 0.26,
                                      child: TextFormField(
                                        obscureText:
                                            ref.watch(adminProvider)!.role ==
                                                'Admin',
                                        readOnly: read,
                                        onFieldSubmitted: (value) {
                                          FocusScope.of(context)
                                              .requestFocus(f4);
                                        },
                                        keyboardType:
                                            TextInputType.visiblePassword,
                                        style: const TextStyle(
                                            color: Palette.primaryColor),
                                        controller: passwordController,
                                        focusNode: f3,
                                        cursorColor: Palette.primaryColor,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.deny(
                                              RegExp(r'\s')),
                                        ],
                                        validator: (passCurrentValue) {
                                          var passNonNullValue =
                                              passCurrentValue ?? '';
                                          if (passNonNullValue.isEmpty) {
                                            return ("Password is Required");
                                          } else if (passNonNullValue.length <
                                              6) {
                                            return ("Password must have at least 6 characters");
                                          }
                                          return null;
                                        },
                                        autovalidateMode:
                                            AutovalidateMode.onUserInteraction,
                                        decoration: InputDecoration(
                                          labelText: 'Password',
                                          labelStyle: const TextStyle(
                                              color: Palette.primaryColor),
                                          focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.primaryColor)),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.primaryColor)),
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.01),
                                              borderSide: const BorderSide(
                                                  color: Palette.primaryColor)),
                                        ),
                                      ),
                                    ),
                                    read == false
                                        ? Consumer(
                                            builder: (context3, ref3, child3) {
                                            return SizedBox(
                                              width: width * 0.26,
                                              child: Theme(
                                                data:
                                                    Theme.of(context).copyWith(
                                                  splashColor:
                                                      Colors.transparent,
                                                  highlightColor:
                                                      Colors.transparent,
                                                  hoverColor:
                                                      Colors.transparent,
                                                ),
                                                child: DropdownButtonFormField(
                                                  focusNode: f4,
                                                  validator: (value3) {
                                                    var val2 = value3 ?? '';
                                                    if (val2.isEmpty) {
                                                      return 'Please Select a Role';
                                                    }
                                                    return null;
                                                  },
                                                  decoration: InputDecoration(
                                                    hintText: 'Role',
                                                    hintStyle: const TextStyle(
                                                        color: Palette
                                                            .primaryColor),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              height * 0.015),
                                                      borderSide:
                                                          const BorderSide(
                                                              color: Palette
                                                                  .primaryColor),
                                                    ),
                                                    border: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    width *
                                                                        0.01),
                                                        borderSide:
                                                            const BorderSide(
                                                                color: Palette
                                                                    .primaryColor)),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              height * 0.015),
                                                      borderSide:
                                                          const BorderSide(
                                                        color: Palette
                                                            .primaryColor,
                                                      ),
                                                    ),
                                                  ),
                                                  dropdownColor: Palette.white,
                                                  value: ref3
                                                      .watch(dropDownProvider),
                                                  onChanged:
                                                      (String? newValue) {
                                                    ref3
                                                        .read(dropDownProvider
                                                            .notifier)
                                                        .update((state) =>
                                                            newValue);
                                                  },
                                                  items: <String>[
                                                    'Super Admin',
                                                    'Admin',
                                                    'Receptionist',
                                                  ].map<
                                                          DropdownMenuItem<
                                                              String>>(
                                                      (String value) {
                                                    return DropdownMenuItem<
                                                        String>(
                                                      value: value,
                                                      child: Text(
                                                        value,
                                                        style: TextStyle(
                                                            fontSize:
                                                                width * 0.011,
                                                            color: Palette
                                                                .primaryColor),
                                                      ),
                                                    );
                                                  }).toList(),
                                                ),
                                              ),
                                            );
                                          })
                                        : SizedBox(
                                            width: width * 0.26,
                                            child: TextFormField(
                                              readOnly: read,
                                              style: const TextStyle(
                                                  color: Palette.primaryColor),
                                              keyboardType:
                                                  TextInputType.emailAddress,
                                              controller: roleController,
                                              cursorColor: Palette.primaryColor,
                                              autovalidateMode: AutovalidateMode
                                                  .onUserInteraction,
                                              decoration: InputDecoration(
                                                labelText: 'Role',
                                                labelStyle: const TextStyle(
                                                    color:
                                                        Palette.primaryColor),
                                                focusedBorder:
                                                    OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          width * 0.01),
                                                  borderSide: const BorderSide(
                                                      color:
                                                          Palette.primaryColor),
                                                ),
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          width * 0.01),
                                                  borderSide: const BorderSide(
                                                      color:
                                                          Palette.primaryColor),
                                                ),
                                                enabledBorder: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            width * 0.01),
                                                    borderSide:
                                                        const BorderSide(
                                                            color: Palette
                                                                .primaryColor)),
                                              ),
                                            ),
                                          ),
                                  ],
                                ),
                                read == false && delete == false
                                    ? Align(
                                        alignment: Alignment.center,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              ref.watch(dropDownProvider) !=
                                                      null
                                                  ? editAdmin(
                                                      context: context,
                                                      ref: ref)
                                                  : showSnackBarOfFailure(
                                                      context,
                                                      "Please Select a DropDown Value");
                                            }
                                          },
                                          style: ElevatedButton.styleFrom(
                                            minimumSize: Size(
                                                width * 0.13, height * 0.08),
                                            backgroundColor:
                                                Palette.primaryColor,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        height * 0.02),
                                                side: const BorderSide(
                                                    color: Palette.white)),
                                          ),
                                          child: Text(
                                            'Edit Admin',
                                            style: TextStyle(
                                                fontSize: width * 0.011,
                                                fontWeight: FontWeight.bold,
                                                color: Palette.white),
                                          ),
                                        ),
                                      )
                                    : const SizedBox()
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              }),
            ),
    );
  }
}
