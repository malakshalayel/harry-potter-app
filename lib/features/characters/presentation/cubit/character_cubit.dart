import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:harry_potter/features/characters/domain/repositories/repository_character.dart';
import 'package:harry_potter/features/characters/domain/usecases/get_all_character.dart';
import 'package:harry_potter/features/characters/presentation/cubit/character_state.dart';

class CharacterCubit extends Cubit<CharacterState> {
  final GetAllCharacter _getAllCharacter;
  CharacterCubit({required GetAllCharacter getAllCharacter})
    : _getAllCharacter = getAllCharacter,
      super(CharacterInitialState());

  Future<void> fetchCharacters() async {
    emit(CharacterLoadingState());
    try {
      final characters = await _getAllCharacter();
      emit(CharacterLoadedState(characters));
    } catch (e) {
      emit(CharacterErrorState(e.toString()));
    }
  }
}
