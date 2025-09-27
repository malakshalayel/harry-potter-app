import 'package:harry_potter/core/constants/api_constanet.dart';
import 'package:harry_potter/core/network/api_endpoints.dart';
import 'package:harry_potter/core/network/http_client.dart';
import 'package:harry_potter/features/books/data/models/book_model.dart';

abstract class RemoteDataSourcsBook {
  Future<List<BookModel>> getBooks();
}

class RemoteDataSourcsBookImpl implements RemoteDataSourcsBook {
  final ApiClient apiClient;
  RemoteDataSourcsBookImpl(this.apiClient);

  Future<List<BookModel>> getBooks() async {
    final response = await apiClient.get(EndPoints.books);
    final List<dynamic> booksData = response;
    return booksData.map((e) => BookModel.fromJson(e)).toList();
  }
}
