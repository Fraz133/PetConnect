# PetConnect

A Flutter Instagram-like app for pets and their owners.

## Features

- **Authentication**: Login screen with email/password
- **Home Feed**: Instagram-like feed with posts and stories
- **Search**: Search users and browse posts grid
- **Notifications**: View likes, comments, and follows
- **Profile**: User profile with posts, followers, and following tabs
- **Messaging**: Chat interface with message bubbles
- **Theme Switching**: Toggle between light (green) and dark (blue) themes

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository
2. Navigate to the project directory
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to start the app

### Project Structure

```
lib/
├── main.dart                    # App entry point
├── screens/                     # All screen files
│   ├── login_screen.dart       # Login/authentication
│   ├── home_screen.dart        # Home feed with stories
│   ├── search_screen.dart      # User search
│   ├── notifications_screen.dart # Notifications
│   ├── profile_screen.dart     # User profile
│   └── messaging_screen.dart   # Chat/messaging
├── widgets/                     # Reusable widgets
│   ├── post_widget.dart        # Post card
│   ├── story_widget.dart       # Story item
│   ├── bottom_nav_bar.dart     # Bottom navigation
│   └── theme_switcher.dart     # Theme toggle
├── models/                      # Data models
│   ├── user_model.dart         # User data
│   ├── post_model.dart         # Post data
│   └── message_model.dart      # Message data
└── utils/                       # Utilities
    ├── constants.dart          # App constants
    └── themes.dart             # Theme definitions
```

## Theme Colors

### Light Theme
- Primary Color: Green (#4CAF50)
- Message Bubbles: Blue (#2196F3)
- Icons: Dark (#333333)

### Dark Theme
- Primary Color: Blue (#2196F3)
- Message Bubbles: Grey
- Icons: White

## Features Implementation

- ✅ Login Screen
- ✅ Bottom Navigation (Home, Search, Alerts, Profile)
- ✅ Home Feed with Stories
- ✅ Search Functionality
- ✅ Notifications List
- ✅ User Profile with Tabs
- ✅ Messaging Interface
- ✅ Theme Switching
- ✅ Like/Save Post Functionality
- ✅ Mock Data for Testing

## Notes

- This is a frontend-only implementation
- All data is mocked (no backend integration)
- Uses placeholder images from placeholder.com
- Theme colors follow the specified design requirements

## License

This project is created for educational purposes.
