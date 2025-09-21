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
                      width: 100,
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

class ListAndGridView extends StatelessWidget {
  const ListAndGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List and Grid View")),

      body: Column(
        children: [
          // SizedBox(
          //   height: 200,
          //   child: ListView(
          //     // reverse: true,
          //     scrollDirection: Axis.vertical,
          //     children: [
          //       ListTile(
          //         title: Text("Ahmed"),
          //         subtitle: Text("1111111"),
          //         trailing: Icon(Icons.call),
          //         leading: Icon(Icons.person),
          //       ),

          //       ListTile(
          //         title: Text("Nour"),
          //         subtitle: Text("222222222"),
          //         trailing: Icon(Icons.call),
          //         leading: Icon(Icons.person),
          //       ),

          //       ListTile(
          //         title: Text("Amira"),
          //         subtitle: Text("333333333"),
          //         trailing: Icon(Icons.call),
          //         leading: Icon(Icons.person),
          //       ),
          //       ListTile(
          //         title: Text("Ahmed"),
          //         subtitle: Text("1111111"),
          //         trailing: Icon(Icons.call),
          //         leading: Icon(Icons.person),
          //       ),

          //       ListTile(
          //         title: Text("Nour"),
          //         subtitle: Text("222222222"),
          //         trailing: Icon(Icons.call),
          //         leading: Icon(Icons.person),
          //       ),

          //       ListTile(
          //         title: Text("Amira"),
          //         subtitle: Text("333333333"),
          //         trailing: Icon(Icons.call),
          //         leading: Icon(Icons.person),
          //       ),

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100)
          //       // ,
          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100)
          //       // ,
          //     ],
          //   ),
          // ),
          // SizedBox(
          //   height: 200,
          //   width: 300,
          //   child: ListView(
          //     // reverse: true,
          //     scrollDirection: Axis.horizontal,
          //     children: [
          //       SizedBox(
          //         height: 90,
          //         width: 300,
          //         child: ListTile(
          //           title: Text("Ahmed"),
          //           subtitle: Text("1111111"),
          //           trailing: Icon(Icons.call),
          //           leading: Icon(Icons.person),
          //         ),
          //       ),

          //       SizedBox(
          //         height: 90,
          //         width: 300,
          //         child: ListTile(
          //           title: Text("Ahmed"),
          //           subtitle: Text("1111111"),
          //           trailing: Icon(Icons.call),
          //           leading: Icon(Icons.person),
          //         ),
          //       ),

          //       SizedBox(
          //         height: 90,
          //         width: 300,
          //         child: ListTile(
          //           title: Text("Ahmed"),
          //           subtitle: Text("1111111"),
          //           trailing: Icon(Icons.call),
          //           leading: Icon(Icons.person),
          //         ),
          //       ),

          //       SizedBox(
          //         height: 90,
          //         width: 300,
          //         child: ListTile(
          //           title: Text("Ahmed"),
          //           subtitle: Text("1111111"),
          //           trailing: Icon(Icons.call),
          //           leading: Icon(Icons.person),
          //         ),
          //       ),

          //       // ListTile(
          //       //   title: Text("Nour"),
          //       //   subtitle: Text("222222222"),
          //       //   trailing: Icon(Icons.call),
          //       //   leading: Icon(Icons.person),
          //       // ),

          //       // ListTile(
          //       //   title: Text("Amira"),
          //       //   subtitle: Text("333333333"),
          //       //   trailing: Icon(Icons.call),
          //       //   leading: Icon(Icons.person),
          //       // ),
          //       //     ListTile(
          //       //   title: Text("Ahmed"),
          //       //   subtitle: Text("1111111"),
          //       //   trailing: Icon(Icons.call),
          //       //   leading: Icon(Icons.person),
          //       // ),

          //       // ListTile(
          //       //   title: Text("Nour"),
          //       //   subtitle: Text("222222222"),
          //       //   trailing: Icon(Icons.call),
          //       //   leading: Icon(Icons.person),
          //       // ),

          //       // ListTile(
          //       //   title: Text("Amira"),
          //       //   subtitle: Text("333333333"),
          //       //   trailing: Icon(Icons.call),
          //       //   leading: Icon(Icons.person),
          //       // ),

