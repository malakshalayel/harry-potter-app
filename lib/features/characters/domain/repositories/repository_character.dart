import 'package:harry_potter/features/characters/domain/entities/character_entity.dart';

abstract class CharacterRepository {
  Future<List<Character>> getAllCharacters();
}
