import 'package:app/day_6/learn.dart';
import 'package:app/flutter_day2.dart';
import 'package:app/test.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(NotesApp());
}

// class MyApp extends StatelessWidget {
//   int counter = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("My First App")),
//       body: Center(
//         child: Column(
//           children: [
//             Text(
//               "Counter  $counter",
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.blue,
//               ),
//             ),

//             InkWell(
//               onTap: () {
//                 counter++;
//                 print("Counter $counter");
//               },
//               child: Text("Click on me to increase counter "),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class MyStateFull extends StatefulWidget {
//   // const MyStateFull({super.key});

//   @override
//   State<MyStateFull> createState() => _MyStateFullState();
// }

// class _MyStateFullState extends State<MyStateFull> {
//   int counter = 0;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("My First App")),
//       body: Column(
//         children: [
//           SizedBox(
//             width: 300,
//             height: 200,
//             child: Text(
//               "Hello this is eslam from ITI" * 60,
//               textAlign: TextAlign.right,
//               style: TextStyle(
//                 fontSize: 24,
//                 decoration: TextDecoration.underline,
//                 backgroundColor: Colors.amber,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               maxLines: 5,
//             ),
//           ),

//           Container(
//             padding: EdgeInsets.all(30),
//             margin: EdgeInsets.all(20),
//             height: 250,
//             width: 250,
//             decoration: BoxDecoration(
//               color: Colors.blue,
//               border: Border.all(width: 2, color: Colors.black),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey,
//                   blurRadius: 10,
//                   offset: Offset(4, 4),
//                 ),
//               ],

//               borderRadius: BorderRadius.circular(10),

//               gradient: LinearGradient(colors: [Colors.blue, Colors.green]),
//             ),
//             child: Image.network(
//               "https://upload.wikimedia.org/wikipedia/commons/0/05/Cat.png",
//             ),
//           ),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               Icon(Icons.star, size: 50, color: Colors.amber),

//               Text("I am learning Flutter"),

//               Icon(Icons.star, size: 50, color: Colors.amber),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class RowTest extends StatelessWidget {
//   const RowTest({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Row In Flutter")),

//       body: Container(
//         color: Colors.green,
//         height: double.infinity,
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
        
//           mainAxisAlignment: MainAxisAlignment.center,
        
//           children: List.generate(
//             50,
//             (index) => Expanded(child: Icon(Icons.star_border, size: 50, color: Colors.amber)),
//           ),
//           //  [
//           //   // Icon(Icons.star, size: 50,color: Colors.amber,),
//           //   // Icon(Icons.star, size: 50,color: Colors.amber,),
//           //   // Icon(Icons.star, size: 50,color: Colors.amber,),
//           //   // Icon(Icons.star, size: 50,color: Colors.amber,),
//           //   // Icon(Icons.star_border, size: 50,color: Colors.amber,),
//           //
//           // ],
//         ),
//       ),
//     );
//   }
// }





