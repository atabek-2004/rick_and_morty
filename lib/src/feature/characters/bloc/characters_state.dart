import 'package:equatable/equatable.dart';
import 'package:rick_and_morty/src/feature/characters/model/character.dart';

sealed class CharactersState extends Equatable {
  const CharactersState();

  @override
  List<Object?> get props => [];
}

final class CharactersInitial extends CharactersState {
  const CharactersInitial();
}

final class CharactersLoading extends CharactersState {
  const CharactersLoading({required this.characters});

  final List<Character> characters;

  @override
  List<Object?> get props => [characters];
}

final class CharactersLoaded extends CharactersState {
  const CharactersLoaded({
    required this.characters,
    required this.currentPage,
    required this.hasMore,
  });

  final List<Character> characters;
  final int currentPage;
  final bool hasMore;

  @override
  List<Object?> get props => [characters, currentPage, hasMore];
}

final class CharactersError extends CharactersState {
  const CharactersError({
    required this.message,
    required this.characters,
  });

  final String message;
  final List<Character> characters;

  @override
  List<Object?> get props => [message, characters];
}
