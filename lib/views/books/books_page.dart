import 'package:library_web/core/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../controllers/books/books_cubit.dart';
import '../../controllers/books/books_state.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../widgets/admin_app_bar.dart';
import '../../models/book_model.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _BooksView();
  }
}

class _BooksView extends StatelessWidget {
  const _BooksView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AdminAppBar(activePage: 'Books'),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Padding(
              padding: EdgeInsets.all(Responsive.isCompact(context) ? 16 : 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  const SizedBox(height: 22),
                  _buildFilters(),
                  const SizedBox(height: 20),
                  _buildBooksTable(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    // Looks identical to the old spaceBetween Row on wide screens, but the
    // button drops below the title instead of overflowing on narrow ones.
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 16,
        runSpacing: 12,
        children: [
          Text(
            'Books Inventory',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.addBook);
            },
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add New Book'),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return BlocBuilder<BooksCubit, BooksState>(
      builder: (context, state) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final searchField = TextField(
              onChanged: context.read<BooksCubit>().searchBooks,
              decoration: const InputDecoration(
                hintText: 'Search by book title, author, or category...',
                prefixIcon: Icon(Icons.search),
              ),
            );

            final categoryFilter = DropdownButtonFormField<String>(
              initialValue: state.selectedCategory,
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
              ),
              items: state.categories.map((category) {
                return DropdownMenuItem(value: category, child: Text(category));
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  context.read<BooksCubit>().filterByCategory(value);
                }
              },
            );

            if (constraints.maxWidth < 600) {
              return Column(
                children: [
                  searchField,
                  const SizedBox(height: 12),
                  categoryFilter,
                ],
              );
            }

            // Same 3:1 split as before on wide screens, but the category
            // dropdown never gets narrower than its longest item needs.
            final categoryWidth = (constraints.maxWidth - 14) / 4;

            return Row(
              children: [
                Expanded(child: searchField),
                const SizedBox(width: 14),
                SizedBox(
                  width: categoryWidth < 240 ? 240 : categoryWidth,
                  child: categoryFilter,
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildBooksTable() {
    return BlocBuilder<BooksCubit, BooksState>(
      builder: (context, state) {
        final books = state.filteredBooks;

        if (books.isEmpty) {
          return _buildEmptyState();
        }

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowHeight: 48,
              dataRowMinHeight: 58,
              dataRowMaxHeight: 68,
              columnSpacing: 28,
              horizontalMargin: 20,
              headingTextStyle: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
              columns: const [
                DataColumn(label: Text('BOOK NAME')),
                DataColumn(label: Text('AUTHOR')),
                DataColumn(label: Text('CATEGORY')),
                DataColumn(label: Text('STOCK')),
                DataColumn(label: Text('BORROWED')),
                DataColumn(label: Text('PRICE')),
                DataColumn(label: Text('ACTIONS')),
              ],
              rows: books.map((book) => _buildBookRow(context, book)).toList(),
            ),
          ),
        );
      },
    );
  }

  DataRow _buildBookRow(BuildContext context, Book book) {
    return DataRow(
      cells: [
        DataCell(_bookText(book.name, bold: true)),
        DataCell(_bookText(book.author)),
        DataCell(_buildCategoryBadge(book.category)),
        DataCell(_bookText('${book.stock}')),
        DataCell(_bookText('${book.borrowed}')),
        DataCell(_bookText(book.price.toStringAsFixed(2))),
        DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: 'View details',
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.bookDetails,
                    arguments: book,
                  );
                },
                icon: const Icon(
                  Icons.visibility_outlined,
                  size: 18,
                  color: AppColors.textSecondary,
                ),
              ),
              IconButton(
                tooltip: 'Edit book',
                onPressed: () {
                  debugPrint('EDIT BUTTON CLICKED');
                  Navigator.pushNamed(
                    context,
                    AppRoutes.editBook,
                    arguments: book,
                  );
                },
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _bookText(String text, {bool bold = false}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        color: AppColors.textPrimary,
        fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildCategoryBadge(String category) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        category,
        style: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.menu_book_outlined,
            size: 38,
            color: AppColors.textSecondary,
          ),
          SizedBox(height: 12),
          Text(
            'No books found',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Try changing your search or category filter.',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
