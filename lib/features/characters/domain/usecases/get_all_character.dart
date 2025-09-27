import 'package:harry_potter/features/characters/domain/entities/character_entity.dart';
import 'package:harry_potter/features/characters/domain/repositories/repository_character.dart';

class GetAllCharacter {
  final CharacterRepository repositoryCharacter;
  GetAllCharacter({required this.repositoryCharacter});

  Future<List<Character>> call() async {
    return await repositoryCharacter.getAllCharacters();
  }
}
