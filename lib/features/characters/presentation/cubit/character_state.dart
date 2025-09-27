import 'package:harry_potter/features/characters/domain/entities/character_entity.dart';

class CharacterState {} 
class CharacterInitialState extends CharacterState { }
class CharacterLoadingState extends CharacterState { }
class CharacterLoadedState extends CharacterState {
  final List<Character> characters;
  CharacterLoadedState(this.characters);
}
class CharacterErrorState extends CharacterState {
  final String message;
  CharacterErrorState(this.message);
}