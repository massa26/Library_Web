import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_web/controllers/books/books_state.dart';
import 'package:library_web/models/book_model.dart';
import 'package:library_web/models/order_model.dart';
import 'package:library_web/services/mock_data/mock_books.dart';

class BooksCubit extends Cubit<BooksState> {
  BooksCubit() : super(const BooksState(books: MockBooks.books));

  void searchBooks(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void filterByCategory(String category) {
    emit(state.copyWith(selectedCategory: category));
  }

  void addBook({
    required String name,
    required String author,
    required String category,
    required int stock,
    required double price,
    required String description,
    String? coverImage,
  }) {
    final newId = state.books.isEmpty
        ? 1
        : state.books.map((book) => book.id).reduce((a, b) => a > b ? a : b) +
              1;

    final newBook = Book(
      id: newId,
      name: name,
      author: author,
      category: category,
      stock: stock,
      borrowed: 0,
      price: price,
      description: description,
      coverImage: coverImage,
    );

    emit(
      state.copyWith(
        books: [...state.books, newBook],
        searchQuery: '',
        selectedCategory: 'All Categories',
      ),
    );
  }

  void updateBook({
    required int id,
    required String name,
    required String author,
    required String category,
    required int stock,
    required double price,
    required String description,
    required String? coverImage,
  }) {
    final updatedBooks = state.books.map((book) {
      if (book.id == id) {
        return Book(
          id: book.id,
          name: name,
          author: author,
          category: category,
          stock: stock,
          borrowed: book.borrowed,
          price: price,
          description: description,
          coverImage: coverImage,
        );
      }

      return book;
    }).toList();

    emit(state.copyWith(books: updatedBooks));
  }
  /// Applies a borrowing or return transition for every item in one order.
  /// Returns an error message without changing state if stock is insufficient
  /// or an order references a book that no longer exists.
  String? applyOrderInventoryChange({
    required List<OrderItem> items,
    required bool isBorrowing,
  }) {
    final quantities = <int, int>{};
    for (final item in items) {
      quantities.update(
        item.bookId,
        (current) => current + item.quantity,
        ifAbsent: () => item.quantity,
      );
    }

    for (final entry in quantities.entries) {
      final matches = state.books.where((book) => book.id == entry.key);
      if (matches.isEmpty) return 'A book in this order is no longer in inventory.';
      if (isBorrowing && matches.first.stock < entry.value) {
        return 'Not enough available stock for "${matches.first.name}".';
      }
      if (!isBorrowing && matches.first.borrowed < entry.value) {
        return 'The borrowed quantity for "${matches.first.name}" is inconsistent.';
      }
    }

    final updatedBooks = state.books.map((book) {
      final quantity = quantities[book.id] ?? 0;
      if (quantity == 0) return book;
      return Book(
        id: book.id,
        name: book.name,
        author: book.author,
        category: book.category,
        stock: isBorrowing ? book.stock - quantity : book.stock + quantity,
        borrowed: isBorrowing ? book.borrowed + quantity : book.borrowed - quantity,
        price: book.price,
        description: book.description,
        coverImage: book.coverImage,
      );
    }).toList();

    emit(state.copyWith(books: updatedBooks));
    return null;
  }

}
