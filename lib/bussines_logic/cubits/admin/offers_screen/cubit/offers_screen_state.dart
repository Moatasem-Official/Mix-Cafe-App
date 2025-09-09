part of 'offers_screen_cubit.dart';

sealed class OffersScreenState extends Equatable {
  const OffersScreenState();

  @override
  List<Object> get props => [];
}

final class OffersScreenInitial extends OffersScreenState {}

final class OffersScreenLoading extends OffersScreenState {}

final class UpdateOfferLoading extends OffersScreenState {}

final class DeleteOfferLoading extends OffersScreenState {}

final class AddOfferLoading extends OffersScreenState {}

final class AddOfferSuccess extends OffersScreenState {
  final String message;
  const AddOfferSuccess({required this.message});
}

final class DeleteOfferSuccess extends OffersScreenState {
  final String message;
  const DeleteOfferSuccess({required this.message});
}

final class UpdateOfferSuccess extends OffersScreenState {
  final String message;
  const UpdateOfferSuccess({required this.message});
}

final class UpdateOfferError extends OffersScreenState {
  final String message;
  const UpdateOfferError({required this.message});
}

final class DeleteOfferError extends OffersScreenState {
  final String message;
  const DeleteOfferError({required this.message});
}

final class AddOfferError extends OffersScreenState {
  final String message;
  const AddOfferError({required this.message});
}

final class OffersScreenSuccess extends OffersScreenState {
  final List<Offer> offers;
  const OffersScreenSuccess({required this.offers});
}

final class OffersScreenError extends OffersScreenState {
  final String message;
  const OffersScreenError(this.message);
}
