import 'package:flutter/material.dart';

void main() {

  runApp(
    MaterialApp(
      home: MyStateFull()
    )
  ); 
}




class MyApp extends StatelessWidget {

  int counter = 0;

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
        appBar: AppBar(
          title: Text("My First App"),
        
        ),
        body: Center(
          child: Column(
            children: [
              Text("Counter  $counter"),

              InkWell(
                onTap: () {
                  
                  counter++;
                  print("Counter $counter");
                },
                child: Text("Click on me to increase counter "))
            ],
          ),
        ),
      );
  }
}


class MyStateFull extends StatefulWidget {
  // const MyStateFull({super.key});

  @override
  State<MyStateFull> createState() => _MyStateFullState();
}

class _MyStateFullState extends State<MyStateFull> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("My First App"),
        
        ),
        body: Center(
          child: Column(
            children: [
              Text("Counter  $counter"),

              InkWell(
                onTap: () {
                  setState(() {
                    counter++;
                  print("Counter $counter");
                  });
                  
                },
                child: Text("Click on me to increase counter "))
            ],
          ),
        ),
      );
  }
}
