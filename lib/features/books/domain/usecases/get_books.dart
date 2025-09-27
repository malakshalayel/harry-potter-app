import 'package:harry_potter/features/books/domain/entities/book_entity.dart';
import 'package:harry_potter/features/books/domain/repositeries/book_repository.dart';

class GetBooks {
  final BookRepository bookRepository;
  GetBooks({required this.bookRepository});

  Future<List<Book>> call() async {
    return await bookRepository.getBooks();
  }
}
