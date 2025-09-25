import 'package:flutter/material.dart';

enum Gender { male, female }

class StudentTaskApp extends StatefulWidget {
  const StudentTaskApp({super.key});

  @override
  State<StudentTaskApp> createState() => _StudentTaskAppState();
}

class _StudentTaskAppState extends State<StudentTaskApp> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  Gender? _selectedGender = Gender.male;
  DateTime selectedDate = DateTime.now();

  List<Map<String, dynamic>> tasks = [];

  int? editingIndex;

  RegExp emailRegEx = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void _addOrUpdateTask() {
    if (_formKey.currentState!.validate()) {
      final newTask = {
        "firstName": firstNameController.text,
        "lastName": lastNameController.text,
        "email": emailController.text,
        "phone": phoneController.text,
        "gender": _selectedGender == Gender.male ? "Male" : "Female",
        "birth": selectedDate.toLocal().toString().split(' ')[0],
      };

      setState(() {
        if (editingIndex == null) {
          tasks.add(newTask);
        } else {
          tasks[editingIndex!] = newTask;
          editingIndex = null;
        }
      });

      _clearForm();
    }
  }

  void _clearForm() {
    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    phoneController.clear();
    _selectedGender = Gender.male;
    selectedDate = DateTime.now();
  }

  void _deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  void _editTask(int index) {
    final task = tasks[index];
    setState(() {
      firstNameController.text = task['firstName'];
      lastNameController.text = task['lastName'];
      emailController.text = task['email'];
      phoneController.text = task['phone'];
      _selectedGender = task['gender'] == "Male" ? Gender.male : Gender.female;
      selectedDate = DateTime.tryParse(task['birth']) ?? DateTime.now();
      editingIndex = index;
    });
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.blueAccent),
      filled: true,
      fillColor: Colors.blue.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text("Student Tasks"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Text(
                        editingIndex == null
                            ? "Add New Task"
                            : "Update Task",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                      SizedBox(height: 20),

                      TextFormField(
                        controller: firstNameController,
                        decoration: _inputDecoration("First Name", Icons.person),
                        validator: (value) =>
                            value!.isEmpty ? "Enter your first name" : null,
                      ),
                      SizedBox(height: 15),

                      TextFormField(
                        controller: lastNameController,
                        decoration: _inputDecoration("Last Name", Icons.person),
                        validator: (value) =>
                            value!.isEmpty ? "Enter your last name" : null,
                      ),
                      SizedBox(height: 15),

                      TextFormField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: _inputDecoration("Phone", Icons.phone),
                        validator: (value) =>
                            value!.isEmpty ? "Enter your phone" : null,
                      ),
                      SizedBox(height: 15),

                      TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: _inputDecoration("Email", Icons.email),
                        validator: (value) {
                          if (value!.isEmpty) return "Enter your email";
                          if (!emailRegEx.hasMatch(value)) {
                            return "Invalid email format";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),

                      Column(
                        children: Gender.values
                            .map((g) => RadioListTile<Gender>(
                                  title: Text(
                                    g == Gender.male ? "Male" : "Female",
                                    style: TextStyle(color: Colors.black87),
                                  ),
                                  value: g,
                                  activeColor: Colors.blueAccent,
                                  groupValue: _selectedGender,
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedGender = value;
                                    });
                                  },
                                ))
                            .toList(),
                      ),
                      SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Birth: ${selectedDate.toLocal().toString().split(' ')[0]}",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          ElevatedButton.icon(
                            onPressed: () => _selectDate(context),
                            icon: Icon(Icons.calendar_today),
                            label: Text("Pick Date"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),

                      ElevatedButton(
                        onPressed: _addOrUpdateTask,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: editingIndex == null
                              ? Colors.green
                              : Colors.orange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 40, vertical: 15),
                        ),
                        child: Text(
                          editingIndex == null ? "Add Task" : "Update Task",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 30),
            Text(
              "All Tasks",
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent),
            ),
            SizedBox(height: 15),

            tasks.isEmpty
                ? Text(
                    "No tasks yet, add some!",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return Card(
                        elevation: 3,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                        child: ListTile(
                          contentPadding: EdgeInsets.all(16),
                          title: Text(
                            "${task['firstName']} ${task['lastName']}",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          subtitle: Text(
                            "📧 ${task['email']}\n📞 ${task['phone']}\n👤 ${task['gender']}\n🎂 ${task['birth']}",
                            style: TextStyle(height: 1.4),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(Icons.edit, color: Colors.orange),
                                onPressed: () => _editTask(index),
                              ),
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _deleteTask(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
