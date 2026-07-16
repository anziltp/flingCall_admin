import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';
import 'package:hello_talk_admin/features/settings/controller/settings_controller.dart';

import '../../../core/commens/palette.dart';
import '../../../core/commens/utils.dart';
import '../../../main.dart';

class BannerSettingsWidget extends ConsumerStatefulWidget {
  final String appName;
  final String appPlatform;
  const BannerSettingsWidget(
      {super.key, required this.appName, required this.appPlatform});

  @override
  ConsumerState<BannerSettingsWidget> createState() =>
      _BannerSettingsWidgetState();
}

class _BannerSettingsWidgetState extends ConsumerState<BannerSettingsWidget> {
  List<PickedImageResult>? singleImg;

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
          child: Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10), // 10px spacing
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () async {
                    // 🔹 CHANGE: img is now PickedImageResult
                    final img = await fileFromGallery(
                      context: context,
                    );

                    if (img != null) {
                      // 🔹 CHANGE: store PickedImageResult instead of File
                      singleImg ??= [];
                      singleImg!.add(img);

                      setState(() {});
                    }
                  },
                  child: _emptyBox(),
                ),
                ...List.generate(
                  singleImg?.length ?? 0,
                  (index) => Padding(
                    padding: const EdgeInsets.only(left: 5, right: 5),
                    child: _previewBox(index),
                  ),
                ),
                Consumer(builder: (context, ref, _) {
                  Map mapData = {
                    "appName": widget.appName,
                    "platform": widget.appPlatform
                  };
                  final data =
                      ref.watch(getBannersProvider(jsonEncode(mapData)));

                  return data.when(
                    data: (settings) {
                      log("banner Data $settings");
                      return
                          // Row(
                          //   crossAxisAlignment: CrossAxisAlignment.start,
                          //   children: [
                          // ------------ Upload Area ------------
                          Row(
                        children: [
                          ...List.generate(
                            settings.length,
                            (i) {
                              final img = settings[i]['url'];
                              return Padding(
                                padding:
                                    const EdgeInsets.only(left: 5, right: 5),
                                child: Stack(
                                  children: [
                                    Container(
                                      height: height * 0.13,
                                      width: width * 0.1,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      // width: width * 0.1,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: NetworkImage(img),
                                          fit: BoxFit.cover,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: Palette.primaryColor,
                                            width: 1),
                                      ),
                                    ),
                                    Positioned(
                                      right: 0,
                                      top: 0,
                                      child: IconButton(
                                        icon: const Icon(Icons.remove_circle,
                                            color: Palette.red),
                                        onPressed: () {
                                          ref
                                              .read(fireStoreProvider)
                                              .collection(FirebaseConstants
                                                  .settingsCollections)
                                              .doc(widget.appName)
                                              .collection('banners')
                                              .doc(settings[i]['id'])
                                              .update({
                                            'selectedIos': false,
                                            'selectedAndroid': false,
                                            'deleted': true
                                          });
                                        },
                                      ),
                                    )
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      );
                    },
                    error: (_, __) {
                      log("error in banners $_");
                      return const SizedBox();
                    },
                    loading: () => const SizedBox(),
                  );
                }),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            if (singleImg != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _checkBoxItem("Android"),
                  const SizedBox(
                    width: 10,
                  ),
                  _checkBoxItem("IOS"),
                  const SizedBox(
                    width: 10,
                  ),
                  const SizedBox(width: 12),
                  _buildSegment(
                    label: "Clear",
                    isActive: false,
                    onTap: () {
                      singleImg = null;
                      setState(() {});
                    },
                  ),
                  const SizedBox(width: 12),
                  _buildSegment(
                    label: "Update",
                    isActive: true,
                    onTap: () {
                      ref
                          .watch(settingsControllerProvider.notifier)
                          .updateBanner(
                              images: singleImg!,
                              context: context,
                              storeFolder: "banners",
                              appName: widget.appName,
                              platform: platforms);
                      singleImg = null;
                      setState(() {});
                    },
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _emptyBox() => Container(
        height: height * 0.13,
        width: width * 0.1,
        decoration: BoxDecoration(
          border: Border.all(color: Palette.secondaryColor),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(child: Text("Image")),
      );

  Widget _previewBox(int index) => Container(
        height: height * 0.13,
        width: width * 0.1,
        decoration: BoxDecoration(
          border: Border.all(color: Palette.primaryColor),
          borderRadius: BorderRadius.circular(10),
          // image: DecorationImage(
          //   image:
          //   fit: BoxFit.cover,
          // ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          clipBehavior: Clip.hardEdge,
          child: Image.memory(
            singleImg![index].bytes!,
            fit: BoxFit.cover,
          ),
        ),
      ); // 🔹 CHANGE: allow multiple selections
  List<String> platforms = ["Android"]; // default selected

  Widget _checkBoxItem(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: platforms.contains(text),
          onChanged: (bool? value) {
            setState(() {
              if (value == true) {
                platforms.add(text); // add if checked
              } else {
                platforms.remove(text); // remove if unchecked
              }
            });
          },
        ),
        Text(text),
      ],
    );
  }
}
