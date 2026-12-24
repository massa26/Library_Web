import 'package:library_web/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ReportCategoryRow extends StatelessWidget {
  final String category;
  final int count;
  final int maxValue;

  const ReportCategoryRow({
    super.key, required this.category, required this.count, required this.maxValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(children: [
        Row(children: [
          Expanded(child: Text(category, style: const TextStyle(fontSize: 12))),
          Text('$count', style: const TextStyle(fontSize: 12)),
        ]),
        const SizedBox(height: 9),
        LinearProgressIndicator(
          value: maxValue == 0 ? 0 : count / maxValue,
          minHeight: 5,
          borderRadius: BorderRadius.circular(10),
          backgroundColor: AppColors.background,
          valueColor: const AlwaysStoppedAnimation(AppColors.primary),
        ),
      ]),
    );
  }
}
