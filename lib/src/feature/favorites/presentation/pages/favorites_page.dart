import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/src/core/presentation/widgets/character_card.dart';
import 'package:rick_and_morty/src/feature/favorites/bloc/favorites_cubit.dart';
import 'package:rick_and_morty/src/feature/favorites/bloc/favorites_state.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    context.read<FavoritesCubit>().watchFavorites();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        actions: [
          BlocBuilder<FavoritesCubit, FavoritesState>(
            builder: (context, state) {
              if (state is! FavoritesLoaded || state.favorites.isEmpty) {
                return const SizedBox.shrink();
              }
              return PopupMenuButton<FavoritesSortOrder>(
                icon: const Icon(Icons.sort),
                tooltip: 'Sort',
                onSelected: context.read<FavoritesCubit>().setSortOrder,
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: FavoritesSortOrder.byName,
                    child: Text('Sort by name'),
                  ),
                  PopupMenuItem(
                    value: FavoritesSortOrder.byStatus,
                    child: Text('Sort by status'),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesInitial || state is FavoritesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FavoritesError) {
            return Center(child: Text(state.message));
          }

          if (state is FavoritesLoaded && state.favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.star_border,
                    size: 80,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No favorites yet',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the star on any character to add them',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                  ),
                ],
              ),
            );
          }

          final favorites = (state as FavoritesLoaded).favorites;

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: favorites.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final character = favorites[index];
              return Dismissible(
                key: ValueKey(character.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) {
                  context.read<FavoritesCubit>().removeFavorite(character.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${character.name} removed from favorites'),
                      action: SnackBarAction(
                        label: 'Undo',
                        onPressed: () =>
                            context.read<FavoritesCubit>().addFavorite(character),
                      ),
                    ),
                  );
                },
                child: CharacterCard(
                  character: character,
                  isFavorite: true,
                  onFavoriteTap: () =>
                      context.read<FavoritesCubit>().removeFavorite(character.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
