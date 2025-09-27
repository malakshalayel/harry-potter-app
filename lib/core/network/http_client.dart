import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:harry_potter/core/constants/api_constanet.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  static final ApiClient _instance = ApiClient.internal();
  factory ApiClient() => _instance;
  ApiClient.internal();

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future get(String endPoint, {Map<String, String>? queryParameters}) async {
    try {
      final uri = Uri.parse(ApiConstanet.baseUrl + endPoint);
      final finalUri = (queryParameters != null
          ? uri.replace(queryParameters: queryParameters)
          : uri);

      final response = await http
          .get(finalUri, headers: _headers)
          .timeout(ApiConstanet.connectTimout);

      return handleResponse(response);
    } on SocketException {
      return jsonEncode({'error': 'No Internet connection'});
    } on TimeoutException {
      return jsonEncode({'error': 'Time out'});
    } on HttpException {
      return jsonEncode({'error': 'Http Exception'});
    }
  }

  handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return jsonDecode(response.body);
      case 400:
        return {'error': 'Bad Request'};
      case 404:
        return {'error': 'Not Found'};
      case 500:
        return {'error': 'Internal Server Error'};
      default:
        return {'error': 'Unknown Error'};
    }
  }
}
