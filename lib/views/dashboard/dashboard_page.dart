import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/core/routes/app_routes.dart';
import 'package:library_web/widgets/admin_app_bar.dart';
import 'package:library_web/widgets/dashboard/task_card.dart';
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
                    constraints: const BoxConstraints(maxWidth: 650),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isMobile = constraints.maxWidth < 380;
                        final columns = isMobile ? 1 : 2;
                        const crossAxisSpacing = 18.0;
                        const mainAxisSpacing = 20.0;

                        // Keep the Figma card proportions on desktop. On narrow
                        // screens cards become single-column and can grow with
                        // text instead of overflowing.
                        final cardWidth =
                            (constraints.maxWidth -
                                crossAxisSpacing * (columns - 1)) /
                            columns;
                        final minCardHeight =
                            cardWidth / (isMobile ? 2.2 : 1.5);

                        final cards = <Widget>[
                          TaskCard(
                            icon: Icons.layers_rounded,
                            title: 'Books Inventory',
                            description: 'Search and view all library books',
                            minHeight: minCardHeight,
                            onTap: () {
                              Navigator.pushNamed(context, AppRoutes.books);
                            },
                          ),
                          TaskCard(
                            icon: Icons.add_box_rounded,
                            title: 'Add New Book',
                            description: 'Add a new book to the library',
                            minHeight: minCardHeight,
                            onTap: () {
                              Navigator.pushNamed(context, AppRoutes.addBook);
                            },
                          ),
                          TaskCard(
                            icon: Icons.assignment_turned_in_rounded,
                            title: 'Borrowing Orders',
                            description: 'Manage orders, status & payments',
                            minHeight: minCardHeight,
                            onTap: () {
                              Navigator.pushNamed(context, AppRoutes.orders);
                            },
                          ),
                          TaskCard(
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
