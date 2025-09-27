import 'package:harry_potter/features/houses/domain/entities/houes_entity.dart';

class HouseState {} 
class HouseInitialState extends HouseState { }
class HouseLoadingState extends HouseState { }
class HouseLoadedState extends HouseState {
  final List<House> houses;
  HouseLoadedState(this.houses);
}
class HouseErrorState extends HouseState {
  final String message;
  HouseErrorState(this.message);
}