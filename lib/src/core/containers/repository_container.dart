import 'package:rick_and_morty/src/feature/characters/data/characters_remote_ds.dart';
import 'package:rick_and_morty/src/feature/characters/data/characters_repository.dart';
import 'package:rick_and_morty/src/feature/characters/data/characters_local_ds.dart';
import 'package:rick_and_morty/src/feature/favorites/data/favorites_local_ds.dart';
import 'package:rick_and_morty/src/feature/favorites/data/favorites_repository.dart';
import 'package:rick_and_morty/src/core/containers/dependencies_container.dart';

class RepositoryContainer {
  RepositoryContainer({required DependenciesContainer dependencies})
      : charactersRepository = CharactersRepository(
          remoteDs: CharactersRemoteDs(restClient: dependencies.restClient),
          localDs: CharactersLocalDs(),
        ),
        favoritesRepository = FavoritesRepository(
          localDs: FavoritesLocalDs(database: dependencies.database),
        );

  final CharactersRepository charactersRepository;
  final FavoritesRepository favoritesRepository;
}
