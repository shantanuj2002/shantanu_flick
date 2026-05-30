# Blinkit Money Clone

A Flutter implementation of the Blinkit Money app onboarding experience with smooth animations and modern UI.

## Features

- **Animated Splash Screen** with confetti effect
- **Smooth Onboarding Flow** with feature cards
- **Staggered Animations** for feature cards
- **Clean Architecture** with proper folder structure
- **Responsive Design** that works on all screen sizes

## Project Structure

```
lib/
├── main.dart
└── presentation/
    ├── screens/
    │   ├── splash_screen.dart
    │   └── onboarding_screen.dart
    └── widgets/
        └── feature_card.dart
```

## Running the App

```bash
flutter pub get
flutter run
```

## Animations Included

1. Splash screen with scale and fade animations
2. Confetti animation on app launch
3. Staggered feature card animations
4. Smooth page transitions

## Dependencies

- `confetti: ^0.7.0` - For confetti animation effect

## Color Scheme

- Background: `#1A1A1A`
- Card Background: `#2A2A2A`
- Primary Green: `#2E7D32`
- Logo Gradient: `#6B8E23` to `#FFD700`
