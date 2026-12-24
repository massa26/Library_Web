import 'package:library_web/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BookCategoryBadge extends StatelessWidget {
  final String category;
  const BookCategoryBadge({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(category, style: const TextStyle(
        fontSize: 10, color: AppColors.textSecondary,
      )),
    );
  }
}
