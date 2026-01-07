# Smart Study

A Flutter educational app designed to help users learn various subjects through interactive quizzes and progress tracking.

## 🎮 Main Functionality

**Smart Study** is an educational application that makes learning engaging through structured quizzes. The app includes:

- **Home Screen**: Main dashboard where users can select a subject to study. Features a clean, card-based interface with subject cards (e.g., Math, Science, History) that navigate to quiz sessions.
- **Quiz Screen**: Interactive quiz interface where users answer multiple-choice questions. Features include:
  - Subject-based question sets
  - Progress tracking (current question number, total questions)
  - Real-time score calculation
  - Visual feedback for selected answers
  - Smooth navigation between questions
- **Results Screen**: Displays quiz results with score, percentage, and performance feedback. Includes options to retake the quiz or return to home.
- **Profile Screen**: Comprehensive statistics dashboard showing:
  - User achievements and progress
  - Subject-wise statistics
  - Overall performance metrics
  - Progress indicators and visual charts
  - Option to reset progress

## 🏗️ Architecture

The project follows **Clean Architecture** principles with clear separation of concerns:

- **Presentation Layer**: UI components, screens, widgets, and state management using BLoC pattern
- **Domain Layer**: Business logic, entities (e.g., `Question`, `Subject`, `UserStats`, `Achievement`), repository interfaces, and use cases (e.g., `GetQuestions`)
- **Data Layer**: Local data sources, repository implementations, and DTOs (e.g., `QuestionDTO`, `UserStatsDTO`)

### Key Architectural Features

- **State Management**: BLoC pattern with Events and States for quiz logic and profile statistics
- **Dependency Injection**: GetIt service locator for managing dependencies
- **Navigation**: GoRouter with ShellRoute for bottom navigation and nested routing
- **Reusable Components**: Shared widgets library including primary buttons and custom cards
- **Service Layer**: Modular services for lesson progress tracking and logging
- **Theme System**: Centralized theming with custom colors, fonts, and consistent styling
- **Data Persistence**: Local storage using SharedPreferences for statistics and progress tracking

## 🛠️ Tech Stack

- **Flutter** with Dart
- **flutter_bloc** for state management
- **go_router** for navigation
- **get_it** for dependency injection
- **shared_preferences** for local data storage
- **equatable** for value equality
- **flutter_svg** for SVG graphics
- **liquid_glass_renderer** for glass morphism UI effects
- **talker_flutter** & **talker_bloc_logger** for logging and debugging

## 📱 Features

- Subject-based quiz system
- Multiple-choice question format
- Real-time score calculation
- Progress tracking and statistics
- Achievement system
- Visual progress indicators
- Local data persistence
- Smooth animations and transitions

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK**: 3.24.x or higher
- **Dart SDK**: 3.10.4 or higher (as specified in `pubspec.yaml`)

### Installation

1. Extract the project archive to your desired location

2. Navigate to the project directory:
   ```bash
   cd smart_study
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run the app:
   ```bash
   flutter run
   ```

### Building for Release

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## 📝 Notes

- The app uses local storage (SharedPreferences) for statistics and progress tracking
- Lottie animations are stored in the `assets/lottie/` directory
- All quiz questions and data are stored locally
- Progress can be reset from the Profile screen
- The app supports multiple subjects with subject-specific question sets
