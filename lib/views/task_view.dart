
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/task_controller.dart';

class TasksViews extends StatelessWidget {
  const TasksViews({super.key});

  @override
  Widget build(BuildContext context) {
    var tasksController = Get.find<TaskController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
      ),

      body: SafeArea(
        child: Obx(() {
          if (tasksController.tasksList.isEmpty) {
            return const Center(
              child: Text('No tasks available'),
            );
          } else {
            return ListView.builder(
              itemCount: tasksController.tasksList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    tasksController.tasksList[index].title,
                  ),

                  subtitle: Text(
                    tasksController.tasksList[index].description,
                  ),

                  leading: Checkbox(
                    value: tasksController.tasksList[index].isCompleted,
                    onChanged: (value) {
                      var task = tasksController.tasksList[index];

                      task.isCompleted = value ?? false;

                      task.completedAt = task.isCompleted
                          ? DateTime.now()
                          : null;

                      tasksController.updateTask(
                        index,
                        task,
                      );
                    },
                  ),

                  trailing: tasksController.tasksList[index].isCompleted
                      ? Text(
                    "${tasksController.tasksList[index].completedAt ?? ''}",
                  )
                      : IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      tasksController.deleteTask(
                        tasksController.tasksList[index],
                      );
                    },
                  ),
                );
              },
            );
          }
        }),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed('/create-task');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
