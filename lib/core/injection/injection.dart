import 'package:get_it/get_it.dart';
import 'package:harry_potter/core/network/http_client.dart';
import 'package:harry_potter/features/books/data/data_sources/remote_data_sourcs_book.dart';
import 'package:harry_potter/features/books/data/repositiries/book_repository_impl.dart';
import 'package:harry_potter/features/books/domain/repositeries/book_repository.dart';
import 'package:harry_potter/features/books/domain/usecases/get_books.dart';
import 'package:harry_potter/features/books/presentation/cubit/book_cubit.dart';
import 'package:harry_potter/features/characters/data/data_sources/remote_data_source_character.dart';
import 'package:harry_potter/features/characters/data/repositories/repository_impl_character.dart';
import 'package:harry_potter/features/characters/domain/repositories/repository_character.dart';
import 'package:harry_potter/features/characters/domain/usecases/get_all_character.dart';
import 'package:harry_potter/features/characters/presentation/cubit/character_cubit.dart';

GetIt sl = GetIt.instance;

void setupDependencyInjection() {
  //network
  sl.registerLazySingleton<ApiClient>(() {
    return ApiClient();
  });

  //Data Sources
  sl.registerLazySingleton<RemoteDataSourcsBook>(() {
    return RemoteDataSourcsBookImpl(sl<ApiClient>());
  });
  sl.registerLazySingleton<RemoteDataSourceCharacter>(() {
    return RemoteDataSourceCharacterImpl(apiClient: sl<ApiClient>());
  });

  //repository
  sl.registerLazySingleton<BookRepository>(() {
    return BookRepositoryImpl(remoteDataSourcsBook: sl<RemoteDataSourcsBook>());
  });
  sl.registerLazySingleton<CharacterRepository>(() {
    return RepositoryImplCharacter(
      remoteDataSourceCharacter: sl<RemoteDataSourceCharacter>(),
    );
  });
  //use case
  sl.registerLazySingleton<GetBooks>(() {
    return GetBooks(bookRepository: sl<BookRepository>());
  });
  sl.registerLazySingleton<GetAllCharacter>(() {
    return GetAllCharacter(repositoryCharacter: sl<CharacterRepository>());
  });

  //cubit
  sl.registerFactory<BookCubit>(() {
    return BookCubit(getBooks: sl<GetBooks>());
  });
  sl.registerFactory<CharacterCubit>(() {
    return CharacterCubit(getAllCharacter: sl<GetAllCharacter>());
  });
  // Features - Books
  // Bloc / Cubit
  // Use cases
  // Repository
  // Data sources
}
