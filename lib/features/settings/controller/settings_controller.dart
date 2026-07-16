import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/features/settings/repository/settings_repository.dart';
import 'package:hello_talk_admin/models/setting_model.dart';

final settingsControllerProvider =
    StateNotifierProvider<SettingsController, bool>((ref) {
  final hostRepository = ref.watch(settingsRepositoryProvider);
  return SettingsController(settingsRepository: hostRepository);
});
final getSettingsProvider = StreamProvider.autoDispose(
  (ref) {
    return ref.watch(settingsControllerProvider.notifier).getSettings();
  },
);
final selectedPaymentGatewayProvider =
    FutureProvider.family.autoDispose<String, String>(
  (ref, data) {
    return ref
        .watch(settingsControllerProvider.notifier)
        .selectedPaymentGateway(data);
  },
);
final getBannersProvider =
    StreamProvider.family.autoDispose<List<Map<String, dynamic>>, String>(
  (ref, data) {
    return ref.watch(settingsControllerProvider.notifier).getBanners(data);
  },
);

final getAgoraProvider = FutureProvider.family.autoDispose<bool, String>(
  (ref, data) {
    return ref.watch(settingsControllerProvider.notifier).getAgora(data);
  },
);

class SettingsController extends StateNotifier<bool> {
  final SettingsRepository _settingsRepository;

  SettingsController({required SettingsRepository settingsRepository})
      : _settingsRepository = settingsRepository,
        super(false);

  Stream<SettingsModel> getSettings() {
    return _settingsRepository.getSettings();
  }

  Future<void> updateBanner({
    required List<PickedImageResult> images,
    required BuildContext context,
    required String storeFolder,
    required String appName,
    required List<String> platform,
  }) async {
    final url = await _settingsRepository.uploadPickedImageToFirebase(
        images: images, storeFolder: storeFolder, appName: appName);
    url.fold(
      (l) => showSnackBarOfFailure(context, l),
      (r) async {
        await _settingsRepository.updateBanner(
            appName: appName, banners: r, platform: platform);
      },
    );
  }

  Future<String> selectedPaymentGateway(String data) async {
    Map appData = jsonDecode(data);
    final appName = appData["appName"];
    // final pgIndex = appData["pgIndex"];
    final isAndroid = appData["platform"] == 'Android';
    return await _settingsRepository.selectedPaymentGateway(appName, isAndroid);
  }

  Stream<List<Map<String, dynamic>>> getBanners(String data) {
    Map appData = jsonDecode(data);
    final appName = appData["appName"];
    String platform = appData["platform"];
    return _settingsRepository.getBanners(
        appName: appName, platforms: platform);
  }

  Future<void> updatePGIndex(String data) async {
    Map appData = jsonDecode(data);
    final appName = appData["appName"];
    final pgIndex = appData["pgIndex"];
    final pgId = appData["pgId"];
    final platform = appData["platform"];
    return await _settingsRepository.updatePGIndex(
        appName: appName, pgIndex: pgIndex, pgId: pgId, platform: platform);
  }

  Future<void> updateWelcomeBonus(String data) async {
    Map appData = jsonDecode(data);
    final appName = appData["appName"];
    final bonus = appData["bonus"];
    final platform = appData["platform"];
    return await _settingsRepository.updateWelcomeBonus(
        appName: appName, bonus: bonus, platform: platform);
  }

  Future<void> updateAgora(String data) async {
    Map appData = jsonDecode(data);
    final appName = appData["appName"];
    final platform = appData["platform"];
    final agora = appData["agora"];
    return await _settingsRepository.updateAgora(
        appName: appName, platform: platform, agora: agora);
  }

  Future<bool> getAgora(String data) async {
    Map appData = jsonDecode(data);
    final appName = appData["appName"];
    final platform = appData["platform"];
    return await _settingsRepository.getAgora(
      appName: appName,
      platform: platform,
    );
  }

  Future<void> updateSupportNumber(String data) async {
    Map appData = jsonDecode(data);
    final appName = appData["appName"];
    final number = appData["number"];
    final platform = appData["platform"];
    return await _settingsRepository.updateSupportNumber(
        appName: appName, number: number, platform: platform);
  }
}
