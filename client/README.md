# Dynamic App — Client (Flutter)

This is the Flutter client for the Dynamic App. It provides a simple UI to send GET requests to the backend’s sample endpoints and renders JSON dynamically.

## Requirements
- Flutter SDK (stable) compatible with Dart `^3.9.2` (e.g. Flutter 3.24.x)

Check your environment:

```bash
flutter --version
```

## Getting started

Install dependencies:

```bash
flutter pub get
```

Run the app:

```bash
# Choose one target
flutter run -d macos
flutter run -d ios
flutter run -d android
flutter run -d chrome
```

## How it works
- Default path is `/v1/cars`. You can edit the path in the input field or use the chips for quick examples.
- The base URL is chosen automatically per platform in `features/endpoint_runner/presentation/pages/endpoint_runner_page.dart`:
  - Android emulator: `http://10.0.2.2:8080`
  - macOS/iOS simulator/Web: `http://localhost:8080`
  - Fallback: `http://localhost:8080`
- If you’re using a physical device, use your machine’s LAN IP (e.g. `http://192.168.x.x:8080`). To change the default, edit the `_defaultBaseUrl()` function in the page above.

## Running rules
- Start the backend first and keep it running (default port `8080`).
- Ensure the client points to the correct base URL for your target (emulator, simulator, device).
- If you change the backend port, update the client base URL accordingly.

## Tests

```bash
flutter test
```

## Useful links
- Flutter docs: https://docs.flutter.dev
