// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:sparta_assignment_memo/home_page.dart';

var listTodoEntity = <ToDoEntity>[];

class ToDoEntity {
  String title = "";
  String? description = "";
  bool isFavorite = false;
  bool isDone = false;
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "tasks",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomePage(),
    );
  }
}
