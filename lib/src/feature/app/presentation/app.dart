import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/src/core/containers/repository_container.dart';
import 'package:rick_and_morty/src/core/presentation/scopes/repository_scope.dart';
import 'package:rick_and_morty/src/core/theme/app_theme.dart';
import 'package:rick_and_morty/src/feature/app/presentation/home_screen.dart';
import 'package:rick_and_morty/src/feature/characters/bloc/characters_cubit.dart';
import 'package:rick_and_morty/src/feature/favorites/bloc/favorites_cubit.dart';
import 'package:rick_and_morty/src/feature/settings/bloc/settings_cubit.dart';

class App extends StatelessWidget {
  const App({super.key, required this.repositories});

  final RepositoryContainer repositories;

  @override
  Widget build(BuildContext context) {
    return RepositoryScope(
      repositories: repositories,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => SettingsCubit()..loadTheme()),
          BlocProvider(
            create: (_) => CharactersCubit(
              repository: repositories.charactersRepository,
            ),
          ),
          BlocProvider(
            create: (_) => FavoritesCubit(
              repository: repositories.favoritesRepository,
            )..watchFavorites(),
          ),
        ],
        child: BlocBuilder<SettingsCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp(
              title: 'Rick & Morty',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              themeMode: themeMode,
              home: const HomeScreen(),
            );
          },
        ),
      ),
    );
  }
}
