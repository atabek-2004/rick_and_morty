import 'package:rick_and_morty/src/core/containers/dependencies_container.dart';
import 'package:rick_and_morty/src/core/containers/repository_container.dart';
import 'package:rick_and_morty/src/core/database/app_database.dart';
import 'package:rick_and_morty/src/core/rest_client/rest_client.dart';

abstract final class CompositionRoot {
  static Future<RepositoryContainer> compose() async {
    final restClient = RestClient(
      baseUrl: 'https://rickandmortyapi.com/api',
    );

    final database = AppDatabase();

    final dependencies = DependenciesContainer(
      restClient: restClient,
      database: database,
    );

    return RepositoryContainer(dependencies: dependencies);
  }
}
