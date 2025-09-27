import 'package:harry_potter/features/houses/domain/entities/houes_entity.dart';

class HouseModel extends House {
  HouseModel({
    required super.animal,
    required super.colors,
    required super.emoji,
    required super.founder,
    required super.house,
    required super.index,
  });

  factory HouseModel.fromJson(Map<String, dynamic> json) {
    return HouseModel(
      animal: json['animal'],
      colors: json['color'],
      emoji: json['emoji'],
      founder: json['founder'],
      house: json['house'],
      index: json['index'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'animal': animal,
      'colors': colors,
      'emoji': emoji,
      'founder': founder,
      'house': house,
      'index': index,
    };
  }

  factory HouseModel.fromEntity(House house) {
    return HouseModel(
      animal: house.animal,
      colors: house.colors,
      emoji: house.emoji,
      founder: house.founder,
      house: house.house,
      index: house.index,
    );
  }
  House toEntity() {
    return House(
      animal: animal,
      colors: colors,
      emoji: emoji,
      founder: founder,
      house: house,
      index: index,
    );
  }
}
