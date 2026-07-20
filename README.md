# To Do App

A simple To-Do application built with Flutter, Riverpod, and Drift (SQLite).

This app allows users to add, update, delete, and manage their daily tasks.
All tasks are stored locally using SQLite with Drift.


## Features

- Add new tasks
- Edit existing tasks
- Delete tasks
- Mark task as completed or pending
- View all tasks
- Local data storage
- Basic form validation
- Empty state handling


## Getting Started

### Requirements

- Flutter SDK
- Android Studio / VS Code
- Android emulator or physical device


### Setup Steps

1. Clone the repository

```bash
git clone your_repository_link
```

2. Open the project folder

```bash
cd to_do_app
```

3. Get Flutter packages

```bash
flutter pub get
```

4. Generate Drift database files

```bash
dart run build_runner build --delete-conflicting-outputs
```

5. Run the app

```bash
flutter run
```


## Project Structure

```
lib/
│
├── core/
│   └── theme/
│       └── app_theme.dart
│
├── database/
│   ├── app_database.dart
│   └── tables/
│       └── app_table.dart
│
├── features/
│   └── todo/
│       ├── models/
│       │   └── task_models.dart
│       │
│       ├── providers/
│       │   └── task_provider.dart
│       │
│       ├── repository/
│       │   └── task_repository.dart
│       │
│       ├── screens/
│       │   ├── app_screen.dart
│       │   ├── add_screen.dart
│       │   └── edit_screen.dart
│       │
│       └── widgets/
│           └── app_widget.dart
│
└── main.dart
```


## Folder Explanation

### core
Contains common app settings like theme and shared configurations.

### database
Contains Drift database setup, tables, and SQLite related code.

### models
Contains task data models.

### providers
Contains Riverpod state management logic.

### repository
Handles database operations and keeps database logic separate from UI.

### screens
Contains app screens like task list, add task, and edit task.

### widgets
Contains reusable UI components.


## Packages Used

### flutter_riverpod

Used for managing app state and updating UI when task data changes.


### drift

Used for local database management with SQLite.


### drift_flutter

Used to connect Drift database with Flutter.


### path_provider

Used to get the application storage location for saving database files.


### sqlite3_flutter_libs

Provides SQLite support required for Drift.


### build_runner

Used to generate Drift database files automatically.


## Database

Task data is stored locally using SQLite.

Task contains:

- id
- title
- description
- isCompleted


## Generate Release APK

Run:

```bash
flutter build apk --release
```

APK will be generated at:

```
build/app/outputs/flutter-apk/app-release.apk
```
