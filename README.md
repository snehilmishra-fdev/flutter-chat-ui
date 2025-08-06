# 💬 Flutter Chat UI App – Sleek Messaging Interface Built with Flutter

A clean and modern chat UI app built entirely using Flutter. Designed to demonstrate professional layout, component modularity, and scalability.

---

## 🚀 Overview

This app simulates a real-world messaging interface with multiple contacts, chat screens, online statuses, and interaction features like a radial popup for quick calls.

It focuses on:
- UI/UX best practices
- Code clarity with detailed inline documentation
- Clean project structure that mimics production standards

---

## 📸 Screenshots

<!-- ADD: Your screenshots here -->


  <img src="screenshots/Chat_ui_1.jpg" width="250"/>
  <img src="screenshots/Chat_ui_2.jpg" width="250"/>
  <img src="screenshots/Chat_ui_3.jpg" width="250"/>
  <img src="screenshots/Chat_ui_4.jpg" width="250"/>


---

## 🎯 Features

- 🧑 View online users with avatars and statuses
- 📨 Scrollable message list with names, messages & timestamps
- ☎️ Radial call popup menu with animation
- 💬 Individual chat screen with bubble UI
- 📂 Organized drawer with profile, settings, help, and logout
- 🧭 Horizontal group/category selector with underline animation
- 📱 100% responsive design using Flutter best practices

---

## 🛠️ Tech Stack

- **Flutter** (Stable channel)
- **Dart** (Latest)
- **Material 3**
- **Stateless & Stateful Widgets**
- No backend – fully local and mock data for performance and simplicity

---

## 🔧 Installation

## 🔧 Installation

1. **Clone the repository**  
   Open your terminal and run:
   ```bash
   git clone https://github.com/yourusername/flutter-chat-ui.git
2.Navigate into the project directory
Run the command:

cd flutter-chat-ui

3.Fetch the dependencies
Run the following command to download all required packages:

flutter pub get

4.Run the app
Use this command to launch the app on your connected device or emulator:

flutter run

⚠️ Make sure you have the Flutter SDK installed and configured on your system.
For setup instructions, visit: Flutter Installation Guide

## 📁 Project Structure

lib/
│
├── main.dart                 🔹 App entry point and theme setup
│
├── models/                   📂 Data models for app data structures
│   ├── message_model.dart    🔸 Defines message data format
│   └── user_model.dart       🔸 Defines user data format
│
├── screens/                  📂 UI screens for different app views
│   ├── call_popup.dart       🔸 Radial call menu widget screen
│   ├── chat_screen.dart      🔸 Individual chat conversation screen
│   └── home_screen.dart      🔸 Main home screen with chat overview
│
└── widgets/                  📂 Reusable UI components/widgets
├── category_selector.dart 🔸 Horizontal category selector UI
├── favorite_contacts.dart 🔸 Favorite contacts display grid
├── group_selector.dart    🔸 Group selector widget
├── menu_drawer.dart       🔸 Navigation drawer with menu options
├── message_list.dart      🔸 List of recent messages UI
└── online_users.dart      🔸 List of currently online users


