import 'package:material_ui/material_ui.dart';

import 'app_routes.dart';
import '../../views/auth/login_page.dart';
import '../../views/dashboard/dashboard_page.dart';

class AppPages {
  static const String initial = AppRoutes.login;

  static final Map<String, WidgetBuilder> routes = {
    AppRoutes.login: (context) => const LoginPage(),
    AppRoutes.dashboard: (context) => const DashboardPage(),
  };
}
