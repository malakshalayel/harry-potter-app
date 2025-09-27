import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:harry_potter/core/injection/injection.dart';
import 'package:harry_potter/features/books/presentation/cubit/book_cubit.dart';
import 'package:harry_potter/features/characters/domain/repositories/repository_character.dart';
import 'package:harry_potter/features/characters/domain/usecases/get_all_character.dart';
import 'package:harry_potter/features/characters/presentation/cubit/character_cubit.dart';
import 'package:harry_potter/features/characters/presentation/cubit/character_state.dart';
import 'package:harry_potter/features/characters/presentation/widgets/character_item.dart';

class CharacterScreen extends StatelessWidget {
  const CharacterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CharacterCubit(getAllCharacter: sl<GetAllCharacter>())
            ..fetchCharacters(),
      child: Scaffold(
        body: BlocConsumer<CharacterCubit, CharacterState>(
          builder: (context, state) {
            if (state is CharacterLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CharacterLoadedState) {
              return RefreshIndicator(
                onRefresh: () =>
                    context.read<CharacterCubit>().fetchCharacters(),
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 16),
                  itemCount: state.characters.length,
                  itemBuilder: (context, index) {
                    final character = state.characters[index];
                    return CharacterItem(character: character);
                  },
                ),
              );
            } else if (state is CharacterErrorState) {
              return Center(child: Text(state.message));
            } else {
              return const SizedBox.shrink();
            }
          },
          listener: (context, state) {
            if (state is CharacterErrorState) {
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
