
import 'package:get/get.dart';

import '../models/task.dart';

class TaskController extends GetxController {
  var tasksList = <TaskModel>[].obs;

  void createTask(TaskModel task) {
    tasksList.add(task);
  }

  void deleteTask(TaskModel task) {
    tasksList.remove(task);
  }

  void updateTask(int index, TaskModel task) {
    if (index >= 0 && index < tasksList.length) {
      tasksList[index] = task;
    } else {
      Get.snackbar(
        "Invalid Index",
        "Index $index is out of bounds for tasksList with length ${tasksList.length}",
      );
    }
  }
}
