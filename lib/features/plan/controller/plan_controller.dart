import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';

import '../../../models/plan_model.dart';
import '../repository/plan_repository.dart';

final planControllerProvider =
    StateNotifierProvider<PlanController, bool>((ref) {
  final planrepository = ref.watch(planRepositoryProvider);
  return PlanController(planRepository: planrepository);
});

final getActivePlanProvider =
    StreamProvider.family.autoDispose<QuerySnapshot<Object?>, String>(
  (ref, search) {
    return ref
        .watch(planControllerProvider.notifier)
        .getActivePlan(search: search);
  },
);
final getActivePlansCountProvider = FutureProvider<int>(
  (ref) {
    return ref.watch(planControllerProvider.notifier).getActivePlansCount();
  },
);
final getInactivePlanProvider =
    StreamProvider.family.autoDispose<QuerySnapshot<Object?>, String>(
  (ref, search) {
    return ref
        .watch(planControllerProvider.notifier)
        .getInactivePlan(search: search);
  },
);

class PlanController extends StateNotifier<bool> {
  final PlanRepository _planRepository;

  PlanController({required PlanRepository planRepository})
      : _planRepository = planRepository,
        super(false);

  Stream<QuerySnapshot<Object?>> getActivePlan({required String search}) {
    return _planRepository.getActivePlan(search: search);
  }

  Future<int> getActivePlansCount() {
    return _planRepository.getActivePlansCount();
  }

  Stream<QuerySnapshot<Object?>> getInactivePlan({required String search}) {
    return _planRepository.getInactivePlan(search: search);
  }

  addPlan({required BuildContext context, required PlanModel planData}) async {
    var data = await _planRepository.addPlan(context: context, plan: planData);
    data.fold((l) {
      showSnackBarOfFailure(context, l.message);
    }, (host) {
      showSnackBarOfSuccess(context, 'Plan Added Successfully');
    });
  }
}
