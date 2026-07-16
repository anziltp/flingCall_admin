import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hello_talk_admin/core/commens/fialure.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';
import 'package:hello_talk_admin/models/plan_model.dart';
import 'package:hello_talk_admin/models/setting_model.dart';

final planRepositoryProvider = Provider((ref) {
  return PlanRepository(firestore: ref.watch(fireStoreProvider), ref: ref);
});

class PlanRepository {
  final FirebaseFirestore _firestore;
  PlanRepository(
      {required FirebaseFirestore firestore, required ProviderRef ref})
      : _firestore = firestore;

  addPlan({
    required PlanModel plan,
    required BuildContext context,
  }) async {
    try {
      print("hhhhhhhhhhhhh");
      int count = 0;
      DocumentSnapshot settings = await _settings.get();
      SettingsModel settingsModel =
          SettingsModel.fromJson(settings.data() as Map<String, dynamic>);
      SettingsModel set =
          settingsModel.copyWith(planId: settingsModel.planId + 1);
      await _settings.update(set.toJson());
      count = int.tryParse(settingsModel.planId.toString()) ?? 0;
      DocumentReference newref = _firestore
          .collection(FirebaseConstants.planCollections)
          .doc('PL$count');
      PlanModel planModel = plan.copyWith(reference: newref, id: newref.id);
      await newref.set(planModel.toJson());
      return right(planModel);
    } catch (e) {
      print("cccccccccccc888888");
      print(e.toString());
      return left(Failure(e.toString()));
    }
  }

  Stream<QuerySnapshot<Object?>> getActivePlan({required String search}) {
    return _plan
        .where('delete', isEqualTo: false)
        .where("search",
            arrayContains: search.isEmpty ? null : search.toUpperCase().trim())
        .orderBy("slNumber", descending: false)
        // .orderBy('createdDate', descending: true)
        .snapshots();
  }

  Future<int> getActivePlansCount() async {
    var data = _plan.where('delete', isEqualTo: false);
    AggregateQuerySnapshot query = await data.count().get();
    return query.count ?? 0;
  }

  Stream<QuerySnapshot<Object?>> getInactivePlan({required String search}) {
    return _plan
        .where('delete', isEqualTo: true)
        .where("search",
            arrayContains: search.isEmpty ? null : search.toUpperCase().trim())
        .snapshots();
  }

  CollectionReference get _plan =>
      _firestore.collection(FirebaseConstants.planCollections);
  DocumentReference get _settings => _firestore
      .collection(FirebaseConstants.settingsCollections)
      .doc(FirebaseConstants.settingsCollections);
}
