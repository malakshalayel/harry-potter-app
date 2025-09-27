import 'package:harry_potter/features/houses/domain/entities/houes_entity.dart';

abstract class RepositoryHouses {
  Future<List<House>> getAllHouses();
}