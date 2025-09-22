import 'package:app/day_3/local_service.dart';
import 'package:app/day_3/person_model.dart';
import 'package:flutter/material.dart';

class Display extends StatelessWidget {
  const Display({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Info")),

      body: FutureBuilder(
        future: LocalService().loadPerson(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            PersonModel personModel = snapshot.data as PersonModel;

            return Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Card(
                  elevation: 4.0,
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(personModel.image),
                          radius: 50,
                        ),

                        SizedBox(height: 10),

                        Text(
                          personModel.name,
                          style: TextStyle(
                            fontFamily: 'Suse',
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          personModel.address,
                          style: TextStyle(
                            fontFamily: 'Suse',
                            fontSize: 18,

                            // fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          "${personModel.age}",
                          style: TextStyle(
                            fontFamily: 'Suse',
                            fontSize: 18,

                            // fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          personModel.description,
                          style: TextStyle(
                            fontFamily: 'Suse',
                            fontSize: 16,
                            fontStyle: FontStyle.italic,

                            // fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
