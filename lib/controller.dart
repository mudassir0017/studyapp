import 'dart:async';
import 'package:get/get.dart';
import 'models.dart'; 

class TaskController extends GetxController {
  RxList<StudyTask> taskList = <StudyTask>[].obs;

  late Timer _timer;

  @override
  void onInit() {
    super.onInit();

    // Har 1 minute me UI refresh karega
    _timer = Timer.periodic(Duration(minutes: 1), (_) {
      taskList.refresh();
    });
  }

  void addTask(StudyTask task) {
    taskList.add(task);
  }

  void toggleComplete(StudyTask task) {
    task.isCompleted = !task.isCompleted;
    taskList.refresh();
  }

  void deleteTask(String id) {
    taskList.removeWhere((task) => task.id == id);
  }

  @override
  void onClose() {
    _timer.cancel();
    super.onClose();
  }
}
