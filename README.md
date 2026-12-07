# Utility Apps

[![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A Flutter app that brings everyday tools together in one place: a **Calculator**, a **BMI Calculator** and a **Todo** manager.

## Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Getting Started](#getting-started)
- [Build](#build)
- [Roadmap](#roadmap)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)

## Features

### Calculator
- Addition, subtraction, multiplication and division
- Decimal number support
- Divide-by-zero and invalid input handling

### BMI Calculator
- Calculates BMI from weight (kg) and height (feet and inches)
- Shows the WHO category with a visual BMI scale

| BMI | Category |
|-----|----------|
| Below 18.5 | Underweight |
| 18.5 - 24.9 | Normal |
| 25 - 29.9 | Overweight |
| 30 and above | Obese |

### Todo
- Add, complete and delete tasks (delete by button or swipe)
- Filter tasks by All, Active and Done
- Progress summary of completed tasks
- Input validation with user feedback

## Tech Stack

| Area | Technology |
|------|------------|
| Framework | [Flutter](https://flutter.dev/) |
| Language | [Dart](https://dart.dev/) |
| State management | [flutter_bloc](https://pub.dev/packages/flutter_bloc) |

## Architecture

The Todo feature follows the **BLoC** pattern, keeping UI and business logic separate:

```
UI  --(event)-->  TodoBloc  --(state)-->  UI
```

- **Events** describe user actions (add, toggle, delete, change filter)
- **State** is immutable and holds the task list, the active filter and any error message
- **Bloc** handles each event and emits a new state

### Project Structure

```
lib/
├── bloc/       # TodoBloc, events and state
├── models/     # Data models
├── screens/    # Home, Calculator, BMI and Todo screens
├── widgets/    # Reusable UI widgets
└── main.dart
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel)
- An emulator, simulator or a physical device

### Installation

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

### Code quality

```bash
flutter analyze
```

## Build

```bash
# Android APK
flutter build apk --release

# Android App Bundle (Play Store)
flutter build appbundle --release
```

## Roadmap

- [x] Calculator
- [x] BMI Calculator
- [x] Todo with BLoC
- [ ] Persist todos locally
- [ ] Unit converter
- [ ] Dark mode

## Contributing

Contributions are welcome.

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/your-feature`)
3. Commit your changes (`git commit -m "Add your feature"`)
4. Push the branch (`git push origin feature/your-feature`)
5. Open a pull request

## License

Distributed under the [MIT License](LICENSE).

## Author

**Nikhil**
GitHub: [@nikhilbishnoi007](https://github.com/nikhilbishnoi007)