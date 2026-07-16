import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:hello_talk_admin/features/settings/controller/settings_controller.dart';
import 'package:hello_talk_admin/features/settings/screens/banners.dart';
import 'package:hello_talk_admin/features/settings/screens/payment.dart';
import 'package:hello_talk_admin/features/settings/screens/support.dart';
import 'package:hello_talk_admin/features/settings/screens/welcome_bonus.dart';
import 'package:hello_talk_admin/main.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController bonusController = TextEditingController();
  final dropDownProvider = StateProvider<String?>((ref) {
    return null;
  });
  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
  TextEditingController contactController = TextEditingController();
  TextEditingController hostSupportController = TextEditingController();
  FocusNode f3 = FocusNode();
  FocusNode f4 = FocusNode();
  FocusNode f5 = FocusNode();
  final selectedApp = StateProvider((ref) => "koottukaari");
  final selectedPlatform = StateProvider((ref) => "Android");
  bool _isAvailable = false;
  ValueNotifier<bool> _controller = ValueNotifier<bool>(false);
  String? singleImgProvider;
  Widget _buildSegment({
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isActive ? Colors.blue.shade600 : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isActive ? Colors.blue : Colors.grey.shade300,
              width: isActive ? 2 : 1,
            ),
          ),
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final bool isMobile = constraints.maxWidth < 800;
      final double horizontalPadding = isMobile ? 15 : 30;

      return SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(20),
            // App Selection
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              padding: const EdgeInsets.all(8),
              child: Consumer(builder: (context, ref, child) {
                return Row(
                  children: [
                    _buildSegment(
                      label: "Koottukaari",
                      isActive: ref.watch(selectedApp) == "koottukaari",
                      onTap: () {
                        ref.read(selectedApp.notifier).update(
                              (state) => "koottukaari",
                            );
                      },
                    ),
                    const SizedBox(width: 10),
                    _buildSegment(
                      label: "CoolTalk",
                      isActive: ref.watch(selectedApp) == "CoolTalk",
                      onTap: () {
                        ref
                            .read(selectedApp.notifier)
                            .update((state) => "CoolTalk");
                      },
                    ),
                    const SizedBox(width: 10),
                    _buildSegment(
                      label: "TimePass",
                      isActive: ref.watch(selectedApp) == "TimePass",
                      onTap: () {
                        ref.read(selectedApp.notifier).update(
                              (state) => "TimePass",
                            );
                      },
                    ),
                    const SizedBox(width: 10),
                    _buildSegment(
                      label: "Cutekaari",
                      isActive: ref.watch(selectedApp) == "cutekaari",
                      onTap: () {
                        ref.read(selectedApp.notifier).update(
                              (state) => "cutekaari",
                            );
                      },
                    ),
                  ],
                );
              }),
            ).animate().fadeIn(duration: 300.ms),
            const Gap(20),
            // Platform Selection
            Container(
              constraints: BoxConstraints(
                maxWidth: isMobile ? double.infinity : 400,
              ),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              padding: const EdgeInsets.all(8),
              child: Consumer(builder: (context, ref, child) {
                return Row(
                  children: [
                    _buildSegment(
                      label: "Android",
                      isActive: ref.watch(selectedPlatform) == "Android",
                      onTap: () {
                        ref
                            .read(selectedPlatform.notifier)
                            .update((state) => "Android");
                      },
                    ),
                    const SizedBox(width: 10),
                    _buildSegment(
                      label: "IOS",
                      isActive: ref.watch(selectedPlatform) == "IOS",
                      onTap: () {
                        ref.read(selectedPlatform.notifier).update(
                              (state) => "IOS",
                            );
                      },
                    ),
                  ],
                );
              }),
            ).animate().fadeIn(duration: 300.ms),

            Consumer(builder: (context, ref, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(40),
                  BannerSettingsWidget(
                    appName: ref.watch(selectedApp),
                    appPlatform: ref.watch(selectedPlatform),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Consumer(builder: (context, ref, child) {
                      Map mapData = {
                        'appName': ref.watch(selectedApp) == "koottukaari"
                            ? "settings"
                            : ref.watch(selectedApp),
                        'platform': ref.watch(selectedPlatform),
                      };
                      var data =
                          ref.watch(getAgoraProvider(jsonEncode(mapData)));
                      return data.when(
                        data: (data) {
                          _isAvailable = data;
                          _controller = ValueNotifier<bool>(data);
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Agora",
                                style: TextStyle(
                                    fontSize: 25, fontWeight: FontWeight.w700),
                              ),
                              const Gap(10),
                              AdvancedSwitch(
                                initialValue: _isAvailable,
                                thumb: Icon(
                                  Icons.circle,
                                  color: _isAvailable
                                      ? const Color(0xff4A148C)
                                      : Colors.white,
                                  size: isMobile ? 20 : 30,
                                ),
                                controller: _controller,
                                activeColor:
                                    const Color.fromARGB(255, 33, 227, 68),
                                inactiveColor: Colors.grey.shade400,
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(50)),
                                width: isMobile ? 70 : 100,
                                height: isMobile ? 35 : 45,
                                enabled: true,
                                disabledOpacity: 0.5,
                                onChanged: (value) async {
                                  Map mapData = {
                                    'appName': ref.watch(selectedApp) ==
                                            "koottukaari"
                                        ? "settings"
                                        : ref.watch(selectedApp),
                                    'platform': ref.watch(selectedPlatform),
                                    "agora": value
                                  };

                                  ref
                                      .watch(
                                          settingsControllerProvider.notifier)
                                      .updateAgora(jsonEncode(mapData));
                                },
                              ),
                            ],
                          );
                        },
                        error: (error, stackTrace) {
                          log("error on get agora $error");
                          return const SizedBox();
                        },
                        loading: () => const SizedBox(),
                      );
                    }),
                  ),
                  const Gap(40),
                  PaymentGatewayUI(
                    selectedPlatform: ref.watch(selectedPlatform),
                    selectedApp: ref.watch(selectedApp),
                  ),
                  const Gap(40),
                  // Responsive Row/Column for Welcome Bonus and Support
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: [
                      SizedBox(
                        width: isMobile ? double.infinity : constraints.maxWidth * 0.45,
                        child: WelcomeBonus(
                          selectedApp: ref.watch(selectedApp) == "koottukaari"
                              ? "settings"
                              : ref.watch(selectedApp),
                          selectedPlatform: ref.watch(selectedPlatform),
                        ),
                      ),
                      SizedBox(
                        width: isMobile ? double.infinity : constraints.maxWidth * 0.45,
                        child: SupportNumberWidget(
                          selectedApp: ref.watch(selectedApp) == "koottukaari"
                              ? "settings"
                              : ref.watch(selectedApp),
                          selectedPlatform: ref.watch(selectedPlatform),
                        ),
                      ),
                    ],
                  ),
                  const Gap(40),
                ],
              );
            }),
          ],
        ),
      );
    });
  }
}
