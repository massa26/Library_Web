import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_web/controllers/orders/orders_cubit.dart';
import 'package:library_web/controllers/orders/orders_state.dart';
import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/models/order_model.dart';
import 'package:library_web/widgets/admin_app_bar.dart';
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
      create: (_) => OrdersCubit(),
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
          //final cubit = context.read<OrdersCubit>();
          final selectedOrder = state.selectedOrder;

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: const AdminAppBar(activePage: 'Orders'),
            body: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 1050;

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Borrowing Orders',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Manage borrowing orders and update their status.',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 24),

                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 6,
                              child: _buildOrdersSection(context, state),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              flex: 5,
                              child: selectedOrder == null
                                  ? const SizedBox.shrink()
                                  : _buildDetailsSection(
                                      context,
                                      selectedOrder,
                                    ),
                            ),
                          ],
                        )
                      else
                        Column(
                          children: [
                            _buildOrdersSection(context, state),
                            const SizedBox(height: 20),
                            if (selectedOrder != null)
                              _buildDetailsSection(context, selectedOrder),
                          ],
                        ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrdersSection(BuildContext context, OrdersState state) {
    final cubit = context.read<OrdersCubit>();

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final status in ['All', 'Preparing', 'Sent', 'Received'])
                _buildFilterButton(
                  title: status,
                  isSelected: state.statusFilter == status,
                  onTap: () => cubit.filterByStatus(status),
                ),
            ],
          ),
          const SizedBox(height: 16),

          DropdownButtonFormField<String>(
            initialValue: state.paymentFilter,
            decoration: _inputDecoration('Payment'),
            items: const [
              DropdownMenuItem(
                value: 'All Payments',
                child: Text('All Payments'),
              ),
              DropdownMenuItem(value: 'Paid', child: Text('Paid')),
              DropdownMenuItem(value: 'Unpaid', child: Text('Unpaid')),
            ],
            onChanged: (value) {
              if (value != null) {
                cubit.filterByPayment(value);
              }
            },
          ),
          const SizedBox(height: 18),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(AppColors.background),
              columns: const [
                DataColumn(label: Text('Order ID')),
                DataColumn(label: Text('Borrower')),
                DataColumn(label: Text('Books')),
                DataColumn(label: Text('Total')),
                DataColumn(label: Text('Status')),
                DataColumn(label: Text('Payment')),
              ],
              rows: state.filteredOrders.map((order) {
                final isSelected = order.id == state.selectedOrderId;

                return DataRow(
                  selected: isSelected,
                  onSelectChanged: (_) {
                    cubit.selectOrder(order.id);
                  },
                  cells: [
                    DataCell(Text('#${order.id}')),
                    DataCell(Text(order.borrowerName)),
                    DataCell(Text('${order.booksCount}')),
                    DataCell(Text('\$${order.total.toStringAsFixed(2)}')),
                    DataCell(_buildStatusBadge(order.status)),
                    DataCell(_buildPaymentBadge(order.paymentStatus)),
                  ],
                );
              }).toList(),
            ),
          ),

          if (state.filteredOrders.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Center(
                child: Text(
                  'No orders found.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            ),
        ],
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
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const Divider(height: 28),

          _buildInfoRow('Borrower', order.borrowerName),
          _buildInfoRow('Phone', order.phone),
          _buildInfoRow('Address', order.address),

          const Divider(height: 28),

          const Text(
            'Borrowed Books',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 14),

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
                          item.bookTitle,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Return: ${_formatDate(item.returnDate)}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '\$${item.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),

          const Divider(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Payment',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '\$${order.total.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          const Text(
            'Order Status',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),

          DropdownButtonFormField<String>(
            key: ValueKey('order-status-${order.id}'),
            initialValue: _selectedStatus,
            decoration: _inputDecoration('Order Status'),
            items: const [
              DropdownMenuItem(value: 'Preparing', child: Text('Preparing')),
              DropdownMenuItem(value: 'Sent', child: Text('Sent')),
              DropdownMenuItem(value: 'Received', child: Text('Received')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _selectedStatus = value;
                });
              }
            },
          ),

          const SizedBox(height: 18),

          const Text(
            'Payment Status',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),

          DropdownButtonFormField<String>(
            key: ValueKey('order-payment-${order.id}'),
            initialValue: _selectedPayment,
            decoration: _inputDecoration('Payment Status'),
            items: const [
              DropdownMenuItem(value: 'Unpaid', child: Text('Unpaid')),
              DropdownMenuItem(value: 'Paid', child: Text('Paid')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _selectedPayment = value;
                });
              }
            },
          ),

          const SizedBox(height: 16),

          const Text(
            'Stock updates automatically when status is set to Sent.',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.read<OrdersCubit>().updateOrder(
                  orderId: order.id,
                  status: _selectedStatus,
                  paymentStatus: _selectedPayment,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Order updated successfully!')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.surface,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Update Order'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 85,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: isSelected ? AppColors.primary : AppColors.surface,
        foregroundColor: isSelected
            ? AppColors.surface
            : AppColors.textSecondary,
        side: BorderSide(
          color: isSelected ? AppColors.primary : AppColors.border,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      ),
      child: Text(title, style: const TextStyle(fontSize: 12)),
    );
  }

  Widget _buildStatusBadge(String status) {
    final color = switch (status) {
      'Preparing' => AppColors.warning,
      'Sent' => AppColors.primary,
      'Received' => AppColors.success,
      _ => AppColors.textSecondary,
    };

    return _buildBadge(status, color);
  }

  Widget _buildPaymentBadge(String status) {
    final color = status == 'Paid' ? AppColors.success : AppColors.error;

    return _buildBadge(status, color);
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.border),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.border),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.month.toString().padLeft(2, '0')}/'
        '${date.day.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}
