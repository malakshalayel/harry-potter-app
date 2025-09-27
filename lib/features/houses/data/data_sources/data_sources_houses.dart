import 'package:harry_potter/core/network/api_endpoints.dart';
import 'package:harry_potter/core/network/http_client.dart';
import 'package:harry_potter/features/houses/data/models/house_model.dart';

abstract class DataSourcesHouse {
  Future<List<HouseModel>> getAllHouse();
}

class DataSourcesHouseImpl implements DataSourcesHouse {
  ApiClient apiClient;
  DataSourcesHouseImpl({required this.apiClient});
  @override
  Future<List<HouseModel>> getAllHouse() async {
    final response = await apiClient.get(EndPoints.houses);
    List<dynamic> houses = response;
    return houses.map((json) => HouseModel.fromJson((json))).toList();
  }
}
