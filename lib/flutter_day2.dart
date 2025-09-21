import 'package:flutter/material.dart';

class StudentCardScreen extends StatefulWidget {
  const StudentCardScreen({super.key});

  @override
  State<StudentCardScreen> createState() => _StudentCardScreenState();
}

class _StudentCardScreenState extends State<StudentCardScreen> {
  String studentName = "Ahmed Ali";
  String semester = "Semester 5";
  Color cardColor = Colors.blue.shade100;

  void changeName() {
    setState(() {
      studentName = studentName == "Ahmed Ali" ? "Sara Mohamed" : "Ahmed Ali";
    });
  }

  void changeSemester() {
    setState(() {
      semester = semester == "Semester 5" ? "Semester 6" : "Semester 5";
    });
  }

  void changeColor() {
    setState(() {
      cardColor =
          cardColor == Colors.blue.shade100
              ? Colors.green.shade100
              : Colors.blue.shade100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Card App")),

      body: Padding(
        padding: EdgeInsets.all(10),
        child: Center(
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Student Info",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 20),

                Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(
                        "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
                      ),
                    ),

                    SizedBox(width: 20),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Name $studentName",
                          style: TextStyle(fontSize: 18),
                        ),
                        Text("ID: 12223334"),
                        Text("Department: Computer Science"),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 20),

                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 200,
                      height: 50,
                      // color: Colors.orange,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.orange,
                      ),
                    ),
                    Text(
                      semester,
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ],
                ),
                SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: changeName,
                        child: Text("Change Name"),
                      ),
                    ),

                    SizedBox(width: 5),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: changeSemester,
                        child: Text("Change Semester"),
                      ),
                    ),
                    SizedBox(width: 5),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: changeColor,
                        child: Text("Change Color"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
