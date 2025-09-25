import 'package:app/day_3/display.dart';
import 'package:app/day_3/learn.dart';
import 'package:app/day_3/quote_app/quoteapp.dart';
import 'package:app/day_4/learn.dart';
import 'package:app/day_5/learn.dart';
import 'package:app/day_6/learn.dart';
import 'package:flutter/material.dart';



class StudentDemoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        // '/secondScreenWithNamed' : (context) => SecondScreenWithNamed(),

      },
      home: HomeScreen(),
    );
  }
}

class StudentDemoScreen extends StatefulWidget {
  @override
  State<StudentDemoScreen> createState() => _StudentDemoScreenState();
}

class _StudentDemoScreenState extends State<StudentDemoScreen> {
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
      cardColor = cardColor == Colors.blue.shade100
          ? Colors.green.shade100
          : Colors.blue.shade100;
    });
  }

  List<ContactModel> contacts = [
    ContactModel(name: 'Ahmed', phone: '1111111111'),
    ContactModel(name: 'Mohamed', phone: '222222222'),
    ContactModel(name: 'Eslam', phone: '33333333333'),
    ContactModel(name: 'Nada', phone: '88888888888'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Demo App")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              // Student Card
              Container(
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
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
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
                            Text("Name: $studentName",
                                style: TextStyle(fontSize: 18)),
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
                          width: 100,
                          height: 40,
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
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: changeName,
                            child: Text("Change Name"),
                          ),
                        ),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: changeSemester,
                            child: Text("Change Semester"),
                          ),
                        ),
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

              SizedBox(height: 20),

              // Contacts List
              Text("Contacts", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(
                height: 150,
                child: ListView.builder(
                  itemCount: contacts.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Icon(Icons.person),
                      title: Text(contacts[index].name),
                      subtitle: Text(contacts[index].phone),
                      trailing: Icon(Icons.call),
                    );
                  },
                ),
              ),

              SizedBox(height: 20),

              // Products Grid
              Text("Products", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(
                height: 250,
                child: GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: 3 / 2,
                  children: List.generate(4, (index) {
                    return Card(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.network(
                            "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                            height: 80,
                          ),
                          Text("Product ${index + 1}"),
                          Text("Price: ${(index + 1) * 50}\$"),
                        ],
                      ),
                    );
                  }),
                ),
              ),

              SizedBox(height: 20),

              // Game X/O
              Text("Mini Game", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(
                height: 200,
                child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                      ),
                      child: Center(
                        child: index % 2 == 0 ? Text("X") : Text("O"),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContactModel {
  final String name;
  final String phone;

  ContactModel({required this.name, required this.phone});
}
