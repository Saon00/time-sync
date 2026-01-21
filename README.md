# TimeSync ⏰🌍

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-blue?style=for-the-badge)

**A beautiful, feature-rich timezone converter and client meeting tracker for managing global business relationships**

[Features](#-features) • [Screenshots](#-screenshots) • [Installation](#-installation) • [Usage](#-usage) • [Architecture](#-architecture) • [Contributing](#-contributing)

</div>

---

## 📖 About

TimeSync is a comprehensive Flutter application designed for professionals who work with international clients. It combines an intelligent timezone converter with a powerful client and meeting management system, making it effortless to schedule meetings across different time zones.

### Why TimeSync?

- 🌍 **60+ Timezones** - Support for all major IANA timezones with DST awareness
- 🎯 **Smart Overlap Calculator** - Automatically finds the best meeting times based on working hours
- 👥 **Client Management** - Keep track of all your international clients and their timezones
- 📅 **Meeting Scheduler** - Schedule and manage meetings with dual-timezone display
- 🎨 **Beautiful UI** - Neumorphic design with soft shadows and clean aesthetics
- 📱 **Fully Responsive** - Works perfectly on phone, tablet, and web
- 💾 **Offline First** - All data stored locally with Hive database

---

## ✨ Features

### 🌐 Timezone Converter
- Date/time picker with quick "Now" button
- Searchable timezone dropdowns with 60+ IANA zones
- Real-time conversion with day difference indicators (+1/-1/same day)
- UTC offset display for both source and destination
- Swap button for instant timezone reversal
- Favorite timezones with star functionality
- Recent timezones (last 5 used) for quick access
- Meeting overlap window calculator with customizable working hours

### 👤 Client Management
- Full CRUD operations (Create, Read, Update, Delete)
- Client fields: name, company, email, timezone, notes
- Smart search by name, company, or email
- Auto-sorted by last updated (most recent activity first)
- Detailed client view with full information
- Automatic timezone offset calculation and display
- Relative timestamps ("Updated 2h ago")

### 📆 Meeting Scheduler
- Link meetings directly to clients
- Comprehensive fields: title, date/time, duration, type, location/link, notes
- Meeting types: Call, Zoom, On-site, Custom
- Duration presets: 15, 30, 45, 60, 90, 120 minutes
- Upcoming meetings list (next 30 days)
- Smart labels: "Today", "Tomorrow", "In X days"
- Dual timezone display (your time + client time)
- Quick copy functionality for meeting links
- Automatic client timestamp updates

### 🏠 Dashboard
- Quick overview of upcoming meetings (top 5)
- Recently updated clients (top 5)
- Fast access to all features via floating action button
- Pull-to-refresh functionality
- Empty states with helpful guidance

### 🎨 Design & UX
- **Neumorphic Design** - Soft shadows and subtle depth throughout
- **Fully Responsive** - Adaptive layouts for all screen sizes
  - Mobile: < 600px (single column)
  - Tablet: 600-1024px (2 columns)
  - Desktop: > 1024px (centered, max 1100px width)
- **Consistent Spacing** - 8/12/16/24px spacing system
- **Clean Typography** - Readable and professional
- **Bottom Navigation** - 3 tabs: Home, Clients, Converter
- **Floating Action Button** - Quick access to add clients or meetings

---

## 📸 Screenshots

<div align="center">

### Dashboard
<img src="screenshots/dashboard.png" width="250" alt="Dashboard"/>

### Clients
<img src="screenshots/clients.png" width="250" alt="Clients"/>

### Timezone Converter
<img src="screenshots/converter.png" width="250" alt="Converter"/>

### Meeting Detail
<img src="screenshots/meeting.png" width="250" alt="Meeting Detail"/>

</div>

---

## 🚀 Installation

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.0 or higher)
- [Dart SDK](https://dart.dev/get-dart) (3.0 or higher)
- An IDE (VS Code, Android Studio, or IntelliJ)

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/timesync.git
   cd timesync
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For development
   flutter run
   
   # For web
   flutter run -d chrome
   
   # For specific device
   flutter devices
   flutter run -d <device-id>
   ```

### Build for Production

```bash
# Android
flutter build apk --release
flutter build appbundle --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

---

## 📱 Usage

### Adding a Client

1. Tap the **+** floating action button
2. Select **"Add Client"**
3. Fill in the client details:
   - Name (required)
   - Company (optional)
   - Email (optional)
   - Timezone (required - searchable from 60+ options)
   - Notes (optional)
4. Tap **"Add"**

### Scheduling a Meeting

1. Tap the **+** floating action button
2. Select **"Add Meeting"**
3. Choose a client from the dropdown
4. Set date, time, and duration
5. Select meeting type (Call, Zoom, On-site, Custom)
6. Add location/link (optional)
7. Add notes (optional)
8. Tap **"Add"**

### Converting Timezones

1. Navigate to the **Converter** tab
2. Set base date/time (or tap **"Now"**)
3. Select **"From"** timezone
4. Select **"To"** timezone
5. View:
   - Converted time with day difference
   - UTC offsets for both zones
   - Meeting overlap window based on working hours

### Pro Tips 💡

- ⭐ **Star frequently used timezones** for one-tap access
- ⇅ **Use the swap button** to quickly reverse timezone direction
- 🔍 **Search clients** by name, company, or email
- 🔄 **Pull to refresh** to update all lists
- 📋 **Copy meeting links** directly from meeting details
- ⏰ **Check overlap windows** before scheduling to find ideal meeting times

---

## 🏗️ Architecture

### Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter** | Cross-platform UI framework |
| **Dart** | Programming language (null-safety) |
| **GetX** | State management & dependency injection |
| **Hive** | Local NoSQL database |
| **timezone** | IANA timezone database & DST handling |
| **intl** | Internationalization & date formatting |
| **uuid** | Unique identifier generation |
| **timeago** | Relative time formatting |

### Project Structure

```
lib/
├── main.dart                    # App entry point
├── app/
│   ├── routes/                  # Navigation configuration
│   ├── theme/                   # App theme & styling
│   └── constants/               # App-wide constants
├── core/
│   ├── models/                  # Data models (Hive)
│   ├── services/                # Core services (Storage, Timezone, ID)
│   ├── widgets/                 # Reusable UI components
│   └── utils/                   # Utility functions
├── features/
│   ├── dashboard/               # Home dashboard feature
│   ├── clients/                 # Client management feature
│   ├── meetings/                # Meeting scheduler feature
│   └── converter/               # Timezone converter feature
└── shell/                       # App shell (bottom navigation)
```

### Design Patterns

- **Feature-based Architecture** - Each feature is self-contained
- **Repository Pattern** - Data access abstraction
- **GetX State Management** - Reactive state with controllers
- **Dependency Injection** - Lazy loading with GetX
- **Separation of Concerns** - Clean separation of business logic and UI

### Key Features

- ✅ **Null-safety** - Complete null-safety throughout
- ✅ **Reactive UI** - Automatic UI updates with Obx
- ✅ **Local Storage** - Hive database with TypeAdapters
- ✅ **DST Aware** - Proper daylight saving time handling
- ✅ **Responsive Design** - Adaptive layouts for all screens
- ✅ **Type Safety** - Strong typing throughout

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.6              # State management
  hive: ^2.2.3             # Local database
  hive_flutter: ^1.1.0     # Hive Flutter integration
  timezone: ^0.9.4         # Timezone data & conversions
  intl: ^0.19.0            # Date/time formatting
  uuid: ^4.3.3             # UUID generation
  timeago: ^3.6.1          # Relative time formatting
  cupertino_icons: ^1.0.6  # iOS icons
```

---

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run integration tests
flutter drive --target=test_driver/app.dart
```

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/amazing-feature
   ```
3. **Commit your changes**
   ```bash
   git commit -m 'Add some amazing feature'
   ```
4. **Push to the branch**
   ```bash
   git push origin feature/amazing-feature
   ```
5. **Open a Pull Request**

### Development Guidelines

- Follow the existing code style
- Add tests for new features
- Update documentation as needed
- Ensure all tests pass before submitting PR

---

## 🐛 Known Issues

- None at the moment! 🎉

If you find a bug, please [open an issue](https://github.com/yourusername/timesync/issues/new).

---

## 📝 Roadmap

- [ ] Add authentication & cloud sync
- [ ] Meeting reminders & notifications
- [ ] Calendar integration (Google Calendar, Outlook)
- [ ] Export meetings to ICS files
- [ ] Multi-language support
- [ ] Dark mode theme
- [ ] Rich text notes editor
- [ ] File attachments for meetings
- [ ] Meeting recording integration
- [ ] Analytics & insights dashboard

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Your Name**

- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your Name](https://linkedin.com/in/yourprofile)
- Twitter: [@yourhandle](https://twitter.com/yourhandle)

---

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- GetX community for the excellent state management solution
- Hive team for the fast local database
- All contributors who help improve this project

---

## 📞 Support

If you like this project, please consider:

- ⭐ Starring the repository
- 🐛 Reporting bugs
- 💡 Suggesting new features
- 🤝 Contributing code

---

<div align="center">

**Made with ❤️ using Flutter**

[Report Bug](https://github.com/yourusername/timesync/issues) • [Request Feature](https://github.com/yourusername/timesync/issues)

</div>