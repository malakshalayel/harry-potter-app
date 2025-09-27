import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:harry_potter/base_Screen.dart';
import 'package:harry_potter/core/injection/injection.dart';
import 'package:harry_potter/core/theme/app_theme.dart';
import 'package:harry_potter/features/books/domain/usecases/get_books.dart';
import 'package:harry_potter/features/books/presentation/cubit/book_cubit.dart';

void main() {
  setupDependencyInjection();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: BaseScreen(),
    );
  }
}
