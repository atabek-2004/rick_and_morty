import 'package:equatable/equatable.dart';

class Character extends Equatable {
  const Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.imageUrl,
    required this.locationName,
  });

  final int id;
  final String name;
  final String status;
  final String species;
  final String gender;
  final String imageUrl;
  final String locationName;

  factory Character.fromJson(Map<String, dynamic> json) => Character(
        id: json['id'] as int,
        name: json['name'] as String,
        status: json['status'] as String,
        species: json['species'] as String,
        gender: json['gender'] as String,
        imageUrl: json['image'] as String,
        locationName: (json['location'] as Map<String, dynamic>)['name'] as String,
      );

  @override
  List<Object?> get props => [id, name, status, species, gender, imageUrl, locationName];
}
