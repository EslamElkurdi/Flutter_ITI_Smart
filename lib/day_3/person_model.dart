class PersonModel {
  final String name;
  final String address;
  final int age;
  final String image;
  final String description;

  PersonModel({
    required this.name,
    required this.address,
    required this.age,
    required this.image,
    required this.description,
  });

  factory PersonModel.fromJson(Map<String, dynamic> json) {
    return PersonModel(
      name: json['name'],
      address: json['address'],
      age: json['age'],
      image: json['image'],
      description: json['description'],
    );
  }
}
