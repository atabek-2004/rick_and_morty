import 'package:rick_and_morty/src/feature/characters/model/character.dart';
import 'package:rick_and_morty/src/feature/favorites/data/favorites_local_ds.dart';

class FavoritesRepository {
  const FavoritesRepository({required FavoritesLocalDs localDs})
      : _localDs = localDs;

  final FavoritesLocalDs _localDs;

  Future<List<Character>> getFavorites() => _localDs.getFavorites();

  Stream<List<Character>> watchFavorites() => _localDs.watchFavorites();

  Future<void> addFavorite(Character character) =>
      _localDs.addFavorite(character);

  Future<void> removeFavorite(int id) => _localDs.removeFavorite(id);

  Future<bool> isFavorite(int id) => _localDs.isFavorite(id);
}
