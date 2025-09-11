import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../../data/model/order_model.dart';
import '../../../../../data/services/firestore/firestore_services.dart';

part 'orders_management_state.dart';

class OrdersManagementCubit extends Cubit<OrdersManagementState> {
  OrdersManagementCubit() : super(OrdersManagementLoading());

  final List<OrderModel> _allOrders = [];
  String _currentFilter = 'all';

  void safeEmit(OrdersManagementState state) {
    if (!isClosed) emit(state);
  }

  Future<void> fetchOrders() async {
    safeEmit(OrdersManagementLoading());
    _currentFilter = 'all';
    try {
      final orders = await FirestoreServices().getAllCustomerOrders();
      _allOrders
        ..clear()
        ..addAll(orders);
      safeEmit(OrdersManagementLoaded(_allOrders));
    } catch (e) {
      safeEmit(OrdersManagementError(e.toString()));
    }
  }

  void filterOrdersByStatus(String? status) {
    _currentFilter = status ?? 'all';
    if (_currentFilter == 'all') {
      safeEmit(OrdersManagementLoaded(_allOrders));
      return;
    }

    final filteredOrders = _allOrders
        .where(
          (order) =>
              order.status?.toLowerCase() == _currentFilter.toLowerCase(),
        )
        .toList();

    safeEmit(OrdersManagementFilter(filteredOrders, _currentFilter));
  }

  void updateOrderPreparationTime(
    String orderId,
    String userId,
    Duration preparationTime,
  ) async {
    safeEmit(UpdateOrderPreparationTimeLoading());
    try {
      await FirestoreServices().updateOrderPreparationTime(
        orderId: orderId,
        userId: userId,
        preparationTime: preparationTime,
      );

      // تحديث محلي بدل جلب كل الأوردرات
      final index = _allOrders.indexWhere(
        (o) => o.orderId == orderId && o.userId == userId,
      );
      if (index != -1) {
        final oldOrder = _allOrders[index];
        _allOrders[index] = oldOrder.copyWith(
          preparationTime: preparationTime.toString(),
        );
      }

      safeEmit(
        UpdateOrderPreparationTimeSuccess(
          'Order Preparation Time Updated Successfully',
        ),
      );

      _refreshCurrentView();
    } catch (e) {
      safeEmit(
        UpdateOrderPreparationTimeError(
          'Failed To Update Order Preparation Time',
        ),
      );
    }
  }

  void updateOrderStatus(String orderId, String userId, String status) async {
    safeEmit(UpdateOrderStatusLoading());
    try {
      await FirestoreServices().updateOrderStatus(
        orderId: orderId,
        userId: userId,
        status: status,
      );

      // تحديث محلي بدل جلب كل الأوردرات
      final index = _allOrders.indexWhere(
        (o) => o.orderId == orderId && o.userId == userId,
      );
      if (index != -1) {
        final oldOrder = _allOrders[index];
        _allOrders[index] = oldOrder.copyWith(status: status);
      }

      safeEmit(UpdateOrderStatusSuccess('Order Status Updated Successfully'));

      _refreshCurrentView();
    } catch (e) {
      safeEmit(UpdateOrderStatusError('Failed To Update Order Status'));
    }
  }

  /// 🔹 إعادة عرض الأوردرات مع الحفاظ على الفلتر الحالي
  void _refreshCurrentView() {
    if (_currentFilter == 'all') {
      safeEmit(OrdersManagementLoaded(_allOrders));
    } else {
      final filteredOrders = _allOrders
          .where((o) => o.status?.toLowerCase() == _currentFilter.toLowerCase())
          .toList();
      safeEmit(OrdersManagementFilter(filteredOrders, _currentFilter));
    }
  }
}
