
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'bindings/create_task_bindings.dart';
import 'bindings/task_bindings.dart';

import 'views/create_task_view.dart';
import 'views/splash_screen.dart';
import 'views/task_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),

      initialRoute: '/splash',

      getPages: [
        GetPage(
          name: '/splash',
          page: () => const SplashScreen(),
        ),

        GetPage(
          name: '/tasks',
          page: () => const TasksViews(),
          binding: TaskBinding(),
        ),

        GetPage(
          name: '/create-task',
          page: () => const CreateTaskView(),
          binding: CreateTaskBinding(),
        ),
      ],
    );
  }
}
