# Utility App

A Flutter project with multiple screens, featuring a **Calculator**, a **BMI Calculator** and a **Todo** app. Built to practice Flutter UI, navigation between screens, and state management with BLoC.

## Features

- **Home screen** with a card for each app, tap a card to open it
- **Calculator**: add, subtract, multiply and divide with decimal support and divide-by-zero handling
- **BMI Calculator**: calculates Body Mass Index from weight and height (feet and inches), shows the WHO category and a BMI scale
- **Todo**: add tasks, mark them done, delete them (button or swipe), filter by All / Active / Done, and track progress
- Todo state is managed with the **BLoC** pattern (events, states and a bloc)
- More utility apps coming soon

## Tech Stack

- [Flutter](https://flutter.dev/)
- [Dart](https://dart.dev/)
- [flutter_bloc](https://pub.dev/packages/flutter_bloc) for state management

## Project Structure

```
lib/
├── bloc/       # TodoBloc, events and state
├── models/     # Data models (Task, filter)
├── screens/    # Home, Calculator, BMI and Todo screens
├── widgets/    # Reusable UI widgets
└── main.dart
```

## Getting Started

### Prerequisites

- Flutter SDK installed ([installation guide](https://docs.flutter.dev/get-started/install))
- An emulator, simulator, or a physical device

### Run locally

```bash
# Clone the repository
git clone https://github.com/nikhilbishnoi007/Utility-Apps.git

# Go to the project folder
cd Utility-Apps/client

# Install dependencies
flutter pub get

# Run the app
flutter run
```

## BMI Categories (WHO)

| BMI | Category |
|-----|----------|
| Below 18.5 | Underweight |
| 18.5 - 24.9 | Normal |
| 25 - 29.9 | Overweight |
| 30 and above | Obese |

## Roadmap

- [x] Calculator
- [x] BMI Calculator
- [x] Todo list (BLoC)
- [ ] Save todos locally so they stay after closing the app
- [ ] Unit converter
- [ ] Dark mode

## Author

**Nikhil**
GitHub: [@nikhilbishnoi007](https://github.com/nikhilbishnoi007)

## License

This project is licensed under the [MIT License](LICENSE).