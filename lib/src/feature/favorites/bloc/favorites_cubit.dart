import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/src/feature/characters/model/character.dart';
import 'package:rick_and_morty/src/feature/favorites/bloc/favorites_state.dart';
import 'package:rick_and_morty/src/feature/favorites/data/favorites_repository.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit({required FavoritesRepository repository})
      : _repository = repository,
        super(const FavoritesInitial());

  final FavoritesRepository _repository;
  StreamSubscription<List<Character>>? _subscription;
  FavoritesSortOrder _sortOrder = FavoritesSortOrder.byName;

  void watchFavorites() {
    _subscription?.cancel();
    _subscription = _repository.watchFavorites().listen(
      (favorites) {
        final sorted = _sort(favorites, _sortOrder);
        emit(FavoritesLoaded(favorites: sorted, sortOrder: _sortOrder));
      },
      onError: (Object e) => emit(FavoritesError(message: e.toString())),
    );
  }

  Future<void> addFavorite(Character character) async {
    try {
      await _repository.addFavorite(character);
    } catch (e) {
      emit(FavoritesError(message: e.toString()));
    }
  }

  Future<void> removeFavorite(int id) async {
    try {
      await _repository.removeFavorite(id);
    } catch (e) {
      emit(FavoritesError(message: e.toString()));
    }
  }

  Future<bool> isFavorite(int id) => _repository.isFavorite(id);

  void setSortOrder(FavoritesSortOrder order) {
    _sortOrder = order;
    final current = state;
    if (current is FavoritesLoaded) {
      final sorted = _sort(current.favorites, order);
      emit(FavoritesLoaded(favorites: sorted, sortOrder: order));
    }
  }

  List<Character> _sort(List<Character> list, FavoritesSortOrder order) {
    final copy = List<Character>.from(list);
    switch (order) {
      case FavoritesSortOrder.byName:
        copy.sort((a, b) => a.name.compareTo(b.name));
      case FavoritesSortOrder.byStatus:
        copy.sort((a, b) => a.status.compareTo(b.status));
    }
    return copy;
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
