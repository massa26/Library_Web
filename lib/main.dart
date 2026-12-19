import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_web/controllers/books/books_cubit.dart';
import 'package:library_web/core/routes/app_pages.dart';
import 'package:library_web/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const KitabiApp());
}

class KitabiApp extends StatelessWidget {
  const KitabiApp({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('REGISTERED ROUTES: ${AppPages.routes.keys}');
    return BlocProvider(
      create: (_) => BooksCubit(),
      child: MaterialApp(
        title: 'KITABI',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppPages.initial,
        routes: AppPages.routes,
      ),
    );
  }
}
