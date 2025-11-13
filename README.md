# Employee Face Scan Project

A Flutter application for employee face scanning with a centralized routing system.

## Project Structure

```
lib/
├── component/          # Reusable UI components
│   ├── custom_button.dart
│   └── custom_card.dart
├── screen/            # Screen/Page widgets
│   ├── splash_screen.dart
│   └── home_screen.dart
├── route/             # Centralized routing configuration
│   └── app_router.dart  # Single source of truth for all routes
├── util/              # Utility functions and constants
│   ├── constants.dart
│   ├── helpers.dart
│   └── theme_config.dart
└── main.dart          # Application entry point
```

## Centralized Router System

**All routing is handled in a single file: `lib/route/app_router.dart`**

### Adding New Routes

To add a new route or page, you only need to modify `app_router.dart`:

1. **Add a route constant:**
```dart
static const String profile = '/profile';
```

2. **Add the route configuration:**
```dart
GoRoute(
  path: profile,
  name: 'profile',
  builder: (context, state) => const ProfileScreen(),
),
```

3. **Create your screen in `lib/screen/`**

That's it! No need to modify `main.dart` or any other files.

### Navigation

Use the helper methods from `AppRouter`:

```dart
// Navigate to a route
AppRouter.navigateTo(context, AppRouter.home);

// Push a new route
AppRouter.push(context, AppRouter.profile);

// Pop current route
AppRouter.pop(context);
```

## Dependencies

- `go_router`: ^14.2.0 - Declarative routing for Flutter
- `provider`: ^6.1.1 - State management
- `shared_preferences`: ^2.2.2 - Local storage

## Getting Started

1. Install dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

## Features

- ✅ Centralized routing system (single file for all routes)
- ✅ Reusable components
- ✅ Utility helpers and constants
- ✅ Theme configuration (light/dark mode support)
- ✅ Clean project structure

## Development

- All routes are defined in `lib/route/app_router.dart`
- Screens go in `lib/screen/`
- Reusable components go in `lib/component/`
- Utilities and helpers go in `lib/util/`
