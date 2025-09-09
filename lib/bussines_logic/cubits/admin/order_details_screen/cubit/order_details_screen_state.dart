import 'package:equatable/equatable.dart';

sealed class OrderDetailsScreenState extends Equatable {
  const OrderDetailsScreenState();

  @override
  List<Object> get props => [];
}

final class OrderDetailsScreenInitial extends OrderDetailsScreenState {}

final class UpdateOrderStatusLoading extends OrderDetailsScreenState {}

final class UpdateOrderPreparationTimeLoading extends OrderDetailsScreenState {}

final class UpdateOrderStatusSuccess extends OrderDetailsScreenState {
  final String message;
  const UpdateOrderStatusSuccess(this.message);
}

final class UpdateOrderPreparationTimeSuccess extends OrderDetailsScreenState {
  final String message;
  const UpdateOrderPreparationTimeSuccess(this.message);
}

final class UpdateOrderStatusError extends OrderDetailsScreenState {
  final String message;
  const UpdateOrderStatusError(this.message);
}

final class UpdateOrderPreparationTimeError extends OrderDetailsScreenState {
  final String message;
  const UpdateOrderPreparationTimeError(this.message);
}
