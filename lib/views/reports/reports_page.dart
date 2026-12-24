import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/models/report_model.dart';
import 'package:library_web/services/mock_data/mock_reports.dart';
import 'package:library_web/widgets/admin_app_bar.dart';
import 'package:library_web/widgets/reports/report_date_field.dart';
import 'package:library_web/widgets/reports/report_summary_card.dart';
import 'package:library_web/widgets/reports/report_category_row.dart';
import 'package:library_web/widgets/reports/report_order_status_row.dart';
import 'package:material_ui/material_ui.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  DateTime fromDate = DateTime(2026, 12, 1);
  DateTime toDate = DateTime(2026, 12, 10);

  final ReportsData report = MockReports.data;



  Future<void> _selectDate({required bool isFromDate}) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: isFromDate ? fromDate : toDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (!mounted || selectedDate == null) return;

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
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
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
              child: ReportDateField(
                label: 'FROM DATE',
                date: fromDate,
                onTap: () => _selectDate(isFromDate: true),
              ),
            ),
            Expanded(
              child: ReportDateField(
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
              ReportDateField(
                label: 'FROM DATE',
                date: fromDate,
                onTap: () => _selectDate(isFromDate: true),
              ),
              const SizedBox(height: 14),
              ReportDateField(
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

  Widget _buildBorrowedBooksCard() {
    return ReportSummaryCard(
      title: 'Borrowed Books Report',
      total: report.totalBorrowedBooks,
      totalLabel: 'Borrowed Books',
      child: Column(
        children: report.borrowedBooks.map((item) {
          final maxValue = report.borrowedBooks
              .map((entry) => entry.borrowedBooks)
              .reduce((a, b) => a > b ? a : b);
          return ReportCategoryRow(
            category: item.category,
            count: item.borrowedBooks,
            maxValue: maxValue,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildOrdersCard() {
    return ReportSummaryCard(
      title: 'Borrowing Orders Report',
      total: report.totalOrders,
      totalLabel: 'Orders',
      child: Column(
        children: report.orders.map((item) {
          return ReportOrderStatusRow(
            status: item.status,
            count: item.count,
          );
        }).toList(),
      ),
    );
  }

}
