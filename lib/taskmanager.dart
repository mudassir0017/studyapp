import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studyapp/models.dart';
import 'controller.dart';

class TaskManager extends StatefulWidget {
  @override
  State<TaskManager> createState() => _TaskManagerState();
}

class _TaskManagerState extends State<TaskManager> {
  final TaskController controller = Get.put(TaskController());

  final subjectController = TextEditingController();
  final titleController = TextEditingController();
  final dueTimeController = TextEditingController();

  DateTime? selectedDateTime;

  Future<void> pickDateTime() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null) {
        selectedDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );

        dueTimeController.text =
            "${pickedDate.day}/${pickedDate.month} ${pickedTime.format(context)}";

        setState(() {});
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add task",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        backgroundColor: Color(0xFF6A11CB),
        elevation: 0,
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
             
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 6,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: subjectController,
                      decoration: InputDecoration(
                        labelText: "Subject",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: Icon(Icons.subject),
                      ),
                    ),
                    SizedBox(height: 12),
                    TextField(
                      controller: titleController,
                      decoration: InputDecoration(
                        labelText: "Title",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: Icon(Icons.title),
                      ),
                    ),
                    SizedBox(height: 12),
                    TextField(
                      controller: dueTimeController,
                      readOnly: true,
                      onTap: pickDateTime,
                      decoration: InputDecoration(
                        labelText: "Due Time",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        suffixIcon: Icon(Icons.calendar_today),
                      ),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () {
                        if (selectedDateTime == null) return;

                        controller.addTask(
                          StudyTask(
                            id: DateTime.now()
                                .millisecondsSinceEpoch
                                .toString(),
                            subject: subjectController.text,
                            title: titleController.text,
                            dueTime: selectedDateTime!,
                            createdAt: DateTime.now(),
                          ),
                        );

                        subjectController.clear();
                        titleController.clear();
                        dueTimeController.clear();
                        selectedDateTime = null;
                      },
                      icon: Icon(Icons.save),
                      label: Text("Save Task"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF2575FC),
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // 📌 Task List
            Expanded(
              child: Obx(() {
                if (controller.taskList.isEmpty) {
                  return Center(
                    child: Text(
                      "No tasks yet",
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: controller.taskList.length,
                  itemBuilder: (context, index) {
                    final task = controller.taskList[index];

                    return Card(
                      color: task.isCompleted
                          ? Colors.green.shade50
                          : Colors.white,
                      elevation: 3,
                      margin: EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      child: ListTile(
                        title: Text(
                          task.title,
                          style: TextStyle(
                            decoration: task.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                            color: task.isOverdue ? Colors.red : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(task.subject),
                        leading: Checkbox(
                          value: task.isCompleted,
                          onChanged: (_) {
                            controller.toggleComplete(task);
                          },
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () {
                            controller.deleteTask(task.id);
                          },
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
