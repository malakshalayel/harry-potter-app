import 'package:harry_potter/features/characters/domain/entities/character_entity.dart';

class CharacterModel { 
  final String fullName;
  final String nickname;
  final String hogwartsHouse;
  final String interpretedBy;
  final List<String> children;
  final String image;
  final String birthdate;
  final int index;

  CharacterModel({
    required this.fullName,
    required this.nickname,
    required this.hogwartsHouse,
    required this.interpretedBy,
    required this.children,
    required this.image,
    required this.birthdate,
    required this.index,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      fullName: json['fullName'] ?? '',
      nickname: json['nickname'] ?? '',
      hogwartsHouse: json['hogwartsHouse'] ?? '',
      interpretedBy: json['interpretedBy'] ?? '',
      children: List<String>.from(json['children'] ?? []),
      image: json['image'] ?? '',
      birthdate: json['birthdate'] ?? '',
      index: json['index'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'nickname': nickname,
      'hogwartsHouse': hogwartsHouse,
      'interpretedBy': interpretedBy,
      'children': children,
      'image': image,
      'birthdate': birthdate,
      'index': index,
    };
  }

  factory CharacterModel.fromEntity(Character character) {
    return CharacterModel(
      fullName: character.fullName,
      nickname: character.nickname,
      hogwartsHouse: character.hogwartsHouse,
      interpretedBy: character.interpretedBy,
      children: character.children,
      image: character.image,
      birthdate: character.birthdate,
      index: character.index,
    );
  }
  Character toEntity() {
    return Character(
      fullName: fullName,
      nickname: nickname,
      hogwartsHouse: hogwartsHouse,
      interpretedBy: interpretedBy,
      children: children,
      image: image,
      birthdate: birthdate,
      index: index,
    );
  }
}
/**{
    "fullName": "Harry James Potter",
    "nickname": "Harry",
    "hogwartsHouse": "Gryffindor",
    "interpretedBy": "Daniel Radcliffe",
    "children": [
      "James Sirius Potter",
      "Albus Severus Potter",
      "Lily Luna Potter"
    ],
    "image": "https://raw.githubusercontent.com/fedeperin/potterapi/main/public/images/characters/harry_potter.png",
    "birthdate": "Jul 31, 1980",
    "index": 0
  }, */