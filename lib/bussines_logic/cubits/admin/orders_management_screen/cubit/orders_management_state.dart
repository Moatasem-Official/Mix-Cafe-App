part of 'orders_management_cubit.dart';

sealed class OrdersManagementState extends Equatable {
  const OrdersManagementState();

  @override
  List<Object> get props => [];
}

final class OrdersManagementInitial extends OrdersManagementState {}

final class OrdersManagementLoading extends OrdersManagementState {}

final class OrdersManagementLoaded extends OrdersManagementState {
  final List<OrderModel> orders;
  const OrdersManagementLoaded(this.orders);

  @override
  List<Object> get props => [orders];
}

final class OrdersManagementError extends OrdersManagementState {
  final String message;
  const OrdersManagementError(this.message);
}

final class OrdersManagementFilter extends OrdersManagementState {
  final List<OrderModel> orders;
  final String currentFilter;
  const OrdersManagementFilter(this.orders, this.currentFilter);

  @override
  List<Object> get props => [orders];
}

final class UpdateOrderStatusLoading extends OrdersManagementState {}

final class UpdateOrderPreparationTimeLoading extends OrdersManagementState {}

final class UpdateOrderStatusSuccess extends OrdersManagementState {
  final String message;
  const UpdateOrderStatusSuccess(this.message);
}

final class UpdateOrderPreparationTimeSuccess extends OrdersManagementState {
  final String message;
  const UpdateOrderPreparationTimeSuccess(this.message);
}

final class UpdateOrderStatusError extends OrdersManagementState {
  final String message;
  const UpdateOrderStatusError(this.message);
}

final class UpdateOrderPreparationTimeError extends OrdersManagementState {
  final String message;
  const UpdateOrderPreparationTimeError(this.message);
}
