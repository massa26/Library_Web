import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../core/routes/app_routes.dart';

class AdminAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String activePage;

  const AdminAppBar({super.key, required this.activePage});

  @override
  Size get preferredSize => const Size.fromHeight(55);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 22,
      title: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.menu_book_rounded, color: AppColors.primary, size: 22),
          SizedBox(width: 7),
          Text(
            'Library Admin',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      centerTitle: false,
      actions: [
        _NavItem(
          title: 'Home',
          isSelected: activePage == 'Home',
          onTap: () => _showMessage(context),
        ),
        _NavItem(
          title: 'Books',
          isSelected: activePage == 'Books',
          onTap: () => _showMessage(context),
        ),
        _NavItem(
          title: 'Orders',
          isSelected: activePage == 'Orders',
          onTap: () => _showMessage(context),
        ),
        const SizedBox(width: 20),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: () => _showMessage(context),
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: AppColors.textPrimary,
              ),
            ),
            Positioned(
              right: 5,
              top: 5,
              child: Container(
                width: 15,
                height: 15,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  '2',
                  style: TextStyle(color: AppColors.surface, fontSize: 9),
                ),
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, AppRoutes.login);
          },
          child: const Text(
            'Logout',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ),
        const SizedBox(width: 15),
      ],
    );
  }

  void _showMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('This feature is coming soon!')),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.title,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 13,
            color: isSelected ? AppColors.primary : AppColors.textSecondary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
