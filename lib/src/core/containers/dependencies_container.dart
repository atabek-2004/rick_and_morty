import 'package:rick_and_morty/src/core/database/app_database.dart';
import 'package:rick_and_morty/src/core/rest_client/rest_client.dart';

class DependenciesContainer {
  DependenciesContainer({
    required this.restClient,
    required this.database,
  });

  final RestClient restClient;
  final AppDatabase database;
}
