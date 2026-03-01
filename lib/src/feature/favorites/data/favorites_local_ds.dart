import 'package:drift/drift.dart';
import 'package:rick_and_morty/src/core/database/app_database.dart';
import 'package:rick_and_morty/src/feature/characters/model/character.dart';

class FavoritesLocalDs {
  const FavoritesLocalDs({required AppDatabase database}) : _db = database;

  final AppDatabase _db;

  Future<List<Character>> getFavorites() async {
    final rows = await _db.select(_db.favoriteCharacters).get();
    return rows.map(_rowToCharacter).toList();
  }

  Stream<List<Character>> watchFavorites() {
    return (_db.select(_db.favoriteCharacters)).watch().map(
          (rows) => rows.map(_rowToCharacter).toList(),
        );
  }

  Future<void> addFavorite(Character character) async {
    await _db.into(_db.favoriteCharacters).insertOnConflictUpdate(
          FavoriteCharactersCompanion.insert(
            id: Value(character.id),
            name: character.name,
            status: character.status,
            species: character.species,
            gender: character.gender,
            imageUrl: character.imageUrl,
            locationName: character.locationName,
            addedAt: DateTime.now().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> removeFavorite(int id) async {
    await (_db.delete(_db.favoriteCharacters)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  Future<bool> isFavorite(int id) async {
    final row = await (_db.select(_db.favoriteCharacters)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row != null;
  }

  Character _rowToCharacter(FavoriteCharacter row) => Character(
        id: row.id,
        name: row.name,
        status: row.status,
        species: row.species,
        gender: row.gender,
        imageUrl: row.imageUrl,
        locationName: row.locationName,
      );
}
