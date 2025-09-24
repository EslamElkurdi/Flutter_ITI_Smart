import 'dart:developer';

import 'package:flutter/material.dart';

enum Gender {
  male("Male"),
  female("Female");

  final String text;
  const Gender(this.text);
}

class Day5 extends StatefulWidget {
  Day5({super.key});

  @override
  State<Day5> createState() => _Day5State();
}

class _Day5State extends State<Day5> {
  final _formKey = GlobalKey<FormState>();

  bool isSecure = true;

  bool isChecked = false;

  var options = <String>['Option 1', 'Option 2', 'Option 3', 'Option 4'];
  var selectedOptions = <String>[];

  var firstNameController = TextEditingController();
  var lastNameController = TextEditingController();
  var passwordController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();

  RegExp regExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  void checkEmail() {
    String input = emailController.text;
    if (regExp.hasMatch(input)) {
      log("Email is valid");
    } else {
      log(input);
      log("Email is Invalid");
    }
  }

  // invoke date time picker
  DateTime selectedDate = DateTime.now();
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

  Gender? _selectedOption = Gender.male;

  bool idSwitched = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Day 5")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  // textInputAction: ,
                  controller: firstNameController,
                  decoration: InputDecoration(
                    labelText: "First name",
                    hintText: 'Enter your name',
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == "") {
                      return 'please enter your first name';
                    }

                    return null;
                  },
                ),

                SizedBox(height: 20),
                TextFormField(
                  controller: lastNameController,
                  decoration: InputDecoration(
                    labelText: "Last name",
                    hintText: 'Enter your Last name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == "") {
                      return 'please enter your last name';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),

                TextFormField(
                  keyboardType: TextInputType.phone,
                  controller: phoneController,
                  decoration: InputDecoration(
                    labelText: "Phone",
                    hintText: 'Enter your phone number',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == "") {
                      return 'please enter your phone number';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    log("Changed fire $value");
                  },
                ),

                SizedBox(height: 20),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: 'Enter your email',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == "") {
                      return 'please enter your email';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),
                TextFormField(
                  controller: passwordController,
                  obscureText: isSecure,
                  decoration: InputDecoration(
                    labelText: "Password",
                    hintText: 'Enter your Password',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isSecure = !isSecure;
                        });
                      },
                      icon: Icon(
                        isSecure ? Icons.remove_red_eye : Icons.visibility_off,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == "") {
                      return 'please enter your password';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),

                Checkbox(
                  activeColor: Colors.green,
                  value: isChecked,
                  onChanged: (value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),

                SizedBox(height: 30),

                ListView(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  children:
                      options.map((String option) {
                        return CheckboxListTile(
                          value: selectedOptions.contains(option),
                          onChanged: (bool? value) {
                            setState(() {
                              if (value == true) {
                                selectedOptions.add(option);
                              } else {
                                selectedOptions.remove(option);
                              }
                            });
                          },
                        );
                      }).toList(),
                ),
                SizedBox(height: 20),

                Column(
                  children:
                      Gender.values
                          .map(
                            (option) => RadioListTile<Gender>(
                              title: Text(option.text),
                              value: option,
                              groupValue: _selectedOption,
                              onChanged: (value) {
                                setState(() {
                                  _selectedOption = value;
                                });
                              },
                            ),
                          )
                          .toList(),
                ),

                SizedBox(height: 20),

                Switch(
                  value: idSwitched,
                  onChanged: (value) {
                    setState(() {
                      idSwitched = value;
                    });
                  },
                ),

                SizedBox(height: 30),

                Text(
                  "Selected Birth: ${selectedDate.toLocal().toString().split(' ')[0]}",
                ),

                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => _selectDate(context),
                  child: Text("Pick Date"),
                ),

                SizedBox(height: 50),

                MaterialButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // now you can send data to API
                      log("Success");
                      log("First name : ${firstNameController.text}");
                      log("Last name ${lastNameController.text}");
                      log("Password ${passwordController.text}");

                      checkEmail();
                    }
                  },
                  child: Text("Send"),
                  color: Colors.blue,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
