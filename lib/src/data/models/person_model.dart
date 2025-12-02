import '../../domain/entities/person_entity.dart';

class PersonModel extends PersonEntity {
  PersonModel({
    required super.id,
    required super.name,
    required super.gender,
    required super.age,
    required super.eyeColor,
    required super.hairColor,
  });

  factory PersonModel.fromJson(Map<String, dynamic> json) => PersonModel(
        id: json['id'],
        name: json['name'],
        gender: json['gender'],
        age: json['age'],
        eyeColor: json['eye_color'],
        hairColor: json['hair_color'],
      );
}
