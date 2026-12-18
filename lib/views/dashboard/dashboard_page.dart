import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../widgets/admin_app_bar.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AdminAppBar(activePage: 'Home'),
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
                  Text(
                    'Library Management',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Select a task to get started',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: AppColors.textSecondary),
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
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 23, color: AppColors.primary),
              const SizedBox(height: 27),
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
