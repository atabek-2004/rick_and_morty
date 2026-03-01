import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/src/feature/characters/presentation/pages/characters_page.dart';
import 'package:rick_and_morty/src/feature/favorites/presentation/pages/favorites_page.dart';
import 'package:rick_and_morty/src/feature/settings/bloc/settings_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    CharactersPage(),
    FavoritesPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<SettingsCubit>().state;
    final isDark = themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 2) {
            context.read<SettingsCubit>().toggleTheme();
            return;
          }
          setState(() => _selectedIndex = index);
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            activeIcon: Icon(Icons.people),
            label: 'Characters',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.star_border),
            activeIcon: Icon(Icons.star),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
            activeIcon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            label: isDark ? 'Light' : 'Dark',
          ),
        ],
      ),
    );
  }
}
