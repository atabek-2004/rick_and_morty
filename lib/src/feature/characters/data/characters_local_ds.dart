import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rick_and_morty/src/feature/characters/model/character.dart';

class CharactersLocalDs {
  static const String _cacheKey = 'cached_characters_page_';
  static const String _totalPagesKey = 'cached_total_pages';

  Future<void> cacheCharacters(int page, List<Character> characters) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      characters.map((c) => _characterToJson(c)).toList(),
    );
    await prefs.setString('$_cacheKey$page', encoded);
  }

  Future<List<Character>?> getCachedCharacters(int page) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = prefs.getString('$_cacheKey$page');
    if (encoded == null) return null;
    final list = jsonDecode(encoded) as List<dynamic>;
    return list
        .map((e) => Character.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> cacheTotalPages(int totalPages) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_totalPagesKey, totalPages);
  }

  Future<int?> getCachedTotalPages() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_totalPagesKey);
  }

  Map<String, dynamic> _characterToJson(Character c) => {
        'id': c.id,
        'name': c.name,
        'status': c.status,
        'species': c.species,
        'gender': c.gender,
        'image': c.imageUrl,
        'location': {'name': c.locationName},
      };
}
