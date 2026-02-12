import 'package:flutter/material.dart';
import 'package:studyapp/controller.dart';
import 'package:studyapp/taskmanager.dart';
import 'package:get/get.dart';
class Task extends StatelessWidget {
    Task({super.key});
 

   DateTime selectedDateTime = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      floatingActionButton: FloatingActionButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>   TaskManager(),
      ),
    );
  },
  child: const Icon(Icons.candlestick_chart),
),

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
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 40),

               
              Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 20),

                    // Avatar
                    const CircleAvatar(
                      radius: 35,
                      backgroundImage: AssetImage(
                        'assets/images/robots/machine-learning.png',
                      ),
                    ),

                    const SizedBox(width: 20),

                    // Text
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Welcome',
                          style: TextStyle(fontSize: 18, color: Colors.white70),
                        ),
                        Text(
                          'Ali 👋',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 5,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Today Tasks',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 40,),
              Container(
              height: 80,
              width: 400,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.blue.shade50,
              ),
              child: Row(
                children: [
                  SizedBox(width: 5,),
                  Icon(Icons. check_box ,size: 40,color: Colors.green,),
                  SizedBox(width: 20,),
                  Text("math work",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.blueAccent,)),
                ],
              ),
              ),
              SizedBox(height: 30,),
                            Container(
              height: 80,
              width: 400,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.blue.shade50,
              ),
              child: Row(
                children: [
                  SizedBox(width: 5,),
                  Icon(Icons. check_box ,size: 40,color: Colors.green,),
                  SizedBox(width: 20,),
                  Text("physics work",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.blueAccent,)),
                ],
              ),
              ),
              SizedBox(height: 20,),
              Container(
  width: double.infinity,
  height: 120,
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF5B5FE9),
        Color(0xFF6C63FF),
      ],
    ),
    borderRadius: BorderRadius.circular(20),
    boxShadow: const [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 8,
        offset: Offset(0, 4),
      ),
    ],
  ),
  child: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 🔹 Left Content
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Study Timer',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.timer, color: Colors.white70, size: 18),
                SizedBox(width: 6),
                Text(
                  '25:00',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2),
             
          ],
        ),

        // 🔹 Right Clock Circle
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Icon(
              Icons.access_time,
              size: 36,
              color: Color(0xFF6C63FF),
            ),
          ),
        ),
      ],
    ),
  ),
),
SizedBox(height: 60,),
Container(
  height: 200,
  width: 400,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(20),
    color:Colors.white,
  ),
  child: Column(
    children: [
      SizedBox(height: 20,),
      Container(
        height: 30,
        width: 350,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color:Colors.blue.shade200
        ),
        child: Center(child: Text("Quik Notes",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color:Color.fromARGB(255, 58, 65, 58)),)),
      ),
      SizedBox(height: 20,),
      Container(
        height: 30,
        width: 350,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color:Colors.blue.shade50
        ),
        child: Center(child: Text("Exam Tips",style: TextStyle(fontWeight: FontWeight.bold),)),
      ),
      SizedBox(height: 20,),
Container(
        height: 30,
        width: 350,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color:Colors.blue.shade50
        ),
        child: Center(child: Text("Exam Tips",style: TextStyle(fontWeight: FontWeight.bold),)),
      ),


    ],
  ),
),







            ],
          ),
        ),
      ),
    );
  }
}
