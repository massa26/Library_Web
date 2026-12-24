import 'dart:convert';

import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/core/routes/app_routes.dart';
import 'package:library_web/models/book_model.dart';
import 'package:library_web/widgets/admin_app_bar.dart';
import 'package:library_web/widgets/books/book_info_item.dart';
import 'package:material_ui/material_ui.dart';

class BookDetailsPage extends StatelessWidget {
  final Book book;

  const BookDetailsPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AdminAppBar(activePage: 'Books'),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 850),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back, size: 16),
                        label: const Text('Back to Books'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.editBook,
                            arguments: book,
                          );
                        },
                        child: const Text('Edit Book'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isCompact = constraints.maxWidth < 550;

                        final cover = _buildBookCover();

                        final details = _buildBookInformation();

                        return isCompact
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(child: cover),
                                  const SizedBox(height: 24),
                                  details,
                                ],
                              )
                            : Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  cover,
                                  const SizedBox(width: 24),
                                  Expanded(child: details),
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

  Widget _buildBookCover() {
    Widget image;

    if (book.coverImage != null && book.coverImage!.isNotEmpty) {
      try {
        image = Image.memory(
          base64Decode(book.coverImage!),
          fit: BoxFit.cover,
          cacheWidth: 300,
          errorBuilder: (context, error, stackTrace) {
            return _buildCoverPlaceholder();
          },
        );
      } catch (_) {
        image = _buildCoverPlaceholder();
      }
    } else {
      image = _buildCoverPlaceholder();
    }

    return Container(
      width: 150,
      height: 210,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(5), child: image),
    );
  }

  Widget _buildCoverPlaceholder() {
    return Container(
      color: AppColors.primary,
      padding: const EdgeInsets.all(10),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.menu_book, size: 28, color: Colors.white),
          const SizedBox(height: 12),
          Text(
            book.name,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            book.author,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white70, fontSize: 9),
          ),
          const SizedBox(height: 14),
          Container(height: 1, width: double.infinity, color: Colors.white54),
        ],
      ),
    );
  }

  Widget _buildBookInformation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            book.category,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ),

        const SizedBox(height: 16),

        Text(
          book.name,
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          'By ${book.author}',
          style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),

        const SizedBox(height: 28),

        Row(
          children: [
            Expanded(
              child: BookInfoItem(
                title: 'Price',
                value: '\$${book.price.toStringAsFixed(2)}',
              ),
            ),
            Expanded(
              child: BookInfoItem(
                title: 'Available Stock',
                value: '${book.stock} copies available',
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        const Divider(color: AppColors.border),

        const SizedBox(height: 20),

        const Text(
          'Description',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          book.description,
          style: const TextStyle(
            fontSize: 14,
            height: 1.7,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }


}
