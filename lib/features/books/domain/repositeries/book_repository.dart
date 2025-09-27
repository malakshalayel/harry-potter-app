import 'package:harry_potter/features/books/domain/entities/book_entity.dart';

abstract class BookRepository{
  Future<List<Book>> getBooks();
}