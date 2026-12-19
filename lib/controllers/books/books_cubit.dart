import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_web/controllers/books/books_state.dart';
import 'package:library_web/models/book_model.dart';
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
    String? coverImage,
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
          coverImage: coverImage ?? book.coverImage,
        );
      }

      return book;
    }).toList();

    emit(state.copyWith(books: updatedBooks));
  }
}
