import 'dart:convert';

import 'package:app/day_3/person_model.dart';
import 'package:flutter/services.dart';

class LocalService {
  
  Future<String> _loadPersonAsset() async {
    return await rootBundle.loadString('assets/data/info.json');
  }

  Future<PersonModel> loadPerson() async {
    String jsonString = await _loadPersonAsset();

    final jsonResponse = json.decode(jsonString);

    return PersonModel.fromJson(jsonResponse);
  }
}
