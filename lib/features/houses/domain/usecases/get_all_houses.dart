import 'package:harry_potter/features/houses/domain/entities/houes_entity.dart';
import 'package:harry_potter/features/houses/domain/repositories/repository_houes.dart';

class GetAllHouses {
  RepositoryHouses repositoryHoues;
  GetAllHouses({required this.repositoryHoues});

  Future<List<House>> call() async {
    return await repositoryHoues.getAllHouses();
  }
}
