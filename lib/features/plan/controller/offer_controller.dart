import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_talk_admin/core/commens/utils.dart';
import 'package:hello_talk_admin/models/offer_model.dart';

import '../repository/offer_repository.dart';

final offerControllerProvider =
    StateNotifierProvider<OfferController, bool>((ref) {
  final offerrepository = ref.watch(offerRepositoryProvider);
  return OfferController(offerRepository: offerrepository);
});

final getActiveOfferProvider =
    StreamProvider.family.autoDispose<QuerySnapshot<Object?>, String>(
  (ref, search) {
    return ref
        .watch(offerControllerProvider.notifier)
        .getActiveOffer(search: search);
  },
);

final getInactiveOfferProvider =
    StreamProvider.family.autoDispose<QuerySnapshot<Object?>, String>(
  (ref, search) {
    return ref
        .watch(offerControllerProvider.notifier)
        .getInactiveOffer(search: search);
  },
);

class OfferController extends StateNotifier<bool> {
  final OfferRepository _offerRepository;

  OfferController({required OfferRepository offerRepository})
      : _offerRepository = offerRepository,
        super(false);

  Stream<QuerySnapshot<Object?>> getActiveOffer({required String search}) {
    return _offerRepository.getActiveOffer(search: search);
  }

  Stream<QuerySnapshot<Object?>> getInactiveOffer({required String search}) {
    return _offerRepository.getInactiveOffer(search: search);
  }

  addOffer(
      {required BuildContext context, required OfferModel offerData}) async {
    var data =
        await _offerRepository.addOffer(context: context, offer: offerData);
    data.fold((l) {
      showSnackBarOfFailure(context, l.message);
    }, (host) {
      showSnackBarOfSuccess(context, 'Offer Added Successfully');
    });
  }

  editOffer(
      {required BuildContext context, required OfferModel offerData}) async {
    var data =
        await _offerRepository.editOffer(context: context, offer: offerData);
    data.fold((l) {
      showSnackBarOfFailure(context, l.message);
    }, (host) {
      showSnackBarOfSuccess(context, 'Offer Updated Successfully');
    });
  }
}
