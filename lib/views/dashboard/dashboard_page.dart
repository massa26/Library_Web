import 'package:material_ui/material_ui.dart';

import '../../core/routes/app_routes.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  static const Color primaryColor = Color(0xFF24545D);
  static const Color backgroundColor = Color(0xFFF7F8FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(55),
        child: _DashboardAppBar(),
      ),

      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Padding(
              padding: const EdgeInsets.only(
                top: 105,
                left: 24,
                right: 24,
                bottom: 40,
              ),
              child: Column(
                children: [
                  const Text(
                    'Library Management',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Select a task to get started',
                    style: TextStyle(fontSize: 14, color: Color(0xFF777D85)),
                  ),

                  const SizedBox(height: 42),

                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 450),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isMobile = constraints.maxWidth < 380;

                        return GridView.count(
                          crossAxisCount: isMobile ? 1 : 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 18,
                          mainAxisSpacing: 20,
                          childAspectRatio: isMobile ? 2.2 : 1.23,
                          children: [
                            _TaskCard(
                              icon: Icons.layers_rounded,
                              title: 'Books Inventory',
                              description: 'Search and view all library books',
                              onTap: () => _showComingSoon(context),
                            ),

                            _TaskCard(
                              icon: Icons.add_box_rounded,
                              title: 'Add New Book',
                              description: 'Add a new book to the library',
                              onTap: () => _showComingSoon(context),
                            ),

                            _TaskCard(
                              icon: Icons.assignment_turned_in_rounded,
                              title: 'Borrowing Orders',
                              description: 'Manage orders, status & payments',
                              onTap: () => _showComingSoon(context),
                            ),

                            _TaskCard(
                              icon: Icons.bar_chart_rounded,
                              title: 'Reports',
                              description:
                                  'View borrowed books & orders reports',
                              onTap: () => _showComingSoon(context),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('This page is coming soon!'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

// Top navigation bar

class _DashboardAppBar extends StatelessWidget {
  const _DashboardAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 22,
      title: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.menu_book_rounded,
            color: DashboardPage.primaryColor,
            size: 22,
          ),
          SizedBox(width: 7),
          Text(
            'Library Admin',
            style: TextStyle(
              color: DashboardPage.primaryColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      centerTitle: false,

      actions: [
        _NavItem(title: 'Home', isSelected: true, onTap: () {}),

        _NavItem(title: 'Books', onTap: () => _showMessage(context)),

        _NavItem(title: 'Orders', onTap: () => _showMessage(context)),

        const SizedBox(width: 20),

        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: () => _showMessage(context),
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: Colors.black87,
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
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  '2',
                  style: TextStyle(color: Colors.white, fontSize: 9),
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
            style: TextStyle(color: Color(0xFF777D85), fontSize: 13),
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

// Navigation item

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
              color: isSelected
                  ? DashboardPage.primaryColor
                  : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 13,
            color: isSelected
                ? DashboardPage.primaryColor
                : const Color(0xFF777D85),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

// Dashboard task card

class _TaskCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _TaskCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE9EAEC)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 23, color: DashboardPage.primaryColor),

              const SizedBox(height: 27),

              Text(
                title,
                style: const TextStyle(
                  color: DashboardPage.primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                description,
                style: const TextStyle(color: Color(0xFF777D85), fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
