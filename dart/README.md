# Dart Service

- Runtime: Dart SDK / compiled exe
- Package manager: dart pub
- Dependencies file: `pubspec.yaml`
- Source code: `bin/server.dart`

## Environment variables

- `DATABASE_URI`
- `REDIS_ENDPOINT`
- `PORT` (default `8080`)

## Run locally

```bash
dart pub get
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" dart run bin/server.dart
```

## Automation

```bash
chmod +x script.bash
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" ./script.bash
```
