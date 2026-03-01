# Rick & Morty Characters App

A Flutter mobile application that displays characters from the Rick and Morty TV series, supports adding characters to favorites, and works offline via local caching.

## Features

- **Character list** with pagination (infinite scroll)
- **Favorites** with persistent storage (Drift/SQLite)
- **Offline support** — characters cached in SharedPreferences
- **Dark / Light theme** toggle via BottomNavigationBar
- **Animated star button** when adding/removing favorites
- **Swipe to dismiss** on the favorites screen
- **Sort favorites** by name or status

## Architecture

The project follows a layered architecture inspired by clean architecture principles:

```
lib/
├── main.dart
└── src/
    ├── core/
    │   ├── containers/           # DI containers (Dependencies, Repository)
    │   ├── database/             # Drift (SQLite) database definition
    │   ├── presentation/
    │   │   ├── scopes/           # InheritedWidget DI scopes
    │   │   └── widgets/          # Shared UI widgets (CharacterCard)
    │   ├── rest_client/          # Dio-based REST client
    │   └── theme/                # Light & Dark themes
    └── feature/
        ├── app/
        │   ├── initialization/   # CompositionRoot — wires all dependencies
        │   └── presentation/     # App widget, HomeScreen with BottomNav
        ├── characters/
        │   ├── bloc/             # CharactersCubit + CharactersState
        │   ├── data/             # CharactersRemoteDs, CharactersLocalDs, CharactersRepository
        │   ├── model/            # Character, CharactersPage
        │   └── presentation/     # CharactersPage UI
        ├── favorites/
        │   ├── bloc/             # FavoritesCubit + FavoritesState
        │   ├── data/             # FavoritesLocalDs (Drift), FavoritesRepository
        │   └── presentation/     # FavoritesPage UI
        └── settings/
            └── bloc/             # SettingsCubit (ThemeMode)
```

**Dependency flow:**
```
CompositionRoot → DependenciesContainer → RepositoryContainer → Cubits → Pages
```

## Tech Stack

| Layer | Library |
|-------|---------|
| State management | `flutter_bloc` + `bloc` (Cubit) |
| Networking | `dio` |
| Local DB (favorites) | `drift` + `drift_flutter` |
| Caching (characters) | `shared_preferences` |
| Image loading | `cached_network_image` |
| Equality | `equatable` |

## Getting Started

### Prerequisites

- Flutter SDK `>=3.5.1`
- Dart SDK `>=3.5.1`

### Build & Run

```bash
# Clone the repo
git clone <repo-url>
cd rick_and_morty

# Install dependencies
flutter pub get

# Generate Drift database code (already committed, but run if needed)
dart run build_runner build --delete-conflicting-outputs

# Run on device/emulator
flutter run
```

### Build release APK

```bash
flutter build apk --release
```

## Dependencies

```
bloc: ^8.1.4
flutter_bloc: ^8.1.6
equatable: ^2.0.5
dio: ^5.7.0
drift: ^2.20.0
drift_flutter: ^0.2.0
sqlite3_flutter_libs: ^0.5.0
shared_preferences: ^2.3.2
cached_network_image: ^3.4.1
freezed_annotation: ^2.4.4
json_annotation: ^4.9.0
```

## API

Uses the public [Rick and Morty API](https://rickandmortyapi.com/documentation/) — no API key required.

- Characters list: `GET https://rickandmortyapi.com/api/character?page={page}`
