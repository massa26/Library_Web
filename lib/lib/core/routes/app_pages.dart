import 'package:library_web/core/routes/app_routes.dart';
import 'package:library_web/views/auth/login_page.dart';
import 'package:library_web/views/books/books_page.dart';
import 'package:library_web/views/dashboard/dashboard_page.dart';
import 'package:material_ui/material_ui.dart';

class AppPages {
  static const String initial = AppRoutes.login;

  static final Map<String, WidgetBuilder> routes = {
    AppRoutes.login: (context) => const LoginPage(),
    AppRoutes.dashboard: (context) => const DashboardPage(),
    AppRoutes.books: (context) => const BooksPage(),
  };
}
