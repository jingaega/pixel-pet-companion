# Pixel Pet Companion

An offline Flutter app for caring for a virtual pet. Feed it, play with it, or put it to sleep. Its state persists locally between sessions.

## Implementation

- `PetController` uses Provider and `ChangeNotifier` to manage pet state.
- `LocalStore` persists state using `shared_preferences`, and `TickerService` handles time-based updates.
- The pet sprite is drawn with Flutter's `CustomPaint`.
- Code is organized into `core/`, `features/pet/`, and `theme/`.

## Run locally

With Flutter installed and a device or emulator available:

```sh
flutter pub get
flutter run
```

## Preview

![Pixel Pet Companion app screenshot](img.png)
