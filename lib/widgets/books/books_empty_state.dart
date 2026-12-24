import 'package:library_web/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BooksEmptyState extends StatelessWidget {
  const BooksEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(children: [
        Icon(Icons.menu_book_outlined, size: 38, color: AppColors.textSecondary),
        SizedBox(height: 12),
        Text('No books found', style: TextStyle(
          color: AppColors.textPrimary, fontWeight: FontWeight.w600,
        )),
        SizedBox(height: 6),
        Text('Try changing your search or category filter.',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
      ]),
    );
  }
}
