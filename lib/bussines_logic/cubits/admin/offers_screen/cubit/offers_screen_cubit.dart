import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../../data/model/offer_model.dart';
import '../../../../../data/services/firestore/firestore_services.dart';

part 'offers_screen_state.dart';

class OffersScreenCubit extends Cubit<OffersScreenState> {
  OffersScreenCubit() : super(OffersScreenInitial());
  final _firestoreServices = FirestoreServices();

  Future<void> getOffers() async {
    emit(OffersScreenLoading());
    try {
      final offers = await _firestoreServices.getAllOffers();
      emit(OffersScreenSuccess(offers: offers));
    } catch (e) {
      emit(OffersScreenError(e.toString()));
    }
  }

  Future<void> deleteOffer(String offerId) async {
    emit(DeleteOfferLoading());
    try {
      await _firestoreServices.deleteOffer(offerId);
      emit(DeleteOfferSuccess(message: 'Offer Deleted Successfully'));
      await getOffers();
    } catch (e) {
      emit(DeleteOfferError(message: 'Failed To Delete Offer'));
    }
  }

  Future<void> updateOffer(
    String offerId,
    Map<String, dynamic> updatedData,
  ) async {
    if (isClosed) return;
    emit(UpdateOfferLoading());
    try {
      await _firestoreServices.updateOffer(offerId, updatedData);
      if (isClosed) return;
      emit(UpdateOfferSuccess(message: 'Offer Updated Successfully'));
      await getOffers();
    } catch (e) {
      if (isClosed) return;
      emit(UpdateOfferError(message: 'Failed To Update Offer'));
    }
  }

  Future<void> addOffer({required Offer offer}) async {
    emit(AddOfferLoading());
    try {
      await _firestoreServices.addOffer(offer: offer);
      emit(AddOfferSuccess(message: 'Offer Added Successfully'));
      await getOffers();
    } catch (e) {
      emit(AddOfferError(message: 'Failed To Add Offer'));
    }
  }
}
