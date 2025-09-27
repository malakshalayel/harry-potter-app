import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:harry_potter/features/books/domain/usecases/get_books.dart';
import 'package:harry_potter/features/books/presentation/cubit/book_state.dart';

class BookCubit extends Cubit<BookState> {
  BookCubit({required GetBooks getBooks}) : _getBooks = getBooks , super(InitialBookState());
  final GetBooks _getBooks;

  Future<void> fetchBooks() async {
    try {
      emit(LoadingBookState());
      final books = await _getBooks();
      emit(LoadedBookState(books: books));
    } catch (e) {
      emit(ErrorBookState(message: e.toString()));
    }
  }
}
