import 'package:library_web/models/order_model.dart';

class OrdersState {
  final List<BorrowingOrder> orders;
  final int selectedOrderId;
  final String statusFilter;
  final String paymentFilter;

  const OrdersState({
    required this.orders,
    required this.selectedOrderId,
    this.statusFilter = 'All',
    this.paymentFilter = 'All Payments',
  });

  List<BorrowingOrder> get filteredOrders {
    return orders.where((order) {
      final matchesStatus =
          statusFilter == 'All' || order.status == statusFilter;

      final matchesPayment =
          paymentFilter == 'All Payments' ||
          order.paymentStatus == paymentFilter;

      return matchesStatus && matchesPayment;
    }).toList();
  }

  BorrowingOrder? get selectedOrder {
    for (final order in orders) {
      if (order.id == selectedOrderId) {
        return order;
      }
    }

    return null;
  }

  OrdersState copyWith({
    List<BorrowingOrder>? orders,
    int? selectedOrderId,
    String? statusFilter,
    String? paymentFilter,
  }) {
    return OrdersState(
      orders: orders ?? this.orders,
      selectedOrderId: selectedOrderId ?? this.selectedOrderId,
      statusFilter: statusFilter ?? this.statusFilter,
      paymentFilter: paymentFilter ?? this.paymentFilter,
    );
  }
}
