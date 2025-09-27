import 'package:harry_potter/core/network/api_endpoints.dart';
import 'package:harry_potter/core/network/http_client.dart';
import 'package:harry_potter/features/characters/data/models/character_model.dart';
import 'package:harry_potter/features/characters/domain/entities/character_entity.dart';

abstract class RemoteDataSourceCharacter {
  Future<List<CharacterModel>> getAllCharacters();
}

class RemoteDataSourceCharacterImpl implements RemoteDataSourceCharacter {
  ApiClient apiClient;
  RemoteDataSourceCharacterImpl({required this.apiClient});

  @override
  Future<List<CharacterModel>> getAllCharacters() async {
    final characters = await apiClient.get(EndPoints.characters);
    final List<dynamic> charactersData = characters;
    return charactersData.map((e) => CharacterModel.fromJson(e)).toList();
  }
}
