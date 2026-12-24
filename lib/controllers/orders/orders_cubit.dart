import 'package:flutter_bloc/flutter_bloc.dart';

import '../books/books_cubit.dart';
import '../../models/order_model.dart';
import 'orders_state.dart';
import '../../services/mock_data/mock_orders.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final BooksCubit _booksCubit;

  OrdersCubit({required this._booksCubit})
    : super(
        OrdersState(
          orders: MockOrders.orders,
          selectedOrderId: MockOrders.orders.first.id,
        ),
      );

  void selectOrder(int orderId) {
    emit(state.copyWith(selectedOrderId: orderId));
  }

  void filterByStatus(String status) {
    final nextState = state.copyWith(statusFilter: status);
    final filtered = nextState.filteredOrders;
    emit(
      nextState.copyWith(
        selectedOrderId: filtered.isEmpty ? -1 : filtered.first.id,
      ),
    );
  }

  void filterByPayment(String payment) {
    final nextState = state.copyWith(paymentFilter: payment);
    final filtered = nextState.filteredOrders;
    emit(
      nextState.copyWith(
        selectedOrderId: filtered.isEmpty ? -1 : filtered.first.id,
      ),
    );
  }

  /// Updates order status/payment and synchronizes available/borrowed stock.
  /// Only Preparing -> Sent -> Received is allowed; inventory is changed once
  /// per transition, never when only payment information changes.
  String? updateOrder({
    required int orderId,
    required String status,
    required String paymentStatus,
  }) {
    BorrowingOrder? currentOrder;
    for (final order in state.orders) {
      if (order.id == orderId) {
        currentOrder = order;
        break;
      }
    }
    if (currentOrder == null) return 'Order could not be found.';

    if (currentOrder.status != status) {
      if (currentOrder.status == 'Preparing' && status == 'Sent') {
        final error = _booksCubit.applyOrderInventoryChange(
          items: currentOrder.items,
          isBorrowing: true,
        );
        if (error != null) return error;
      } else if (currentOrder.status == 'Sent' && status == 'Received') {
        final error = _booksCubit.applyOrderInventoryChange(
          items: currentOrder.items,
          isBorrowing: false,
        );
        if (error != null) return error;
      } else {
        return 'Order status must move from Preparing to Sent, then Received.';
      }
    }

    final updatedOrders = state.orders.map((order) {
      return order.id == orderId
          ? order.copyWith(status: status, paymentStatus: paymentStatus)
          : order;
    }).toList();

    emit(state.copyWith(orders: updatedOrders));
    return null;
  }
}
