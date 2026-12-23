# le_mans_rollers_live_app

Live ranking and lap times of the 24 Heures Rollers du Mans, for skaters, coaches and spectators.

## Run

```bash
cp .env.example .env
flutter pub get
flutter run -d chrome --dart-define-from-file .env
```

The `.env` file sets the values below. Without it, the application uses the defaults below, which are the production addresses: the CI and F-Droid build the mobile application without any option. Every value is public: the web version sends them to every visitor.

| Variable | Role | Default |
| --- | --- | --- |
| `APP_NAME` | Name displayed by the application | `Le Mans Rollers Live` |
| `DATA_URL` | URL of the timing API | `https://api.le-mans-rollers-live.florobart.fr` |
| `AUTH_URL` | URL of the authentication API (FlorAccess) | `https://api.floraccess.florobart.fr` |

On the web, a `.env` file served next to the built application (`assets/.env`) overrides these values without rebuilding.

## Web version

The web version is published as a Docker image, `florobart/le-mans-rollers-live-app`, served by nginx. The CI builds it from the `Dockerfile` in every pull request, and publishes it at each release (`latest` for a final release). `le-mans-rollers-live-wrapper` deploys it on `https://app.le-mans-rollers-live.florobart.fr`.

The image does not contain the addresses of the APIs: the container receives `APP_NAME`, `DATA_URL` and `AUTH_URL` as variables, and serves them as `/assets/.env`. The same image thus runs in any environment, and a new address only needs a restart. These variables also fill the `Content-Security-Policy` of nginx, which only lets the application call these two APIs.

To try the image on your machine, with the API of the development environment:

```bash
docker build --tag le-mans-rollers-live-app .
docker run --rm --publish 127.0.0.1:26003:80 --env DATA_URL=http://localhost:26002 --env AUTH_URL=http://localhost:26001 le-mans-rollers-live-app
```

The application is then on <http://localhost:26003>, an origin the API of the development environment already accepts (`CORS_ALLOWED_ORIGINS`).

| File | Role |
| --- | --- |
| `Dockerfile` | Builds the web version with Flutter, then serves it with nginx |
| `nginx/nginx.conf` | nginx for an unprivileged user on a read-only filesystem |
| `nginx/templates/default.conf.template` | The site: cache, security headers and `/assets/.env`, filled at each start |
| `docker-compose.yml` | The production service, assembled by `le-mans-rollers-live-wrapper` |

To change the Flutter version, change `environment.flutter` in `pubspec.yaml`, and `FLUTTER_VERSION` and `FLUTTER_ARCHIVE_SHA256` in the `Dockerfile` (checksums are listed in [releases_linux.json](https://storage.googleapis.com/flutter_infra_release/releases/releases_linux.json)). A forgotten `Dockerfile` stops the build of the image, in the pull request. Dependabot updates the Debian and nginx images every month.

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
| `nginx` | Configuration of the web image |
| `test` | Unit tests, run with `flutter test` |
