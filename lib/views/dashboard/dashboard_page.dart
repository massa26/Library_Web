import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/core/routes/app_routes.dart';
import 'package:library_web/widgets/admin_app_bar.dart';
import 'package:material_ui/material_ui.dart';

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
                        final columns = isMobile ? 1 : 2;
                        const crossAxisSpacing = 18.0;
                        const mainAxisSpacing = 20.0;

                        // Same card proportions as before (2.2 on mobile, 1.23
                        // otherwise), now used as a *minimum* height so a card
                        // grows instead of overflowing on narrow screens or
                        // with larger text sizes.
                        final cardWidth =
                            (constraints.maxWidth -
                                crossAxisSpacing * (columns - 1)) /
                            columns;
                        final minCardHeight =
                            cardWidth / (isMobile ? 2.2 : 1.23);

                        final cards = <Widget>[
                          _TaskCard(
                            icon: Icons.layers_rounded,
                            title: 'Books Inventory',
                            description: 'Search and view all library books',
                            minHeight: minCardHeight,
                            onTap: () {
                              Navigator.pushNamed(context, AppRoutes.books);
                            },
                          ),
                          _TaskCard(
                            icon: Icons.add_box_rounded,
                            title: 'Add New Book',
                            description: 'Add a new book to the library',
                            minHeight: minCardHeight,
                            onTap: () {
                              Navigator.pushNamed(context, AppRoutes.addBook);
                            },
                          ),
                          _TaskCard(
                            icon: Icons.assignment_turned_in_rounded,
                            title: 'Borrowing Orders',
                            description: 'Manage orders, status & payments',
                            minHeight: minCardHeight,
                            onTap: () {
                              Navigator.pushNamed(context, AppRoutes.orders);
                            },
                          ),
                          _TaskCard(
                            icon: Icons.bar_chart_rounded,
                            title: 'Reports',
                            description: 'View borrowed books & orders reports',
                            minHeight: minCardHeight,
                            onTap: () {
                              Navigator.pushNamed(context, AppRoutes.reports);
                            },
                          ),
                        ];

                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (var i = 0; i < cards.length; i += columns) ...[
                              if (i > 0)
                                const SizedBox(height: mainAxisSpacing),
                              IntrinsicHeight(
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    for (var j = i; j < i + columns; j++) ...[
                                      if (j > i)
                                        const SizedBox(width: crossAxisSpacing),
                                      Expanded(child: cards[j]),
                                    ],
                                  ],
                                ),
                              ),
                            ],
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
}

class _TaskCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final double minHeight;
  final VoidCallback onTap;

  const _TaskCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.minHeight,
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
          constraints: BoxConstraints(minHeight: minHeight),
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
