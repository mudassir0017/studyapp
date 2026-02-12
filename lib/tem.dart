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


      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
          ),
        ),
        child: Column(
      
           
          children: [
            SizedBox(height: 20,),
            Padding(
  padding: const EdgeInsets.all(16.0),
  child: Card(
    elevation: 12,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF6C63FF),
            Color(0xFF5B5FE9),
          ],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Side Text
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Add Study Task",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 6),
              Text(
                "Plan your next session",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
            ],
          ),

          // Right Icon Button
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.add,
              color: Color(0xFF6C63FF),
              size: 28,
            ),
          ),
        ],
      ),
    ),
  ),
),
SizedBox(height: 20,),
 Row(
 
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
     Padding(
       padding: const EdgeInsets.all(15.0),
       child: Text("subject",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),),
     ),


 ],
 ),
SizedBox(height: 10,),
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: TextFormField(
    controller: subjectController,
    style: const TextStyle(
      color: Colors.white,
      fontSize: 16,
    ),
    decoration: InputDecoration(
      hintText: "Enter Subject",
      hintStyle: const TextStyle(color: Colors.white70),

      prefixIcon: const Icon(
        Icons.book_outlined,
        color: Colors.white,
      ),

      filled: true,
      fillColor: Colors.white.withOpacity(0.15),

      contentPadding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 20,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(
          color: Colors.white,
          width: 1.5,
        ),
      ),
    ),
  ),
),
SizedBox(height: 20,),
Row(
 
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
     Padding(
       padding: const EdgeInsets.all(15.0),
       child: Text("Task Tittle",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),),
     ),


 ],
 ),
SizedBox(height: 10,),
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: TextFormField(
    controller: titleController,
    style: const TextStyle(
      color: Colors.white,
      fontSize: 16,
    ),
    decoration: InputDecoration(
      hintText: "tittle",
      hintStyle: const TextStyle(color: Colors.white70),

      prefixIcon: const Icon(
        Icons.title_outlined,
        color: Colors.white,
      ),

      filled: true,
      fillColor: Colors.white.withOpacity(0.15),

      contentPadding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 20,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(
          color: Colors.white,
          width: 1.5,
        ),
      ),
    ),
  ),
),

SizedBox(height: 20,),
 Row(
 
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
     Padding(
       padding: const EdgeInsets.all(15.0),
       child: Text("Due Time",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),),
     ),


 ],
 ),
SizedBox(height: 10,),
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: TextFormField(
    

     
    style: const TextStyle(
      color: Colors.white,
      fontSize: 16,
    ),
    decoration: InputDecoration(
      hintText: "enter time",
      hintStyle: const TextStyle(color: Colors.white70),

      prefixIcon: const Icon(
        Icons.time_to_leave_outlined,
        color: Colors.white,
      ),

      filled: true,
      fillColor: Colors.white.withOpacity(0.15),

      contentPadding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 20,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(
          color: Colors.white,
          width: 1.5,
        ),
      ),
    ),
  ),
),
SizedBox(height: 40,),

 Padding(
  padding: const EdgeInsets.symmetric(horizontal: 40),
  child: SizedBox(
    width: double.infinity,
    height: 60,
    child: ElevatedButton.icon(
      onPressed: () async {
        DateTime? pickedDate=await show showDatePicker(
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
                         controller.addTask(
                          StudyTask(
                            id: DateTime.now()
                                .millisecondsSinceEpoch
                                .toString(),
                            subject: subjectController.text,
                            title: titleController.text,
                            dueTime: selectedDateTime,
                            createdAt: DateTime.now(),
                          ),
                        );
                        subjectController.clear();
                        titleController.clear();
                        


      }
      icon:   Icon(Icons.save_outlined, size: 22),
      label:   Text(
        "Save Task",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    )
  ),
),
          ],
        ),
      )
    );
  }
}  