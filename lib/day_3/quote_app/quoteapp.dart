import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class Quoteapp extends StatefulWidget {
  const Quoteapp({super.key});

  @override
  State<Quoteapp> createState() => _QuoteappState();
}

class _QuoteappState extends State<Quoteapp> {
  List quotes = [];
  int currentIndex = 0;
  bool useOnline = false;
  String onlineImage =
      'https://upload.wikimedia.org/wikipedia/commons/0/05/Cat.png';

  @override
  void initState() {
    super.initState();
    // load local Quotes
    loadLocalQuotes();
  }

  Future<void> loadLocalQuotes() async {
    final String response = await rootBundle.loadString(
      'assets/data/quote.json',
    );
    final data = json.decode(response);
    setState(() {
      quotes = data;
    });
  }

  void nextQuote() async {
    if (quotes.isEmpty) return;
    setState(() {
      currentIndex = (currentIndex + 1) % quotes.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuote = quotes.isNotEmpty ? quotes[currentIndex] : null;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/Cat.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child:
              quotes.isEmpty
                  ? CircularProgressIndicator()
                  : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: CachedNetworkImage(
                          imageUrl: onlineImage,
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                          placeholder:
                              (context, url) => CircularProgressIndicator(),
                          errorWidget:
                              (context, url, error) => Icon(Icons.error),
                        ),
                      ),

                      SizedBox(height: 20),

                      Text(
                        currentQuote['text'] ?? currentQuote['quote'],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.aBeeZee(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10,),

                      Text("- ${currentQuote['author'] ?? 'Unknown'}", style: TextStyle(
                        fontFamily: 'Suse',
                        fontSize: 16,
                        color: Colors.white70
                      ),),

                      SizedBox(height: 30,),

                      ElevatedButton(onPressed: nextQuote, child: Text("Next Quote"))
                    ],
                  ),
        ),
      ),
    );
  }
}
