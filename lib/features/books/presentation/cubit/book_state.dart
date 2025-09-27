import 'package:harry_potter/features/books/domain/entities/book_entity.dart';

class BookState {}

class InitialBookState extends BookState {}

class LoadingBookState extends BookState {}

class LoadedBookState extends BookState {
  final List<Book> books;
  LoadedBookState({required this.books});
}

class ErrorBookState extends BookState {
  final String message; 
  ErrorBookState({required this.message});
}
