import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_web/controllers/books/books_state.dart';
import 'package:library_web/services/mock_data/mock_books.dart';

class BooksCubit extends Cubit<BooksState> {
  BooksCubit() : super(const BooksState(books: MockBooks.books));

  void searchBooks(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void filterByCategory(String category) {
    emit(state.copyWith(selectedCategory: category));
  }
}
