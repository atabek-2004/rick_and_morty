import 'package:rick_and_morty/src/feature/characters/data/characters_local_ds.dart';
import 'package:rick_and_morty/src/feature/characters/data/characters_remote_ds.dart';
import 'package:rick_and_morty/src/feature/characters/model/characters_page.dart';

class CharactersRepository {
  const CharactersRepository({
    required CharactersRemoteDs remoteDs,
    required CharactersLocalDs localDs,
  })  : _remoteDs = remoteDs,
        _localDs = localDs;

  final CharactersRemoteDs _remoteDs;
  final CharactersLocalDs _localDs;

  Future<CharactersPage> getCharacters({int page = 1}) async {
    try {
      final result = await _remoteDs.fetchCharacters(page: page);
      await _localDs.cacheCharacters(page, result.characters);
      await _localDs.cacheTotalPages(result.totalPages);
      return result;
    } catch (_) {
      final cached = await _localDs.getCachedCharacters(page);
      final totalPages = await _localDs.getCachedTotalPages();
      if (cached != null && cached.isNotEmpty) {
        return CharactersPage(
          characters: cached,
          nextPage: page < (totalPages ?? 1) ? page + 1 : null,
          totalPages: totalPages ?? 1,
        );
      }
      rethrow;
    }
  }
}
