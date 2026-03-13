<h1 align="center">smart_action_button</h1>

<p align="center">
  Smart • Safe • Async-ready • Flutter UI Utility
</p>

<p align="center">
  <a href="https://pub.dev/packages/smart_action_button">
    <img src="https://img.shields.io/pub/v/smart_action_button.svg" />
  </a>
  <img src="https://img.shields.io/pub/likes/smart_action_button" />
  <img src="https://img.shields.io/pub/points/smart_action_button" />
  <img src="https://img.shields.io/github/license/Jesus-balan/Packages" />
  <img src="https://img.shields.io/badge/platform-flutter-blue" />
  <img src="https://img.shields.io/badge/maintained-yes-green" />
</p>

---

## 🚀 Overview

**smart_action_button** is a lightweight Flutter widget that safely executes async actions with built-in loading state management, error handling, and optional internet connectivity checking.

It behaves like a normal `ElevatedButton`, but adds a **smart execution layer** for async operations.

No more repeating boilerplate like loading flags, try-catch blocks, and multiple tap protection across your UI.

---

## ✨ Features

- ⚡ Async-safe button execution  
- 🔄 Automatic loading state management  
- 🚫 Prevents multiple rapid taps  
- 🌐 Optional internet connectivity check  
- 🧠 Error handling support  
- 🎨 Works with `ElevatedButton` styling  
- 🧩 Optional external controller  
- 📦 No external dependencies  
- 🚀 Lightweight and production ready  

---

## 📱 Platform Support

| Platform | Supported |
|----------|-----------|
| Android  | ✅ |
| iOS      | ✅ |
| Web      | ✅ |
| Windows  | ✅ |
| macOS    | ✅ |
| Linux    | ✅ |

---

## 📦 Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  smart_action_button: ^0.0.1
```

Then run:

```bash
dart pub get
```

---  

## ❗ The Problem

Handling async button actions usually looks like this:

```dart
setState(() => loading = true);

try {
  await loginApi();
} catch (e) {
  showError(e);
}

setState(() => loading = false);
```
This logic gets repeated across many screens.

## ✅ The Solution

```dart
SmartActionButton(
  action: () async {
    await loginApi();
  },
  child: const Text("Login"),
)
```
The button automatically:

 - Handles loading state

 - Prevents multiple taps

 - Executes async action safely

 ## 🎨 Styled Button

 ```dart
SmartActionButton(
  action: saveData,
  style: SmartActionButton.styleFrom(
    backgroundColor: Colors.blue,
  ),
  child: const Text("Save"),
)
```

## 🔘 Icon Button

 ```dart
SmartActionButton.icon(
  action: loginApi,
  icon: const Icon(Icons.login),
  label: const Text("Login"),
)
```

## 🌐 Internet-Safe Button

 ```dart
SmartActionButton(
  checkInternet: true,
  action: sendRequest,
  child: const Text("Submit"),
)
```
If there is no connection, the action will not execute.

## 🎛 Controller Example

 ```dart
final controller = SmartActionController();

SmartActionButton(
  controller: controller,
  action: loginApi,
  child: const Text("Login"),
);
```

## Without smart_action_button

 ```dart
setState(() => loading = true);

try {
  await apiCall();
} catch (e) {
  showError(e);
}

setState(() => loading = false);
```

## 📊 With smart_action_button

 ```dart
SmartActionButton(
  action: apiCall,
  child: const Text("Submit"),
)
```
Cleaner. Safer. Reusable.

## 📄 License

MIT License © 2026 Yesu Balan

