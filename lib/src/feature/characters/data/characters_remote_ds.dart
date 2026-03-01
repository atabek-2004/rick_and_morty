import 'package:rick_and_morty/src/core/rest_client/rest_client.dart';
import 'package:rick_and_morty/src/feature/characters/model/characters_page.dart';

class CharactersRemoteDs {
  const CharactersRemoteDs({required RestClient restClient})
      : _restClient = restClient;

  final RestClient _restClient;

  Future<CharactersPage> fetchCharacters({int page = 1}) async {
    final data = await _restClient.get(
      '/character',
      queryParameters: {'page': page},
    );
    return CharactersPage.fromJson(data);
  }
}
