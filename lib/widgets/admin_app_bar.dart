import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/core/routes/app_routes.dart';
import 'package:library_web/core/utils/responsive.dart';
import 'package:material_ui/material_ui.dart';

class AdminAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String activePage;

  const AdminAppBar({super.key, required this.activePage});

  static const String _logoutValue = 'Logout';

  @override
  Size get preferredSize => const Size.fromHeight(44);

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
          Flexible(
            child: Text(
              'Library Admin',
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      centerTitle: false,
      // Phones get the notification bell + a menu button; everything wider
      // keeps the exact same full navigation bar as before.
      actions: Responsive.isCompact(context)
          ? _buildCompactActions(context)
          : _buildFullActions(context),
    );
  }

  List<Widget> _buildFullActions(BuildContext context) {
    return [
      _NavItem(
        title: 'Home',
        isSelected: activePage == 'Home',
        onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.dashboard),
      ),
      _NavItem(
        title: 'Books',
        isSelected: activePage == 'Books',
        onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.books),
      ),
      _NavItem(
        title: 'Orders',
        isSelected: activePage == 'Orders',
        onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.orders),
      ),
      const SizedBox(width: 20),
      _buildNotificationButton(context),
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
    ];
  }

  List<Widget> _buildCompactActions(BuildContext context) {
    return [
      _buildNotificationButton(context),
      PopupMenuButton<String>(
        tooltip: 'Menu',
        position: PopupMenuPosition.under,
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: AppColors.border),
        ),
        icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary),
        onSelected: (value) {
          if (value == _logoutValue) {
            Navigator.pushReplacementNamed(context, AppRoutes.login);
          } else if (value == 'Orders') {
            Navigator.pushReplacementNamed(context, AppRoutes.orders);
          } else if (value == 'Books') {
            Navigator.pushReplacementNamed(context, AppRoutes.books);
          } else if (value == 'Home') {
            Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
          }
        },
        itemBuilder: (context) => [
          _buildMenuItem('Home'),
          _buildMenuItem('Books'),
          _buildMenuItem('Orders'),
          const PopupMenuDivider(),
          const PopupMenuItem<String>(
            value: _logoutValue,
            child: Text(
              'Logout',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          ),
        ],
      ),
      const SizedBox(width: 8),
    ];
  }

  PopupMenuItem<String> _buildMenuItem(String title) {
    final isSelected = activePage == title;

    return PopupMenuItem<String>(
      value: title,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          color: isSelected ? AppColors.primary : AppColors.textSecondary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildNotificationButton(BuildContext context) {
    return Stack(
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
