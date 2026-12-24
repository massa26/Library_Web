import 'package:library_web/models/book_model.dart';

class BooksState {
  final List<Book> books;
  final String searchQuery;
  final String selectedCategory;

  const BooksState({
    required this.books,
    this.searchQuery = '',
    this.selectedCategory = 'All Categories',
  });

  List<Book> get filteredBooks {
    final query = searchQuery.trim().toLowerCase();
    return books.where((book) {
      final matchesSearch =
          book.name.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query) ||
          book.category.toLowerCase().contains(query);

      final matchesCategory =
          selectedCategory == 'All Categories' ||
          book.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  List<String> get categories {
    return ['All Categories', ...books.map((book) => book.category).toSet()];
  }

  BooksState copyWith({
    List<Book>? books,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return BooksState(
      books: books ?? this.books,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}
