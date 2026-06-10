# Attendance Tracker App

A Flutter application to track daily attendance of 10 students using Provider for state management.

---

## How to Run the Project

### Requirements
- Flutter SDK installed (version 3.0.0 or above)
- Android Studio / VS Code
- Android Emulator or physical device

### Steps

```bash
# Step 1: Clone the repository
git clone https://github.com/YOUR_USERNAME/attendance_tracker.git

# Step 2: Go to project folder
cd attendance_tracker

# Step 3: Install dependencies
flutter pub get

# Step 4: Run the app
flutter run
```

---

## Why ChangeNotifier and notifyListeners() were used?

### ChangeNotifier
`ChangeNotifier` is a class provided by Flutter that allows widgets to **listen**
to state changes. In this app, `AttendanceProvider` extends `ChangeNotifier` so
that it becomes the **single source of truth** for all 10 students' attendance data.
Any widget that listens to this provider will automatically rebuild when the data changes.

### notifyListeners()
`notifyListeners()` is called **after every state change** (e.g., when a checkbox
is toggled). It signals Flutter to **rebuild all listening widgets** with the
latest data. Without it, the UI would never update even if the data changed
internally.

### Flow: