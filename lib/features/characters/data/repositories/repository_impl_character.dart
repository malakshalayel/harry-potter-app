import 'package:harry_potter/features/characters/data/data_sources/remote_data_source_character.dart';
import 'package:harry_potter/features/characters/data/models/character_model.dart';
import 'package:harry_potter/features/characters/domain/entities/character_entity.dart';
import 'package:harry_potter/features/characters/domain/repositories/repository_character.dart';

class RepositoryImplCharacter implements CharacterRepository {
  RemoteDataSourceCharacter remoteDataSourceCharacter;
  RepositoryImplCharacter({required this.remoteDataSourceCharacter});
  @override
  Future<List<Character>> getAllCharacters() async {
    try {
      final charactersModel = await remoteDataSourceCharacter
          .getAllCharacters();
      return charactersModel.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Error fetching characters: $e');
    }
  }
}
