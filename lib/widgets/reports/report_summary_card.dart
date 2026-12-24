import 'package:library_web/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ReportSummaryCard extends StatelessWidget {
  final String title;
  final int total;
  final String totalLabel;
  final Widget child;

  const ReportSummaryCard({
    super.key, required this.title, required this.total,
    required this.totalLabel, required this.child,
  });

  @override
  Widget build(BuildContext context) {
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
          Text(title, style: const TextStyle(
            fontSize: 13, color: AppColors.textSecondary,
          )),
          const SizedBox(height: 22),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('$total', style: const TextStyle(
                fontSize: 34, fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              )),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(totalLabel, style: const TextStyle(
                  fontSize: 14, color: AppColors.textSecondary,
                )),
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
}
