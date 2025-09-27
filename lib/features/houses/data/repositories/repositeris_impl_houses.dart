import 'package:harry_potter/features/houses/data/data_sources/data_sources_houses.dart';
import 'package:harry_potter/features/houses/domain/entities/houes_entity.dart';
import 'package:harry_potter/features/houses/domain/repositories/repository_houes.dart';

class RepositerisImplHouses implements RepositoryHouses {
  final DataSourcesHouse dataSourcesHouse;
  RepositerisImplHouses({required this.dataSourcesHouse});
  @override
  Future<List<House>> getAllHouses() async {
    try {
      final houesModel = await dataSourcesHouse.getAllHouse();
      return houesModel.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw e;
    }
  }
}
