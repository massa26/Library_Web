import 'package:library_web/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ReportOrderStatusRow extends StatelessWidget {
  final String status;
  final int count;

  const ReportOrderStatusRow({
    super.key, required this.status, required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Preparing' => AppColors.textSecondary,
      'Sent' => AppColors.primary,
      'Received' => AppColors.success,
      _ => AppColors.textSecondary,
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 17),
      child: Row(children: [
        Container(width: 7, height: 7, decoration: BoxDecoration(
          color: color, shape: BoxShape.circle,
        )),
        const SizedBox(width: 12),
        Expanded(child: Text(status, style: const TextStyle(
          fontSize: 12, color: AppColors.textSecondary,
        ))),
        Text('$count', style: const TextStyle(fontSize: 12)),
      ]),
    );
  }
}
