import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/src/core/presentation/widgets/character_card.dart';
import 'package:rick_and_morty/src/feature/characters/bloc/characters_cubit.dart';
import 'package:rick_and_morty/src/feature/characters/bloc/characters_state.dart';
import 'package:rick_and_morty/src/feature/characters/model/character.dart';
import 'package:rick_and_morty/src/feature/favorites/bloc/favorites_cubit.dart';
import 'package:rick_and_morty/src/feature/favorites/bloc/favorites_state.dart';

class CharactersPage extends StatefulWidget {
  const CharactersPage({super.key});

  @override
  State<CharactersPage> createState() => _CharactersPageState();
}

class _CharactersPageState extends State<CharactersPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<CharactersCubit>().loadCharacters();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<CharactersCubit>().loadNextPage();
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rick & Morty'),
      ),
      body: BlocBuilder<CharactersCubit, CharactersState>(
        builder: (context, state) {
          final characters = switch (state) {
            CharactersLoaded(:final characters) => characters,
            CharactersLoading(:final characters) => characters,
            CharactersError(:final characters) => characters,
            _ => <Character>[],
          };

          if (state is CharactersInitial ||
              (state is CharactersLoading && characters.isEmpty)) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CharactersError && characters.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(
                    'Failed to load characters',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () =>
                        context.read<CharactersCubit>().loadCharacters(),
                    child: const Text('Try again'),
                  ),
                ],
              ),
            );
          }

          return BlocBuilder<FavoritesCubit, FavoritesState>(
            builder: (context, favState) {
              final favoriteIds = favState is FavoritesLoaded
                  ? favState.favorites.map((f) => f.id).toSet()
                  : <int>{};

              return ListView.separated(
                controller: _scrollController,
                padding: const EdgeInsets.all(12),
                itemCount: characters.length + _bottomIndicator(state),
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  if (index >= characters.length) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  final character = characters[index];
                  return CharacterCard(
                    character: character,
                    isFavorite: favoriteIds.contains(character.id),
                    onFavoriteTap: () {
                      final favCubit = context.read<FavoritesCubit>();
                      if (favoriteIds.contains(character.id)) {
                        favCubit.removeFavorite(character.id);
                      } else {
                        favCubit.addFavorite(character);
                      }
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  int _bottomIndicator(CharactersState state) {
    if (state is CharactersLoading) return 1;
    if (state is CharactersLoaded && state.hasMore) return 0;
    return 0;
  }
}
