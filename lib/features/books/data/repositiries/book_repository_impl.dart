import 'package:harry_potter/features/books/data/data_sources/remote_data_sourcs_book.dart';
import 'package:harry_potter/features/books/data/models/book_model.dart';
import 'package:harry_potter/features/books/domain/entities/book_entity.dart';
import 'package:harry_potter/features/books/domain/repositeries/book_repository.dart';

class BookRepositoryImpl implements BookRepository {
  final RemoteDataSourcsBook remoteDataSourcsBook;
  BookRepositoryImpl({required this.remoteDataSourcsBook});
  @override
  Future<List<Book>> getBooks() async {
    try {
      final bookModel = await remoteDataSourcsBook.getBooks();
      return bookModel.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw e;
    }
  }
}
