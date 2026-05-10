# List Todo App

A comprehensive Flutter todo application with reminder notifications, category management, and multilingual support.

## Features

- ✅ Task management with categories
- 🔔 Reminder notifications
- 🌍 Multilingual support (Arabic/English)
- 🎨 Dark/Light theme
- 📱 Responsive design
- 💾 Local SQLite database
- 🔄 Task completion tracking

## Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android device or emulator

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/list_todo.git
cd list_todo
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Notification System

The app includes a comprehensive notification system for task reminders. Here's how it works:

### Features
- Multiple reminder types (5 min, 15 min, 30 min, 1 hour, 2 hours, 1 day before)
- Exact time notifications
- Custom reminder settings
- Test notification functionality

### Troubleshooting Notifications

If notifications are not working, follow these steps:

#### 1. Check App Permissions
- Go to **Settings > Apps > List Todo > Permissions**
- Ensure **Notifications** permission is granted
- For Android 13+, also check **Post Notifications** permission

#### 2. Check Device Settings
- **Do Not Disturb**: Make sure Do Not Disturb mode is off
- **Battery Optimization**: Add the app to battery optimization exceptions
- **Background App Refresh**: Enable background app refresh (iOS)

#### 3. Test Notifications
- Open the app and go to **Add New Task**
- Enable reminders and select a reminder type
- Tap **"Test Notifications"** button to verify the system works

#### 4. Common Issues and Solutions

**Issue**: Notifications not appearing
- **Solution**: Check if the app has notification permissions
- **Solution**: Restart the app after granting permissions

**Issue**: Notifications delayed or not showing at exact time
- **Solution**: Check battery optimization settings
- **Solution**: Ensure the device is not in power saving mode

**Issue**: Test notification works but scheduled notifications don't
- **Solution**: Check if the task date/time is in the future
- **Solution**: Verify the reminder time calculation

#### 5. Debug Information
The app includes comprehensive logging for notification debugging:
- Check console logs for notification service initialization
- Look for error messages related to scheduling
- Verify timezone settings

### Notification Types

| Type | Description |
|------|-------------|
| On Time | Notification at exact task time |
| 5 Minutes Before | 5 minutes before task time |
| 15 Minutes Before | 15 minutes before task time |
| 30 Minutes Before | 30 minutes before task time |
| 1 Hour Before | 1 hour before task time |
| 2 Hours Before | 2 hours before task time |
| 1 Day Before | 1 day before task time |

## Project Structure

```
lib/
├── controllers/          # GetX controllers
├── data_models/         # Data models and repositories
├── db/                  # Database configuration
├── language/            # Localization files
├── providers/           # State management
├── screen/              # UI screens
├── services/            # Services (notifications, etc.)
├── utils/               # Utilities and constants
└── widget/              # Reusable widgets
```

## Dependencies

- **get**: State management
- **sqflite**: Local database
- **flutter_local_notifications**: Notification system
- **timezone**: Timezone handling
- **intl**: Internationalization
- **shared_preferences**: Local storage

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

If you encounter any issues with notifications or other features, please:

1. Check the troubleshooting guide above
2. Test with the built-in notification test feature
3. Check console logs for error messages
4. Create an issue with detailed information about your device and OS version

## Version History

- **v1.0.0**: Initial release with basic todo functionality
- **v1.1.0**: Added notification system and improved UI
- **v1.2.0**: Enhanced notification reliability and debugging features
