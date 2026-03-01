import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/src/feature/characters/bloc/characters_state.dart';
import 'package:rick_and_morty/src/feature/characters/data/characters_repository.dart';
import 'package:rick_and_morty/src/feature/characters/model/character.dart';

class CharactersCubit extends Cubit<CharactersState> {
  CharactersCubit({required CharactersRepository repository})
      : _repository = repository,
        super(const CharactersInitial());

  final CharactersRepository _repository;

  int _currentPage = 1;
  bool _isFetching = false;
  final List<Character> _characters = [];

  Future<void> loadCharacters() async {
    if (_isFetching) return;
    _isFetching = true;
    _currentPage = 1;
    _characters.clear();

    emit(const CharactersLoading(characters: []));

    try {
      final page = await _repository.getCharacters(page: 1);
      _characters.addAll(page.characters);
      emit(CharactersLoaded(
        characters: List.unmodifiable(_characters),
        currentPage: 1,
        hasMore: page.nextPage != null,
      ));
    } catch (e) {
      emit(CharactersError(message: e.toString(), characters: const []));
    } finally {
      _isFetching = false;
    }
  }

  Future<void> loadNextPage() async {
    final current = state;
    if (current is! CharactersLoaded || !current.hasMore || _isFetching) return;

    _isFetching = true;
    final nextPage = _currentPage + 1;

    emit(CharactersLoading(characters: List.unmodifiable(_characters)));

    try {
      final page = await _repository.getCharacters(page: nextPage);
      _currentPage = nextPage;
      _characters.addAll(page.characters);
      emit(CharactersLoaded(
        characters: List.unmodifiable(_characters),
        currentPage: nextPage,
        hasMore: page.nextPage != null,
      ));
    } catch (e) {
      emit(CharactersError(
        message: e.toString(),
        characters: List.unmodifiable(_characters),
      ));
    } finally {
      _isFetching = false;
    }
  }
}
