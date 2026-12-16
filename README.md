# le_mans_rollers_live_app

Live ranking and lap times of the 24 Heures Rollers du Mans, for skaters, coaches and spectators.

## Run

```bash
flutter pub get
flutter run -d chrome --dart-define-from-file .env
```

The `.env` file sets the values below. Each one has a default suited to local development.

| Variable | Role | Default |
| --- | --- | --- |
| `APP_NAME` | Name displayed by the application | `Le Mans Rollers Live` |
| `DATA_URL` | URL of the timing API | `http://localhost:26002` |
| `AUTH_URL` | URL of the authentication API (FlorAccess) | `http://localhost:26001` |

On the web, a `.env` file served next to the built application (`assets/.env`) overrides these values without rebuilding.

## Generated code

```bash
# Models (freezed, json_serializable), after changing a model
dart run build_runner build --delete-conflicting-outputs

# Translations, generated automatically by flutter run and flutter build
flutter gen-l10n
```

## Add a language

1. Copy `lib/l10n/app_en.arb` to `lib/l10n/app_<language code>.arb` and translate its values.
2. Add the name of the language to `languageNames` in `lib/ui/core/localization/locale_controller.dart`.

The language then appears in the settings without any other change.

## Structure

| Folder | Content |
| --- | --- |
| `lib/data` | API clients, repositories and the models of the API responses |
| `lib/domain` | Models of the application and use cases (filtering, pace, gaps, live timing) |
| `lib/ui` | Screens, one folder per feature, and the widgets shared between them in `core` |
| `lib/routing` | Routes of the application |
| `lib/l10n` | Translations |
| `test` | Unit tests, run with `flutter test` |
