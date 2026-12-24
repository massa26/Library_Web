import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_web/controllers/books/books_cubit.dart';
import 'package:library_web/controllers/orders/orders_cubit.dart';
import 'package:library_web/controllers/orders/orders_state.dart';
import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/models/order_model.dart';
import 'package:library_web/widgets/admin_app_bar.dart';
import 'package:library_web/widgets/orders/order_filter_button.dart';
import 'package:library_web/widgets/orders/order_status_badge.dart';
import 'package:material_ui/material_ui.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  String _selectedStatus = 'Preparing';
  String _selectedPayment = 'Unpaid';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersCubit(booksCubit: context.read<BooksCubit>()),
      child: BlocConsumer<OrdersCubit, OrdersState>(
        listener: (context, state) {
          final order = state.selectedOrder;
          if (order != null) {
            setState(() {
              _selectedStatus = order.status;
              _selectedPayment = order.paymentStatus;
            });
          }
        },
        builder: (context, state) {
          final selectedOrder = state.selectedOrder;
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: const AdminAppBar(activePage: 'Orders'),
            body: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 1050;
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1200),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildFilters(context, state, isWide: isWide),
                          const SizedBox(height: 20),
                          if (isWide)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 6, child: _buildOrdersTable(context, state)),
                                const SizedBox(width: 20),
                                Expanded(
                                  flex: 4,
                                  child: selectedOrder == null
                                      ? const SizedBox.shrink()
                                      : _buildDetailsSection(context, selectedOrder),
                                ),
                              ],
                            )
                          else
                            Column(
                              children: [
                                _buildOrdersTable(context, state),
                                const SizedBox(height: 20),
                                if (selectedOrder != null)
                                  _buildDetailsSection(context, selectedOrder),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilters(
    BuildContext context,
    OrdersState state, {
    required bool isWide,
  }) {
    final cubit = context.read<OrdersCubit>();
    final statusFilters = Wrap(
      spacing: 22,
      runSpacing: 8,
      children: [
        for (final status in ['All', 'Preparing', 'Sent', 'Received'])
          OrderFilterButton(
            title: status,
            isSelected: state.statusFilter == status,
            onTap: () => cubit.filterByStatus(status),
          ),
      ],
    );
    final paymentFilter = SizedBox(
      width: isWide ? 190 : double.infinity,
      child: DropdownButtonFormField<String>(
        key: ValueKey('payment-filter-${state.paymentFilter}'),
        initialValue: state.paymentFilter,
        decoration: _inputDecoration('All Payments'),
        items: const [
          DropdownMenuItem(value: 'All Payments', child: Text('All Payments')),
          DropdownMenuItem(value: 'Paid', child: Text('Paid')),
          DropdownMenuItem(value: 'Unpaid', child: Text('Unpaid')),
        ],
        onChanged: (value) {
          if (value != null) cubit.filterByPayment(value);
        },
      ),
    );

    if (!isWide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [statusFilters, const SizedBox(height: 12), paymentFilter],
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Expanded(child: statusFilters), const SizedBox(width: 24), paymentFilter],
    );
  }

  Widget _buildOrdersTable(BuildContext context, OrdersState state) {
    final cubit = context.read<OrdersCubit>();
    return Container(
      decoration: _cardDecoration(),
      child: state.filteredOrders.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(28),
              child: Center(
                child: Text('No orders found.', style: TextStyle(color: AppColors.textSecondary)),
              ),
            )
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowHeight: 48,
                dataRowMinHeight: 52,
                dataRowMaxHeight: 58,
                horizontalMargin: 18,
                columnSpacing: 20,
                headingRowColor: WidgetStateProperty.all(AppColors.surface),
                headingTextStyle: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
                columns: const [
                  DataColumn(label: Text('ORDER ID')),
                  DataColumn(label: Text('BORROWER')),
                  DataColumn(label: Text('BOOKS')),
                  DataColumn(label: Text('TOTAL')),
                  DataColumn(label: Text('STATUS')),
                  DataColumn(label: Text('PAYMENT')),
                ],
                rows: state.filteredOrders.map((order) {
                  return DataRow(
                    selected: order.id == state.selectedOrderId,
                    onSelectChanged: (_) => cubit.selectOrder(order.id),
                    cells: [
                      DataCell(Text('#${order.id}')),
                      DataCell(Text(order.borrowerName)),
                      DataCell(Text('${order.booksCount} ${order.booksCount == 1 ? 'Book' : 'Books'}')),
                      DataCell(Text('\$${order.total.toStringAsFixed(2)}')),
                      DataCell(OrderStatusBadge(status: order.status)),
                      DataCell(OrderPaymentBadge(status: order.paymentStatus)),
                    ],
                  );
                }).toList(),
              ),
            ),
    );
  }

  Widget _buildDetailsSection(BuildContext context, BorrowingOrder order) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order #${order.id}',
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 22),
          const Text(
            'BORROWER DETAILS',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 10),
          Text(order.borrowerName, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
          const SizedBox(height: 4),
          Text(order.phone, style: const TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Text(order.address, style: const TextStyle(color: AppColors.textSecondary, height: 1.4)),
          const SizedBox(height: 24),
          for (final item in order.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item.quantity}x ${item.bookTitle}',
                          style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Return: ${_formatDate(item.returnDate)}',
                          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  Text('\$${(item.price * item.quantity).toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Payment', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              Text('\$${order.total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            ],
          ),
          const SizedBox(height: 22),
          const Text('ORDER STATUS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            key: ValueKey('order-status-${order.id}-${order.status}'),
            initialValue: _selectedStatus,
            decoration: _inputDecoration('Order Status'),
            items: const [
              DropdownMenuItem(value: 'Preparing', child: Text('Preparing')),
              DropdownMenuItem(value: 'Sent', child: Text('Sent')),
              DropdownMenuItem(value: 'Received', child: Text('Received')),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _selectedStatus = value);
            },
          ),
          const SizedBox(height: 16),
          const Text('PAYMENT STATUS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            key: ValueKey('order-payment-${order.id}-${order.paymentStatus}'),
            initialValue: _selectedPayment,
            decoration: _inputDecoration('Payment Status'),
            items: const [
              DropdownMenuItem(value: 'Unpaid', child: Text('Unpaid')),
              DropdownMenuItem(value: 'Paid', child: Text('Paid')),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _selectedPayment = value);
            },
          ),
          const SizedBox(height: 16),
          const Text(
            'Stock updates automatically when status is set to Sent.',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final error = context.read<OrdersCubit>().updateOrder(
                  orderId: order.id,
                  status: _selectedStatus,
                  paymentStatus: _selectedPayment,
                );
                if (error != null) {
                  setState(() {
                    _selectedStatus = order.status;
                    _selectedPayment = order.paymentStatus;
                  });
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(error ?? 'Order updated successfully!'),
                    backgroundColor: error == null ? AppColors.success : AppColors.error,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.surface,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Update Order'),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
    );
  }

  BoxDecoration _cardDecoration() => BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      );

  String _formatDate(DateTime date) =>
      '${_monthName(date.month)} ${date.day}, ${date.year}';

  String _monthName(int month) => const [
        '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ][month];
}
