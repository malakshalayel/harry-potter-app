import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:harry_potter/features/characters/domain/repositories/repository_character.dart';
import 'package:harry_potter/features/characters/domain/usecases/get_all_character.dart';
import 'package:harry_potter/features/characters/presentation/cubit/character_state.dart';
import 'package:harry_potter/features/houses/domain/usecases/get_all_houses.dart';
import 'package:harry_potter/features/houses/presentation/cubit/state_house.dart';

class HouseCubit extends Cubit<HouseState> {
  final GetAllHouses _getAllHouse;
  HouseCubit({required GetAllHouses getAllHouse})
    : _getAllHouse = getAllHouse,
      super(HouseInitialState());

  Future<void> fetchHouses() async {
    emit(HouseLoadingState());
    try {
      final houses = await _getAllHouse();
      emit(HouseLoadedState(houses));
    } catch (e) {
      emit(HouseErrorState(e.toString()));
    }
  }
}
