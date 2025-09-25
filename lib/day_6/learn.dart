// // Navigation in Flutter : Navigator , Named routes '/studentDemo' => StudentDemoApp() , Router
// // Move to Another Screen,
// // Move Using Named Routes,
// // Pass Data to Another Screen,
// // Return Data from Another Screen,
// // Drawer Navigation,
// // Drawer Navigation,
// // Navigation Methods, and
// // TabBar Navigation.

// import 'package:flutter/material.dart';

// class FirstScreen extends StatelessWidget {
//   FirstScreen({super.key});

//   var nameController = TextEditingController();
//   var priceController = TextEditingController();
//   var productController = TextEditingController();
//   var _formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Navigation")),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 TextFormField(
//                   controller: nameController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     hintText: 'Enter your name',
//                     label: Text('Name'),
//                   ),
//                   validator: (value) {
//                     if (value == "") {
//                       return 'please enter your name';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 30),
//                 TextFormField(
//                   controller: productController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     hintText: 'Enter your product name',
//                     label: Text('Product Name'),
//                   ),
//                   validator: (value) {
//                     if (value == "") {
//                       return 'please enter your product name';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 30),
//                 TextFormField(
//                   controller: priceController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     hintText: 'Enter price',
//                     label: Text('Product price'),
//                   ),
//                   validator: (value) {
//                     if (value == "") {
//                       return 'please enter price';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 30),
//                 MaterialButton(
//                   onPressed: () {
//                     // navigator
//                     // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SecondScreen(),));

//                     if (_formKey.currentState!.validate()) {
//                       // Navigator.push(
//                       //   context,
//                       //   MaterialPageRoute(
//                       //     builder:
//                       //         (context) => SecondScreen(
//                       //           name: nameController.text,
//                       //           product: Product(
//                       //             name: productController.text,
//                       //             price: double.tryParse(priceController.text)!,
//                       //           ),
//                       //         ),
//                       //   ),
//                       // );
//                        final Product product = Product(name: productController.text, price: double.tryParse(priceController.text)!);

//                       Navigator.pushNamed(context, '/secondScreenWithNamed',arguments: product);

//                     }
//                     // with named
//                     // Navigator.pushNamed(context, '/secondScreen');
//                   },
//                   color: Colors.green,
//                   child: Text(
//                     "Navigate to Second Screen",
//                     style: TextStyle(color: Colors.white70),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class SecondScreen extends StatelessWidget {
//   final String name;
//   final Product product;

//   const SecondScreen({super.key, required this.name, required this.product});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Center(
//         child: Column(
//           children: [
//             Text(
//               "Welcome $name",
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             Text("Product name ${product.name}", style: TextStyle(fontSize: 20)),
//             Text(
//               "Price is ${product.price}",
//               style: TextStyle(fontSize: 18, color: Colors.grey),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class SecondScreenWithNamed extends StatelessWidget {
//   const SecondScreenWithNamed({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final Product product = ModalRoute.of(context)!.settings.arguments as Product;
//     return Scaffold(
//       body: Center(child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           //  Text(
//           //     "Welcome $name",
//           //     style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//           //   ),
//             Text("Product name ${product.name}", style: TextStyle(fontSize: 20)),
//             Text(
//               "Price is ${product.price}",
//               style: TextStyle(fontSize: 18, color: Colors.grey),
//             ),
//         ],
//       )),
//     );
//   }
// }

// class Product {
//   final String name;
//   final double price;

//   Product({required this.name, required this.price});
// }

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedPizza;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text("Pizz App"),
            ),
            ListTile(
              title: Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: Text("About"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AboutUs()),
                );
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(title: Text("Pizza Selection")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                final selectedPizza = await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => PizzaSelectionScreen(),
                  ),
                );
                setState(() {
                  _selectedPizza = selectedPizza;
                });
              },
              child: Text("Select Pizza"),
            ),

            SizedBox(height: 20),

            Text("Selected Pizza is ${_selectedPizza ?? ''}"),
          ],
        ),
      ),
    );
  }
}

class PizzaSelectionScreen extends StatelessWidget {
  const PizzaSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Pizza')),
      body: ListView(
        children: [
          ListTile(
            title: Text('Margherita'),
            onTap: () {
              Navigator.of(context).pop('Margherita');
            },
          ),

          ListTile(
            title: Text('Pepperoni'),
            onTap: () {
              Navigator.of(context).pop('Pepperoni');
            },
          ),

          ListTile(
            title: Text('Vegetarian'),
            onTap: () {
              Navigator.of(context).pop('Vegetarian');
            },
          ),
        ],
      ),
    );
  }
}

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("About Us!")));
  }
}

/// Tab bar

