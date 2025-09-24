import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyWidgets extends StatefulWidget {
  const MyWidgets({super.key});

  @override
  State<MyWidgets> createState() => _MyWidgetsState();
}

class _MyWidgetsState extends State<MyWidgets> {
  int _selectedIndex = 0;
  void _oItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            // DrawerHeader(
            //   child: Row(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       CircleAvatar(
            //         radius: 50,
            //         // child: Image.asset('assets/images/Cat.png'),
            //         backgroundImage: AssetImage('assets/images/Cat.png'),
            //       ),
            //       SizedBox(width: 10),
            //       Padding(
            //         padding: const EdgeInsets.only(top: 20.0),
            //         child: Column(
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           children: [Text("Cat"), Text("cat@gmail.com")],
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
                radius: 50,
                // child: Image.asset('assets/images/Cat.png'),
                backgroundImage: AssetImage('assets/images/Cat.png'),
              ),

              accountName: Text("User Name"),
              accountEmail: Text("user@gmail.com"),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {
                print("Home");
              },
            ),

            ListTile(
              leading: Icon(Icons.info),
              title: Text("About"),
              onTap: () {
                print("About");
              },
            ),

            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              onTap: () {
                print("Settings");
              },
            ),
          ],
        ),
      ),

      // endDrawer: Drawer(),
      appBar: AppBar(title: Text("Click Drawer Icon")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    duration: Duration(seconds: 1),
                    backgroundColor: Colors.green,
                    content: Text("Item Added to cart"),
                    action: SnackBarAction(
                      label: "UNDO",
                      onPressed: () {
                        print("UNDO");
                      },
                    ),
                  ),
                );
              },
              child: Text("Add item and show snackbar!"),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: "Business",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "School"),
        ],
        onTap: (value) {
          _oItemTapped(value);
        },
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final List<Widget> _widgetOptions = [
    Text("Home", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600)),
    Text(
      "Categories",
      style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
    ),
    Text("Cart", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600)),
    Text(
      "Profile",
      style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<ContactModel> contacts = [
    ContactModel(name: "Ali", email: "ali@gmail.com", phone: "0111111111"),
    ContactModel(
      name: "Mohamed",
      email: "mohamed@gmail.com",
      phone: "0222222222",
    ),
    ContactModel(name: "Joo", email: "joo@gmail.com", phone: "0333333333333"),
    ContactModel(name: "Amira", email: "amira@gmail.com", phone: "04444444444"),
  ];

  // dropdown value
  String dropdownValue = 'Egypt';

  // selected menu
  int _selectedMenu = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Ecommerce App",
          style: GoogleFonts.aboreto(
            color: Colors.white70,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      // body: Center(child: _widgetOptions[_selectedIndex]),
      body: SingleChildScrollView(
        child: Column(
          children: [
            DataTable(
              columns: [
                DataColumn(label: Text("Name")),
                DataColumn(label: Text("Email")),
                DataColumn(label: Text("Phone")),
              ],
              rows:
                  contacts.map((contact) {
                    return DataRow(
                      cells: [
                        DataCell(Text(contact.name)),

                        DataCell(Text(contact.email)),

                        DataCell(Text(contact.phone)),
                      ],
                    );
                  }).toList(),
            ),

            SizedBox(height: 30),

            MaterialButton(
              onPressed: () {
                log("Material Button");
              },
              color: Colors.blue,
              child: Text("Press Me", style: TextStyle(color: Colors.white)),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: () {}, child: Text("Press Me")),

            ElevatedButton.icon(
              onPressed: null,
              label: Text("Add Item"),
              icon: Icon(Icons.add),
            ),

            ElevatedButton(
              style: ButtonStyle(
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
                backgroundColor: MaterialStateProperty.all(Colors.green),
                textStyle: MaterialStateProperty.all(TextStyle(fontSize: 15)),
              ),
              onPressed: () {},
              child: Text("Custom Style"),
            ),

            FloatingActionButton.extended(
              label: Text("Add Item"),
              icon: Icon(Icons.add),
              onPressed: () {},
            ),

            SizedBox(height: 20),

            IconButton(
              color: Colors.grey,
              onPressed: () {
                log("I am Icon Button");
              },
              icon: Icon(Icons.home),
            ),

            SizedBox(height: 20),

            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.add_a_photo),
              label: Text("Add Item"),
            ),
            TextButton(onPressed: () {}, child: Text("Press Me")),

            SizedBox(height: 30),

            DropdownButton<String>(
              value: dropdownValue,
              items:
                  <String>[
                    'Egypt',
                    'USA',
                    'UK',
                    'Canada',
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem(child: Text(value), value: value);
                  }).toList(),
              onChanged: (value) {
                setState(() {
                  dropdownValue = value!;
                });
              },
            ),

            SizedBox(height: 30),

            PopupMenuButton(
              onSelected: (int value) {
                setState(() {
                  _selectedMenu = value;
                });
              },

              itemBuilder:
                  (context) => <PopupMenuEntry<int>>[
                    PopupMenuItem(value: 1, child: Text("About us")),

                    PopupMenuItem(value: 2, child: Text("Contact us")),

                    PopupMenuItem(value: 3, child: Text("Privacy policy")),
                  ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.blueGrey,
        onTap: _onItemTapped,
        currentIndex: _selectedIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        mini: true,
        onPressed: () {},
        child: Icon(Icons.phone),
      ),
    );
  }

  // ElevatedButton(
  //         onPressed: () {
  //           showMyAlertDialog(context);
  //         },
  //         child: Text("Show Alert Dialog"),
  //       ),

  //  child: Table(
  //         border: TableBorder.all(),
  //         columnWidths: <int, TableColumnWidth>{
  //           0: FixedColumnWidth(100.0),

  //           1: FixedColumnWidth(100.0),

  //           2: FixedColumnWidth(100.0),

  //         },

  //         children: [
  //           TableRow(
  //             children: [
  //               Text("Name"),
  //               Text("Subject"),
  //               Text("Grade")
  //             ]
  //           ),
  //           TableRow(
  //             children: [
  //               Text("Ali"),
  //               Text("Math"),
  //               Text("A")
  //             ]
  //           ),
  //           TableRow(
  //             children: [
  //               Text("Amina"),
  //               Text("Science"),
  //               Text("B+")
  //             ]
  //           ),

  //         ],
  //       ),

  void showMyAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Alert Dialog Title"),
          content: Text(
            'This is an alert dialog. Are you sure you want to proceed?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                print("You have pressed on Cancel");
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),

            TextButton(
              onPressed: () {
                print("You have pressed on OK");
                Navigator.pop(context);
              },
              child: Text("Ok"),
            ),
          ],
        );
      },
    );
  }
}

class ContactModel {
  final String name;
  final String email;
  final String phone;

  ContactModel({required this.name, required this.email, required this.phone});
}