          //       //               Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100)
          //       // ,
          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100,)
          //       // ,

          //       //           Image.network("https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png", width: 100, height: 100)
          //       // ,
          //     ],
          //   ),
          // ),

          // Grid
          // SizedBox(
          //   height: 400,
          //   width: double.infinity,
          //   child: GridView.count(
          //     crossAxisCount: 3,
          //     children: [
          //       Image.network(
          //         "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
          //         width: 100,
          //         height: 100,
          //       ),

          //       Image.network(
          //         "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
          //         width: 100,
          //         height: 100,
          //       ),

          //       Image.network(
          //         "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
          //         width: 100,
          //         height: 100,
          //       ),

          //       Image.network(
          //         "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
          //         width: 100,
          //         height: 100,
          //       ),

          //       Image.network(
          //         "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
          //         width: 100,
          //         height: 100,
          //       ),

          //       Image.network(
          //         "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
          //         width: 100,
          //         height: 100,
          //       ),

          //       Image.network(
          //         "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
          //         width: 100,
          //         height: 100,
          //       ),

          //       Image.network(
          //         "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
          //         width: 100,
          //         height: 100,
          //       ),

          //       Image.network(
          //         "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
          //         width: 100,
          //         height: 100,
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}

class GridProduct extends StatelessWidget {
  const GridProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.count(
        crossAxisCount: 2,
        children: [
          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                  height: 150,
                  width: 150,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Product 1"), Text("Price 100\$")],
                  ),
                ),
              ],
            ),
          ),

          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                  height: 150,
                  width: 150,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Product 1"), Text("Price 100\$")],
                  ),
                ),
              ],
            ),
          ),

          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                  height: 150,
                  width: 150,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Product 1"), Text("Price 100\$")],
                  ),
                ),
              ],
            ),
          ),

          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                  height: 150,
                  width: 150,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Product 1"), Text("Price 100\$")],
                  ),
                ),
              ],
            ),
          ),

          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                  height: 150,
                  width: 150,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Product 1"), Text("Price 100\$")],
                  ),
                ),
              ],
            ),
          ),

          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                  height: 150,
                  width: 150,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Product 1"), Text("Price 100\$")],
                  ),
                ),
              ],
            ),
          ),

          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                  height: 150,
                  width: 150,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Product 1"), Text("Price 100\$")],
                  ),
                ),
              ],
            ),
          ),

          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                  height: 150,
                  width: 150,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Product 1"), Text("Price 100\$")],
                  ),
                ),
              ],
            ),
          ),

          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                  height: 150,
                  width: 150,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Product 1"), Text("Price 100\$")],
                  ),
                ),
              ],
            ),
          ),

          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
                  height: 150,
                  width: 150,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Product 1"), Text("Price 100\$")],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ListViewBuilder extends StatelessWidget {
  // const ListViewBuilder({super.key});

  // List<Map<String, dynamic>> contacts = [
  //   {'name': 'Ahmed', 'phone': '1111111111'},

  //   {'name': 'Mohamed', 'phone': '222222222'},

  //   {'name': 'Eslam', 'phone': '33333333333'},

  //   {'name': 'Nada', 'phone': '88888888888'},
  // ];

  List<ContactModel> contacts = [
    ContactModel(name: 'Ahmed', phone: '1111111111'),
    ContactModel(name: 'Mohamed', phone: '222222222'),
    ContactModel(name: 'Eslam', phone: '33333333333'),
    ContactModel(name: 'Nada', phone: '88888888888'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(contacts[index].name),
            subtitle: Text(contacts[index].phone),
            trailing: Icon(Icons.call),
            leading: Icon(Icons.person),
          );
        },
      ),
    );
  }
}

class ContactModel {
  final String name;
  final String phone;

  ContactModel({required this.name, required this.phone});
}

class GridViewBuilder extends StatelessWidget {
  const GridViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
        itemCount: 9,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black) 
            ),
            child: Center(
              child: index % 2 == 0 ? Text("X") : Text("O"),
            ),
          );
        },
      ),
    );
  }
}
