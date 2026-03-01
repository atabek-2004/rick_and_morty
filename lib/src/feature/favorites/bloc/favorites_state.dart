import 'package:equatable/equatable.dart';
import 'package:rick_and_morty/src/feature/characters/model/character.dart';

enum FavoritesSortOrder { byName, byStatus }

sealed class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

final class FavoritesInitial extends FavoritesState {
  const FavoritesInitial();
}

final class FavoritesLoading extends FavoritesState {
  const FavoritesLoading();
}

final class FavoritesLoaded extends FavoritesState {
  const FavoritesLoaded({
    required this.favorites,
    required this.sortOrder,
  });

  final List<Character> favorites;
  final FavoritesSortOrder sortOrder;

  @override
  List<Object?> get props => [favorites, sortOrder];
}

final class FavoritesError extends FavoritesState {
  const FavoritesError({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
