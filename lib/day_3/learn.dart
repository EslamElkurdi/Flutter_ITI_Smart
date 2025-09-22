// Assets in Flutter,
// Add Images in Flutter,
// Add Local Images in Flutter,
// Add Network Images in Flutter,
// Add Cached Images in Flutter,
// Add Local Fonts in Flutter,
// Add Google Fonts in Flutter,
// Add Local JSON in Flutter,
// Add Online JSON in Flutter.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AssetsDay extends StatelessWidget {
  const AssetsDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Assets",
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 20),
              Image.asset(
                'assets/images/Cat.png',
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              ),

              SizedBox(height: 10),

              CircleAvatar(
                backgroundImage: AssetImage('assets/images/Cat.png'),
                radius: 50,
              ),
              SizedBox(height: 10),
              Image.network(
                "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
                height: 150,
                width: 150,
              ),
              SizedBox(height: 10),
              Image(
                image: NetworkImage(
                  "https://upload.wikimedia.org/wikipedia/commons/a/a7/Student_m.png",
                ),
                height: 150,
                width: 150,
              ),

              SizedBox(height: 10),

              CachedNetworkImage(
                imageUrl:
                    'https://upload.wikimedia.org/wikipedia/commons/0/05/Cat.png',
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
                width: 150,
                height: 150,
              ),

              SizedBox(height: 10),

              Text(
                "I am using local font",
                style: TextStyle(
                  fontFamily: 'Suse',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              Text(
                "I am using Google font",
                style: GoogleFonts.abel(
                  color: Colors.blue,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
