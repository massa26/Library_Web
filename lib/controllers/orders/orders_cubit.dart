import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_web/controllers/orders/orders_state.dart';
import 'package:library_web/services/mock_data/mock_orders.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit()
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
    emit(state.copyWith(statusFilter: status));
  }

  void filterByPayment(String payment) {
    emit(state.copyWith(paymentFilter: payment));
  }

  void updateOrder({
    required int orderId,
    required String status,
    required String paymentStatus,
  }) {
    final updatedOrders = state.orders.map((order) {
      if (order.id == orderId) {
        return order.copyWith(status: status, paymentStatus: paymentStatus);
      }

      return order;
    }).toList();

    emit(state.copyWith(orders: updatedOrders));
  }
}
