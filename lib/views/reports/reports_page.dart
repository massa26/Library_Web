import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/models/report_model.dart';
import 'package:library_web/services/mock_data/mock_reports.dart';
import 'package:library_web/widgets/admin_app_bar.dart';
import 'package:material_ui/material_ui.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  DateTime fromDate = DateTime(2026, 12, 1);
  DateTime toDate = DateTime(2026, 12, 10);

  DateTime appliedFromDate = DateTime(2026, 12, 1);
  DateTime appliedToDate = DateTime(2026, 12, 10);

  ReportsData report = MockReports.data;

  String _formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }

  Future<void> _selectDate({required bool isFromDate}) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: isFromDate ? fromDate : toDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (selectedDate == null) return;

    setState(() {
      if (isFromDate) {
        fromDate = selectedDate;
      } else {
        toDate = selectedDate;
      }
    });
  }

  void _applyDateRange() {
    if (fromDate.isAfter(toDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('From Date cannot be after To Date')),
      );
      return;
    }

    setState(() {
      appliedFromDate = fromDate;
      appliedToDate = toDate;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Report date range updated successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AdminAppBar(activePage: 'Reports'),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 55),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reports',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Borrowed books and orders over a selected date range',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 30),

                  _buildDateFilter(),

                  const SizedBox(height: 34),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 650;

                      if (isWide) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildBorrowedBooksCard()),
                            const SizedBox(width: 18),
                            Expanded(child: _buildOrdersCard()),
                          ],
                        );
                      }

                      return Column(
                        children: [
                          _buildBorrowedBooksCard(),
                          const SizedBox(height: 18),
                          _buildOrdersCard(),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateFilter() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;

          final fields = [
            Expanded(
              child: _buildDateField(
                label: 'FROM DATE',
                date: fromDate,
                onTap: () => _selectDate(isFromDate: true),
              ),
            ),
            Expanded(
              child: _buildDateField(
                label: 'TO DATE',
                date: toDate,
                onTap: () => _selectDate(isFromDate: false),
              ),
            ),
          ];

          final button = SizedBox(
            height: 44,
            child: ElevatedButton(
              onPressed: _applyDateRange,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Apply'),
            ),
          );

          if (isWide) {
            return Row(
              children: [
                fields[0],
                const SizedBox(width: 18),
                fields[1],
                const SizedBox(width: 18),
                button,
              ],
            );
          }

          return Column(
            children: [
              _buildDateField(
                label: 'FROM DATE',
                date: fromDate,
                onTap: () => _selectDate(isFromDate: true),
              ),
              const SizedBox(height: 14),
              _buildDateField(
                label: 'TO DATE',
                date: toDate,
                onTap: () => _selectDate(isFromDate: false),
              ),
              const SizedBox(height: 16),
              SizedBox(width: double.infinity, child: button),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDateField({
    required String label,
    required DateTime date,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _formatDate(date),
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 17,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBorrowedBooksCard() {
    return _buildReportCard(
      title: 'Borrowed Books Report',
      total: report.totalBorrowedBooks,
      totalLabel: 'Borrowed Books',
      child: Column(
        children: report.borrowedBooks.map((item) {
          return _buildCategoryRow(item);
        }).toList(),
      ),
    );
  }

  Widget _buildOrdersCard() {
    return _buildReportCard(
      title: 'Borrowing Orders Report',
      total: report.totalOrders,
      totalLabel: 'Orders',
      child: Column(
        children: report.orders.map((item) {
          return _buildOrderRow(item);
        }).toList(),
      ),
    );
  }

  Widget _buildReportCard({
    required String title,
    required int total,
    required String totalLabel,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 22),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$total',
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  totalLabel,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(color: AppColors.border),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _buildCategoryRow(CategoryReport item) {
    final maxValue = report.borrowedBooks
        .map((item) => item.borrowedBooks)
        .reduce((a, b) => a > b ? a : b);

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.category,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              Text(
                '${item.borrowedBooks}',
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 9),
          LinearProgressIndicator(
            value: item.borrowedBooks / maxValue,
            minHeight: 5,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: AppColors.background,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderRow(OrderStatusReport item) {
    final colors = {
      'Preparing': AppColors.textSecondary,
      'Sent': AppColors.primary,
      'Received': AppColors.success,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 17),
      child: Row(
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: colors[item.status] ?? AppColors.textSecondary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              item.status,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Text('${item.count}', style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
