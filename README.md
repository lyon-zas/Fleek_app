# Fleek Timer - Time Tracking Application


[![style: very good analysis][very_good_analysis_badge]][very_good_analysis_link]
[![License: MIT][license_badge]][license_link]

![ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/7aa2cef9-243a-4a9c-ade9-241d4c53f59f)


Fleek Test Assignment

## 🎯 Project Overview

Fleek Timer is a comprehensive time tracking solution that allows users to:
- **Create and manage timers** for specific tasks and projects
- **Track time** with start, pause, and stop functionality
- **Organize work** by projects and tasks
- **View detailed analytics** with separate active and completed timer sections
- **Favorites system** for quick access to frequently used timers
- **Multi-language support** (English and Spanish)
- **Persistent storage** with automatic state management

## 🏗️ Architecture & Design Patterns

### **Clean Architecture**
The project follows clean architecture principles with clear separation of concerns:

```
lib/
├── app/                    # Application layer
│   ├── router/            # Navigation and routing
│   └── view/              # Main app widget
├── config/                # Configuration layer
│   ├── app_text_styles/   # Typography system
│   └── theme/             # Material 3 theming
├── features/              # Feature-based modules
│   ├── timer/             # Timer management feature
│   └── time_sheets/       # Timesheet display feature
└── l10n/                  # Internationalization
```

### **BLoC Pattern Implementation**
- **State Management**: Uses `flutter_bloc` with `HydratedCubit` for persistence
- **Business Logic**: Separated into dedicated cubits for each feature
- **Reactive UI**: Automatic UI updates based on state changes

### **Key Design Patterns**
- **Repository Pattern**: Data access abstraction
- **Factory Pattern**: Model creation with `Timer.create()`, `Project.create()`, etc.
- **Observer Pattern**: State changes propagate through the widget tree
- **Dependency Injection**: Cubits injected via `BlocProvider`

## 🚀 Features

### **Timer Management**
- **Create Timers**: Associate timers with projects and tasks
- **Timer Controls**: Start, pause, stop, and complete timers
- **Real-time Tracking**: Live duration updates with 1-second precision
- **Timer Status**: Running, paused, stopped, and completed states
- **Favorites**: Mark timers as favorites for quick access

### **Project & Task Organization**
- **Project Management**: Create and manage projects with custom colors
- **Task Assignment**: Assign tasks to specific projects
- **Hierarchical Structure**: Projects → Tasks → Timers
- **Deadline Tracking**: Set and view task deadlines
- **Assignment Tracking**: Track who is assigned to tasks

### **User Interface**
- **Material Design 3**: Modern UI with dynamic color schemes
- **Responsive Design**: Adapts to different screen sizes
- **Dark/Light Themes**: Automatic theme switching
- **Collapsible Timer Items**: Expandable timer details
- **Tabbed Interface**: Separate views for timesheets and details

### **Data Persistence**
- **Hydrated BLoC**: Automatic state persistence across app restarts
- **JSON Serialization**: Models support full serialization/deserialization
- **Route Persistence**: Maintains navigation state
- **Sample Data**: Pre-populated with example projects and tasks

### **Internationalization**
- **Multi-language Support**: English and Spanish
- **ARB Files**: Standard Flutter localization format
- **Context-aware**: Automatic language detection
- **Complete Coverage**: All user-facing strings localized

## 🛠️ Technical Stack

### **Core Dependencies**
- **Flutter**: 3.8.0+ SDK
- **BLoC**: State management with `flutter_bloc` and `hydrated_bloc`
- **GoRouter**: Declarative routing with deep linking support
- **Material 3**: Latest Material Design components
- **Google Fonts**: Inter font family for typography

### **State Management**
- **BLoC**: State management
- **HydratedCubit**: Persistent state management
- **Equatable**: Value equality for state objects
- **Path Provider**: Storage directory management

### **UI/UX**
- **Flutter ScreenUtil**: Responsive design utilities
- **Custom Widgets**: Reusable components (TimerActionButton, CustomDropdown)
- **AnimatedSize**: Smooth expand/collapse animations

### **Development Tools**
- **Very Good Analysis**: Code quality and linting
- **BLoC Test**: Unit testing for business logic
- **Mocktail**: Mocking for testing
- **Flutter Gen**: Asset and code generation

## 📱 App Structure

### **Main Features**

#### **Timer Feature** (`lib/features/timer/`)
```
timer/
├── cubit/                 # Business logic
│   ├── timer_cubit.dart           # Main timer management
│   ├── create_timer_cubit.dart    # Timer creation form
│   ├── task_details_cubit.dart    # Task details management
│   └── collapsible_timer_cubit.dart # Timer item interactions
├── models/                # Data models
│   ├── timer.dart         # Timer entity with status management
│   ├── project.dart       # Project entity with color support
│   └── task.dart          # Task entity with assignment tracking
└── view/                  # UI components
    ├── create_timer_page.dart     # Timer creation interface
    ├── task_details_page.dart     # Task details and timers
    ├── timer_list_page.dart       # Timer listing
    └── widgets/                   # Reusable components
        ├── collapsible_timer_item.dart
        ├── timer_action_button.dart
        └── custom_drop_down.dart
```

