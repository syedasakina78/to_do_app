import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:to_do_app/core/theme/app_theme.dart';
import 'package:to_do_app/features/todo/screens/app_screen.dart';


void main() {

  runApp(
    const ProviderScope(
      child: TodoApp(),
    ),
  );

}


class TodoApp extends StatelessWidget {

  const TodoApp({super.key});


  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: "To Do App",

      theme: AppTheme.theme,

      home: const AppScreen(),

    );

  }

}