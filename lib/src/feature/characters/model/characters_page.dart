import 'package:rick_and_morty/src/feature/characters/model/character.dart';

class CharactersPage {
  const CharactersPage({
    required this.characters,
    required this.nextPage,
    required this.totalPages,
  });

  final List<Character> characters;
  final int? nextPage;
  final int totalPages;

  factory CharactersPage.fromJson(Map<String, dynamic> json) {
    final info = json['info'] as Map<String, dynamic>;
    final results = json['results'] as List<dynamic>;
    final nextUrl = info['next'] as String?;

    int? nextPage;
    if (nextUrl != null) {
      final uri = Uri.parse(nextUrl);
      nextPage = int.tryParse(uri.queryParameters['page'] ?? '');
    }

    return CharactersPage(
      characters: results
          .map((e) => Character.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextPage: nextPage,
      totalPages: info['pages'] as int,
    );
  }
}