#### **Time Sheets Feature** (`lib/features/time_sheets/`)
- **Tabbed Interface**: Local and Odoo timesheet views
- **Empty States**: User-friendly empty state messages
- **Integration Ready**: Prepared for Odoo synchronization

### **Configuration** (`lib/config/`)
- **Theme System**: Material 3 color schemes and theming
- **Typography**: Consistent text styles with Inter font
- **Responsive Design**: Screen size adaptation utilities

## 🎨 Design System

### **Material Design 3**
- **Dynamic Color**: Adaptive color schemes
- **Surface Elevation**: Proper depth and layering
- **Typography Scale**: Consistent text hierarchy
- **Component Library**: Standardized UI components

### **Custom Components**
- **TimerActionButton**: Reusable action buttons with consistent styling
- **CustomDropdown**: Enhanced dropdown with better UX
- **CollapsibleTimerItem**: Expandable timer cards with animations

## 🔧 Getting Started

### **Prerequisites**
- Flutter SDK 3.8.0 or higher
- Dart SDK 3.0.0 or higher
- Android Studio / VS Code with Flutter extensions

### **Installation**
```bash
# Clone the repository
git clone <repository-url>
cd fleek

# Install dependencies
flutter pub get

# Generate localization files
flutter gen-l10n

# Run the app
flutter run
```

### **Flavor Configuration**
The app supports multiple environments:

```bash
# Development
flutter run --flavor development --target lib/main_development.dart

# Staging
flutter run --flavor staging --target lib/main_staging.dart

# Production
flutter run --flavor production --target lib/main_production.dart
```

## 🧪 Testing

### **Running Tests**
```bash
# Run all tests with coverage
very_good test --coverage --test-randomize-ordering-seed random

# Run specific test files
flutter test test/features/timer/cubit/timer_cubit_test.dart
```

### **Test Coverage**
- **Unit Tests**: Business logic testing with BLoC Test
- **Widget Tests**: UI component testing
- **Integration Tests**: End-to-end functionality testing

### **View Coverage Report**
```bash
# Generate HTML coverage report
genhtml coverage/lcov.info -o coverage/

# Open in browser
open coverage/index.html
```

## 🌐 Internationalization

### **Adding New Strings**
1. Add to `lib/l10n/arb/app_en.arb`:
```arb
{
    "newString": "New String Value",
    "@newString": {
        "description": "Description of the new string"
    }
}
```

2. Add Spanish translation to `lib/l10n/arb/app_es.arb`:
```arb
{
    "newString": "Nuevo Valor de Cadena"
}
```

3. Use in code:
```dart
import 'package:fleek/l10n/l10n.dart';

Text(context.l10n.newString)
```

### **Supported Locales**
- English (en)
- Spanish (es)

## 📊 State Management

### **Hydrated BLoC**
- **Automatic Persistence**: State saved to device storage
- **Cross-Session**: Data persists between app launches
- **JSON Serialization**: Full model serialization support

### **Cubit Architecture**
- **TimerCubit**: Main timer and data management
- **CreateTimerCubit**: Form state management
- **TaskDetailsCubit**: Task-specific data handling
- **CollapsibleTimerCubit**: UI interaction state

## 🔄 Data Flow

1. **User Action** → Widget calls cubit method
2. **Cubit Processing** → Business logic execution
3. **State Emission** → New state emitted
4. **UI Update** → Widget rebuilds with new state
5. **Persistence** → State automatically saved

## 🚀 Deployment

### **Build Commands**
```bash
# Android APK
flutter build apk --flavor production --flavor development --target lib/main_development.dart

# iOS
flutter build ios --flavor production --flavor development --target lib/main_development.dart

# Web
flutter build web --flavor production --flavor development --target lib/main_development.dart
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Follow the existing code style and patterns
4. Add tests for new functionality
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**Built with ❤️ using Flutter and Material Design 3**

[coverage_badge]: coverage_badge.svg
[flutter_localizations_link]: https://api.flutter.dev/flutter/flutter_localizations/flutter_localizations-library.html
[internationalization_link]: https://flutter.dev/docs/development/accessibility-and-localization/internationalization
[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license_link]: https://opensource.org/licenses/MIT
[very_good_analysis_badge]: https://img.shields.io/badge/style-very_good_analysis-B22C89.svg
[very_good_analysis_link]: https://pub.dev/packages/very_good_analysis
[very_good_cli_link]: https://github.com/VeryGoodOpenSource/very_good_cli