class MyTrackingApp extends StatelessWidget {
  const MyTrackingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: Text("Tracking app"),
            bottom: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.directions_car), text: 'In Transit'), // 0

                Tab(icon: Icon(Icons.check), text: 'Delivered'), // 1

                Tab(icon: Icon(Icons.access_time), text: 'Pending'), // 2
              ],
            ),
          ),
          body: TabBarView(
            children: [
              // In transit
              Center(
                child: ListView(
                  children: [
                    ListTile(
                      leading: Icon(Icons.local_shipping),
                      title: Text("Parcel 21"),
                      subtitle: Text("Expected Delivery: Tomorrow"),
                      trailing: Icon(Icons.more_vert),
                    ),

                    ListTile(
                      leading: Icon(Icons.local_shipping),
                      title: Text("Parcel 22"),
                      subtitle: Text("Expected Delivery: In 2 days"),
                      trailing: Icon(Icons.more_vert),
                    ),
                  ],
                ),
              ),
            
              // Delivered 
              Center(
                child: ListView(
                  children: [
                    ListTile(
                      leading: Icon(Icons.check_circle_outline),
                      title: Text("Parcel 23"),
                      subtitle: Text("Delivered: Yesterday"),
                      trailing: Icon(Icons.more_vert),
                    ),

                    ListTile(
                      leading: Icon(Icons.check_circle_outline),
                      title: Text("Parcel 24"),
                      subtitle: Text("Delivered: Last week"),
                      trailing: Icon(Icons.more_vert),
                    ),

                    ListTile(
                      leading: Icon(Icons.check_circle_outline),
                      title: Text("Parcel 25"),
                      subtitle: Text("Delivered: Two weeks ago"),
                      trailing: Icon(Icons.more_vert),
                    ),
                  ],
                ),
              ),
            

              // Pending
              Center(
                child: ListView(
                  children: [
                    ListTile(
                      leading: Icon(Icons.hourglass_empty),
                      title: Text("Parcel 26"),
                      subtitle: Text("Status: Pending"),
                      trailing: Icon(Icons.more_vert),
                    ),

                    ListTile(
                      leading: Icon(Icons.hourglass_empty),
                      title: Text("Parcel 27"),
                      subtitle: Text("Status: Pending"),
                      trailing: Icon(Icons.more_vert),
                    ),

                    ListTile(
                      leading: Icon(Icons.hourglass_empty),
                      title: Text("Parcel 28"),
                      subtitle: Text("Status: Pending"),
                      trailing: Icon(Icons.more_vert),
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











class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.indigo,
        ),
      ),
      home: const NotesHomePage(),
    );
  }
}

class NotesHomePage extends StatefulWidget {
  const NotesHomePage({super.key});

  @override
  State<NotesHomePage> createState() => _NotesHomePageState();
}

class _NotesHomePageState extends State<NotesHomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _notes = [
    {
      "title": "Flutter Basics",
      "content": "Learn widgets and layouts.",
      "isFav": false
    },
    {
      "title": "Dart OOP",
      "content": "Classes, Inheritance, Polymorphism.",
      "isFav": true
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _addOrEditNote({Map<String, dynamic>? note, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditNotePage(note: note),
      ),
    );

    if (result != null) {
      setState(() {
        if (index != null) {
          _notes[index] = result;
        } else {
          _notes.add(result);
        }
      });
    }
  }

  void _deleteNoteAt(int index) {
    setState(() {
      _notes.removeAt(index);
    });
  }

  void _toggleFavorite(int index) {
    setState(() {
      _notes[index]["isFav"] = !_notes[index]["isFav"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Notes"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "All Notes"),
            Tab(text: "Favorites"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildNotesList(_notes),
          _buildNotesList(
              _notes.where((note) => note["isFav"] == true).toList()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _addOrEditNote(),
      ),
    );
  }

  Widget _buildNotesList(List<Map<String, dynamic>> notes) {
    if (notes.isEmpty) {
      return const Center(child: Text("No notes yet!"));
    }

    return ListView.builder(
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return Card(
          margin: const EdgeInsets.all(10),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 5,
          child: ListTile(
            title: Text(note["title"],
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(note["content"],
                maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: Icon(
              note["isFav"] ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => NoteDetailsPage(
                    note: note,
                    onEdit: (updatedNote) =>
                        _addOrEditNote(note: updatedNote, index: index),
                    onDelete: () => _deleteNoteAt(index),
                    onToggleFav: () => _toggleFavorite(index),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class AddEditNotePage extends StatefulWidget {
  final Map<String, dynamic>? note;
  const AddEditNotePage({super.key, this.note});

  @override
  State<AddEditNotePage> createState() => _AddEditNotePageState();
}

class _AddEditNotePageState extends State<AddEditNotePage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _contentController;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.note?["title"] ?? "");
    _contentController =
        TextEditingController(text: widget.note?["content"] ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.note == null ? "Add Note" : "Edit Note")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: "Title"),
                validator: (value) => value!.isEmpty ? "Enter a title" : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _contentController,
                maxLines: 5,
                decoration: const InputDecoration(labelText: "Content"),
                validator: (value) => value!.isEmpty ? "Enter content" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                child: Text(widget.note == null ? "Add" : "Save"),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pop(context, {
                      "title": _titleController.text,
                      "content": _contentController.text,
                      "isFav": widget.note?["isFav"] ?? false,
                    });
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NoteDetailsPage extends StatelessWidget {
  final Map<String, dynamic> note;
  final void Function(Map<String, dynamic> updatedNote) onEdit;
  final VoidCallback onDelete;
  final VoidCallback onToggleFav;

  const NoteDetailsPage({
    super.key,
    required this.note,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleFav,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(note["title"]),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditNotePage(note: note),
                ),
              );

              if (result != null) {
                onEdit(result);
                Navigator.pop(context);
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              onDelete();
              Navigator.pop(context);
            },
          ),
          IconButton(
            icon: Icon(note["isFav"] ? Icons.favorite : Icons.favorite_border),
            onPressed: () {
              onToggleFav();
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(note["content"], style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}
