import 'package:library_web/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BookInfoItem extends StatelessWidget {
  final String title;
  final String value;

  const BookInfoItem({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(
          fontSize: 12, color: AppColors.textSecondary,
        )),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(
          fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.primary,
        )),
      ],
    );
  }
}
