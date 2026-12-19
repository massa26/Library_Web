import 'package:library_web/core/routes/app_routes.dart';
import 'package:library_web/views/auth/login_page.dart';
import 'package:library_web/views/reports/reports_page.dart';
import 'package:library_web/views/books/books_page.dart';
import 'package:library_web/views/books/add_book_page.dart';
import 'package:library_web/views/books/book_details_page.dart';
import 'package:library_web/views/books/edit_book_page.dart';
import 'package:library_web/views/dashboard/dashboard_page.dart';
import 'package:library_web/models/book_model.dart';
import 'package:library_web/views/orders/orders_page.dart';
import 'package:material_ui/material_ui.dart';

class AppPages {
  static const String initial = AppRoutes.login;

  static final Map<String, WidgetBuilder> routes = {
    AppRoutes.login: (context) => const LoginPage(),
    AppRoutes.dashboard: (context) => const DashboardPage(),
    AppRoutes.books: (context) => const BooksPage(),
    AppRoutes.addBook: (context) => const AddBookPage(),

    AppRoutes.bookDetails: (context) {
      final book = ModalRoute.of(context)!.settings.arguments as Book;
      return BookDetailsPage(book: book);
    },

    AppRoutes.editBook: (context) {
      final book = ModalRoute.of(context)!.settings.arguments as Book;
      return EditBookPage(book: book);
    },
    AppRoutes.reports: (context) => const ReportsPage(),
    AppRoutes.orders: (context) => const OrdersPage(),
  };
}
