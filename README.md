# Study Planner

A Flutter mobile application that generates a personalized daily study schedule based on exam dates, subject difficulty, and student confidence levels.

## Features

- **Add Subject**: Add upcoming exams with subject name, days until exam, difficulty (`Easy`, `Medium`, `Hard`), and confidence level (`Weak`, `Intermediate`, `High`). Includes input validation and a quick reset action.
- **Settings**: Customize daily study hours (`1`–`8` hours per day) and choose whether to include weekends.
- **Daily Plan**: Automatically allocates daily study hours proportionally across added subjects using a priority weight formula:
  ```text
  weight = difficulty * (6 - confidence) / daysUntilExam
  ```

## Project Structure

```text
lib/
├── main.dart     # App entry point
├── home.dart     # Main UI and study plan logic (Add Subject, Settings, Daily Plan)
└── subject.dart  # Subject data model
```

## Getting Started

1. Create a Flutter project (if needed) and replace its `lib/` directory with the `lib/` folder in this repository.
2. Run the app:
   ```bash
   flutter run
   ```
