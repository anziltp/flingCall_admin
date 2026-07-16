import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hello_talk_admin/core/commens/fialure.dart';
import 'package:hello_talk_admin/core/constants/firebase_constants.dart';
import 'package:hello_talk_admin/core/firebase_providers.dart';
import 'package:hello_talk_admin/models/offer_model.dart';

final offerRepositoryProvider = Provider((ref) {
  return OfferRepository(firestore: ref.watch(fireStoreProvider), ref: ref);
});

class OfferRepository {
  final FirebaseFirestore _firestore;
  OfferRepository(
      {required FirebaseFirestore firestore, required ProviderRef ref})
      : _firestore = firestore;

  Future<Either<Failure, OfferModel>> addOffer({
    required OfferModel offer,
    required BuildContext context,
  }) async {
    try {
      DocumentReference newref =
          _firestore.collection(FirebaseConstants.offerCollections).doc();
      OfferModel offerModel = offer.copyWith(refernce: newref);
      await newref.set(offerModel.toJson());
      return right(offerModel);
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Future<Either<Failure, OfferModel>> editOffer({
    required OfferModel offer,
    required BuildContext context,
  }) async {
    try {
      await offer.refernce.update(offer.toJson());
      return right(offer);
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Stream<QuerySnapshot<Object?>> getActiveOffer({required String search}) {
    return _offer
        .where('delete', isEqualTo: false)
        // .orderBy('createdate', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot<Object?>> getInactiveOffer({required String search}) {
    return _offer
        .where('delete', isEqualTo: true)
        // .orderBy('createdate', descending: true)
        .snapshots();
  }

  CollectionReference get _offer =>
      _firestore.collection(FirebaseConstants.offerCollections);
}
