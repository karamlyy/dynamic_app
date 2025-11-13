# Dynamic App — Backend (Dart Frog)

[![style: dart frog lint][dart_frog_lint_badge]][dart_frog_lint_link]
[![Powered by Dart Frog](https://img.shields.io/endpoint?url=https://tinyurl.com/dartfrog-badge)](https://dart-frog.dev)

This is the API server for the Dynamic App. It is built with Dart Frog and exposes a few example endpoints under `/v1` which the Flutter client uses.

## Requirements
- Dart SDK: >=3.0.0 <4.0.0
- Dart Frog CLI

Install Dart Frog CLI:

```bash
dart pub global activate dart_frog_cli
```

Ensure that `$HOME/.pub-cache/bin` (macOS/Linux) is on your PATH.

## Getting started

Install dependencies:

```bash
dart pub get
```

Run in development (hot-reload):

```bash
dart_frog dev
```

By default the server listens at `http://localhost:8080`.

Build and serve a production bundle:

```bash
dart_frog build
dart_frog serve build
```

## API Endpoints

- `GET /` — health/welcome
- `GET /v1/cars`
- `GET /v1/countries`
- `GET /v1/countries/:id`
- `GET /v1/users`
- `GET /v1/users/:id`

Example requests:

```bash
curl http://localhost:8080/v1/cars
curl http://localhost:8080/v1/countries/1
curl http://localhost:8080/v1/users/1
```

## Tests

```bash
dart test
```

## Running rules
- Start the backend before launching the Flutter client.
- Default port is `8080`. If you change it, update the client’s base URL accordingly.
- For access from emulators/devices:
  - Android emulator: use `http://10.0.2.2:8080`
  - iOS simulator/macOS: use `http://localhost:8080`
  - Physical devices: use your machine’s LAN IP, e.g. `http://192.168.x.x:8080`

[dart_frog_lint_badge]: https://img.shields.io/badge/style-dart_frog_lint-1DF9D2.svg
[dart_frog_lint_link]: https://pub.dev/packages/dart_frog_lint