# Mood Log

A Flutter application for daily mood tracking, built with Clean Architecture.

## Demo

<!-- Replace with your video link -->
### Video
![Demo](screenshots/mood_log.gif)

---

## Screenshots

| Mood Diary | Emotion Tags | Statistics |
|:---:|:---:|:---:|
| ![Mood Diary](screenshots/mood_diary.png) | ![Emotion Tags](screenshots/emotion_tags.png) | ![Statistics](screenshots/statistics.png) |

| Calendar (Month) | Calendar (Year) | Save Confirmation |
|:---:|:---:|:---:|
| ![Calendar Month](screenshots/calendar_month.png) | ![Calendar Year](screenshots/calendar_year.png) |

---

## Features

- **Mood Tracking** — Select from 6 moods (Joy, Fear, Mad, Sad, Calm, Power) with illustrated characters
- **Emotion Tags** — 10 contextual emotion tags per mood for detailed logging
- **Stress & Self-Esteem Sliders** — Track stress level and self-esteem with custom sliders
- **Notes** — Add free-text notes to each entry
- **Calendar View** — Browse past entries by date with month list and year grid views
- **Inline Statistics** — View total entries, weekly/monthly counts, average metrics, and mood frequency without leaving the page
- **Local Persistence** — All data stored locally via SharedPreferences
- **Save Confirmation** — Animated success popup with fade & scale animation

---

## Architecture

The project follows **Clean Architecture** with three layers per feature:

```
lib/
├── core/
│   ├── constants/       # Colors, spacing, sizes, text styles, routes
│   ├── di/              # GetIt dependency injection
│   ├── router/          # GoRouter navigation
│   ├── theme/           # Material theme configuration
│   └── utils/           # Date helpers
├── features/
│   ├── mood_diary/
│   │   ├── data/        # Models, datasources, repository implementations
│   │   ├── domain/      # Entities, repository interfaces
│   │   └── presentation/# Pages, widgets, BLoC
│   ├── calendar/
│   │   └── presentation/# Calendar page, month/day widgets, BLoC
│   └── statistics/
│       └── presentation/# Statistics page, content widget, BLoC
└── main.dart
```

### Data Flow

```
UI (Widgets) → BLoC → Repository (interface) → DataSource → SharedPreferences
```

---

## Tech Stack

| Category | Library |
|---|---|
| State Management | [flutter_bloc](https://pub.dev/packages/flutter_bloc) |
| Dependency Injection | [get_it](https://pub.dev/packages/get_it) |
| Navigation | [go_router](https://pub.dev/packages/go_router) |
| Local Storage | [shared_preferences](https://pub.dev/packages/shared_preferences) |
| Fonts | [google_fonts](https://pub.dev/packages/google_fonts) (Nunito) |
| SVG | [flutter_svg](https://pub.dev/packages/flutter_svg) |
| Equality | [equatable](https://pub.dev/packages/equatable) |

---

## Getting Started

### Prerequisites

- Flutter SDK `^3.10.7`
- Dart SDK (bundled with Flutter)

### Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/mood_log.git
cd mood_log

# Install dependencies
flutter pub get

# Run the app
flutter run
```

---

## Color Scheme

| Color | Hex | Usage |
|---|---|---|
| Background | `#FFFDFC` | Scaffold background |
| Primary | `#FF8702` | Accent, buttons, selections |
| White | `#FFFFFF` | Cards, containers |
| Primary Text | `#4C4C69` | Headings, body text |
| Text Gray | `#E1DDD8` | Hints, inactive elements |

---

## Domain Model

```dart
class MoodEntry {
  final String id;
  final DateTime dateTime;
  final String emotion;        // 'joy', 'fear', 'mad', 'sad', 'calm', 'power'
  final List<String> emotionTags;
  final double stressLevel;    // 0.0 - 1.0
  final double selfEsteem;     // 0.0 - 1.0
  final String? notes;
}
```

---
