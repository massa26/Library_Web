import 'package:library_web/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ReportDateField extends StatelessWidget {
  final String label;
  final DateTime date;
  final VoidCallback onTap;

  const ReportDateField({
    super.key, required this.label, required this.date, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final formatted = '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(
          fontSize: 11, fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
        )),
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
            child: Row(children: [
              Expanded(child: Text(formatted, style: const TextStyle(fontSize: 13))),
              const Icon(Icons.calendar_today_outlined,
                size: 17, color: AppColors.textSecondary),
            ]),
          ),
        ),
      ],
    );
  }
}
