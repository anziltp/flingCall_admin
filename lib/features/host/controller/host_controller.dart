import 'dart:convert';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/models/host_model.dart';

import '../repository/host_repository.dart';

final hostControllerProvider =
    StateNotifierProvider<HostController, bool>((ref) {
  final hostRepostory = ref.watch(hostRepositoryProvider);
  return HostController(hostRepository: hostRepostory);
});
final getApprovedHostProvider = StreamProvider.family.autoDispose(
  (ref, String data) {
    return ref
        .watch(hostControllerProvider.notifier)
        .getApprovedHost(data: data);
  },
);
final getAllAgentsProvider = StreamProvider.family.autoDispose(
  (ref, String data) {
    return ref.watch(hostControllerProvider.notifier).getAllAgents(data: data);
  },
);
final getHostCountProvider = FutureProvider(
  (ref) {
    return ref.watch(hostControllerProvider.notifier).getHostCount();
  },
);
final getHostByIdProvider = StreamProvider.family<HostModel, String>(
  (ref, data) {
    return ref.watch(hostControllerProvider.notifier).getHostById(data);
  },
);

class HostController extends StateNotifier<bool> {
  final HostRepository _hostRepository;

  HostController({required HostRepository hostRepository})
      : _hostRepository = hostRepository,
        super(false);

  createHost(
      {required BuildContext context, required HostModel hostData}) async {
    var data = await _hostRepository.addHost(host: hostData);
    data.fold((l) {
      showSnackBarOfFailure(context, l.message);
    }, (host) {
      showSnackBarOfSuccess(context, 'Host added Successfully');
    });
  }

  getHostEarnings({
    required BuildContext context,
  }) async {
    var data = await _hostRepository.getHostEarnings();
    data.fold((l) {
      log('error in fold ${l.message}');
      showSnackBarOfFailure(context, l.message);
    }, (host) {
      createSingleExcelFile(host, context);
      Navigator.pop(context);
      showSnackBarOfSuccess(context, 'Host added Successfully');
    });
  }

  Stream<QuerySnapshot<Object?>> getApprovedHost({required String data}) {
    Map<String, dynamic> mapData = jsonDecode(data);
    return _hostRepository.getApprovedHost(
        active: mapData["active"],
        status: mapData["status"],
        search: mapData["search"]);
  }

  Stream<QuerySnapshot<Object?>> getAllAgents({required String data}) {
    Map<String, dynamic> mapData = jsonDecode(data);
    return _hostRepository.getAllAgents(
        status: mapData["status"], search: mapData["search"]);
  }

  Future<int> getHostCount() {
    return _hostRepository.getHostCount();
  }

  Stream<HostModel> getHostById(String id) {
    return _hostRepository.getHostById(id);
  }
}
