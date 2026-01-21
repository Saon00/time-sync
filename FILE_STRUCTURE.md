# TimeSync - Complete File Structure

```
timesync/
├── README.md                                    # Complete documentation
├── QUICK_START.md                               # Quick start guide
├── pubspec.yaml                                 # Dependencies
├── analysis_options.yaml                        # Linting rules
├── .gitignore                                   # Git ignore rules
│
└── lib/
    ├── main.dart                                # App entry point
    │
    ├── app/                                     # App-level configuration
    │   ├── constants/
    │   │   ├── breakpoints.dart                 # Responsive breakpoints
    │   │   ├── colors.dart                      # App color palette
    │   │   └── strings.dart                     # UI strings
    │   ├── routes/
    │   │   ├── app_pages.dart                   # GetX page bindings
    │   │   └── app_routes.dart                  # Route definitions
    │   └── theme/
    │       └── app_theme.dart                   # Material theme config
    │
    ├── core/                                    # Core functionality
    │   ├── models/
    │   │   ├── client_model.dart                # Client data model
    │   │   ├── client_model.g.dart              # Hive adapter (generated)
    │   │   ├── meeting_model.dart               # Meeting data model
    │   │   └── meeting_model.g.dart             # Hive adapter (generated)
    │   ├── services/
    │   │   ├── id_service.dart                  # UUID generation
    │   │   ├── storage_service.dart             # Hive storage wrapper
    │   │   └── tz_service.dart                  # Timezone utilities
    │   ├── utils/
    │   │   ├── datetime_formatters.dart         # Date/time formatting
    │   │   ├── responsive.dart                  # Responsive helpers
    │   │   └── validators.dart                  # Form validators
    │   └── widgets/
    │       ├── empty_state.dart                 # Empty state widget
    │       ├── neumorphic_button.dart           # Neumorphic button
    │       ├── neumorphic_chip.dart             # Neumorphic chip
    │       ├── neumorphic_container.dart        # Neumorphic container
    │       └── neumorphic_textfield.dart        # Neumorphic text field
    │
    ├── features/                                # Feature modules
    │   │
    │   ├── dashboard/                           # Home dashboard
    │   │   ├── controller/
    │   │   │   └── dashboard_controller.dart    # Dashboard state
    │   │   └── ui/
    │   │       ├── pages/
    │   │       │   └── dashboard_page.dart      # Dashboard screen
    │   │       └── widgets/
    │   │           ├── last_updated_clients_list.dart
    │   │           └── upcoming_meetings_list.dart
    │   │
    │   ├── clients/                             # Client management
    │   │   ├── controller/
    │   │   │   └── clients_controller.dart      # Clients state
    │   │   ├── data/
    │   │   │   └── clients_repository.dart      # Clients CRUD
    │   │   └── ui/
    │   │       ├── pages/
    │   │       │   ├── client_detail_page.dart  # Client details
    │   │       │   ├── client_form_page.dart    # Add/edit client
    │   │       │   └── clients_page.dart        # Clients list
    │   │       └── widgets/
    │   │           ├── client_tile.dart         # Client list item
    │   │           └── timezone_picker_sheet.dart # TZ picker modal
    │   │
    │   ├── meetings/                            # Meeting scheduler
    │   │   ├── controller/
    │   │   │   └── meetings_controller.dart     # Meetings state
    │   │   ├── data/
    │   │   │   └── meetings_repository.dart     # Meetings CRUD
    │   │   └── ui/
    │   │       ├── pages/
    │   │       │   ├── meeting_detail_page.dart # Meeting details
    │   │       │   └── meeting_form_page.dart   # Add/edit meeting
    │   │       └── widgets/
    │   │           ├── meeting_tile.dart        # Meeting list item
    │   │           └── meeting_time_dual_view.dart # Dual TZ display
    │   │
    │   └── converter/                           # Timezone converter
    │       ├── controller/
    │       │   └── converter_controller.dart    # Converter state
    │       ├── data/
    │       │   ├── timezone_repository.dart     # TZ data access
    │       │   └── timezone_seed.dart           # 60+ IANA zones
    │       └── ui/
    │           ├── pages/
    │           │   └── converter_page.dart      # Converter screen
    │           └── widgets/
    │               ├── base_time_card.dart      # Base time input
    │               ├── overlap_card.dart        # Overlap calculator
    │               ├── result_card.dart         # Conversion result
    │               └── timezone_picker_card.dart # TZ selector
    │
    └── shell/                                   # App shell
        ├── controller/
        │   └── shell_controller.dart            # Bottom nav state
        └── ui/
            └── pages/
                └── shell_page.dart              # Bottom navigation
```

## File Count Summary

- **Total Dart Files:** 49
- **Configuration Files:** 3 (pubspec.yaml, analysis_options.yaml, .gitignore)
- **Documentation Files:** 3 (README.md, QUICK_START.md, FILE_STRUCTURE.md)

## Module Breakdown

### Core (15 files)
- 4 Models (2 + 2 generated)
- 3 Services
- 3 Utilities
- 5 Reusable Widgets

### App Configuration (6 files)
- 3 Constants
- 2 Routes
- 1 Theme

### Features (25 files)
- **Dashboard:** 3 files (1 controller, 1 page, 2 widgets)
- **Clients:** 6 files (1 controller, 1 repository, 3 pages, 2 widgets)
- **Meetings:** 6 files (1 controller, 1 repository, 2 pages, 2 widgets)
- **Converter:** 8 files (1 controller, 2 data, 1 page, 4 widgets)

### Shell (2 files)
- 1 Controller
- 1 Page

### Entry Point (1 file)
- main.dart

## Key Design Patterns

1. **Feature-Based Architecture:** Each feature is self-contained with controller, data, and UI
2. **Repository Pattern:** Data access abstracted through repositories
3. **GetX State Management:** Reactive controllers with Obx widgets
4. **Separation of Concerns:** Clear separation between business logic and UI
5. **Reusable Components:** Core widgets used across features
6. **Dependency Injection:** GetX lazy loading for controllers

## Technology Stack

- **Framework:** Flutter 3.0+
- **Language:** Dart with null-safety
- **State Management:** GetX (^4.6.6)
- **Local Storage:** Hive (^2.2.3) + Hive Flutter (^1.1.0)
- **Timezone:** timezone (^0.9.4)
- **Formatting:** intl (^0.19.0)
- **Utilities:** uuid (^4.3.3), timeago (^3.6.1)

## Build Commands

```bash
# Get dependencies
flutter pub get

# Run app
flutter run

# Build for Android
flutter build apk --release

# Build for iOS
flutter build ios --release

# Build for Web
flutter build web --release

# Clean build
flutter clean
flutter pub get
```

## Notes

- All models use Hive TypeAdapters for efficient storage
- Timezone data initialized on app startup
- Neumorphic design with soft shadows throughout
- Fully responsive with breakpoint-based layouts
- DST-aware timezone conversions
- Search functionality in clients and timezones
- Auto-save with reactive UI updates
