import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'core/routes/app_pages.dart';

void main() {
  runApp(const KitabiApp());
}

class KitabiApp extends StatelessWidget {
  const KitabiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KITABI',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      initialRoute: AppPages.initial,
      routes: AppPages.routes,
    );
  }
}
