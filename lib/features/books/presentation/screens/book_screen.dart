import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:harry_potter/core/injection/injection.dart';
import 'package:harry_potter/features/books/domain/usecases/get_books.dart';
import 'package:harry_potter/features/books/presentation/cubit/book_cubit.dart';
import 'package:harry_potter/features/books/presentation/cubit/book_state.dart';
import 'package:harry_potter/features/books/presentation/widgets/book_item.dart';

class BookScreen extends StatelessWidget {
  const BookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookCubit(getBooks: sl<GetBooks>())..fetchBooks(),

      child: Scaffold(
        body: BlocConsumer<BookCubit, BookState>(
          builder: (context, state) {
            if (state is LoadingBookState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is LoadedBookState) {
              return RefreshIndicator(
                onRefresh: () => context.read<BookCubit>().fetchBooks(),
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 16),
                  itemCount: state.books.length,
                  itemBuilder: (context, index) {
                    final book = state.books[index];
                    return BookItem(book: book);
                  },
                ),
              );
            } else if (state is ErrorBookState) {
              return Center(child: Text(state.message));
            } else {
              return const SizedBox.shrink();
            }
          },
          listener: (context, state) {
            if (state is ErrorBookState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
        ),
      ),
    );
  }
}
