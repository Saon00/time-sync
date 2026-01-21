# TimeSync - Quick Start Guide

## 🚀 Getting Started in 3 Steps

### 1. Install Dependencies
```bash
cd timesync
flutter pub get
```

### 2. Run the App
```bash
# For mobile/desktop
flutter run

# For web
flutter run -d chrome

# For specific device
flutter devices
flutter run -d <device-id>
```

### 3. Start Using!
The app will launch with:
- **Home tab**: Dashboard with upcoming meetings
- **Clients tab**: Manage your foreign clients
- **Converter tab**: Time zone converter with overlap calculator
- **+ FAB**: Quick access to add clients or meetings

## 📱 First Steps

### Add Your First Client
1. Tap the **+** button (bottom-right)
2. Select "Add Client"
3. Enter:
   - Name (required)
   - Company (optional)
   - Email (optional)
   - Timezone (required - searchable list)
   - Notes (optional)
4. Tap "Add"

### Schedule Your First Meeting
1. Tap the **+** button
2. Select "Add Meeting"
3. Choose a client from the dropdown
4. Set date & time
5. Choose duration (15min, 30min, 45min, 1hr, 1.5hr, 2hr)
6. Select meeting type (Call, Zoom, On-site, Custom)
7. Add location/link (optional)
8. Add notes (optional)
9. Tap "Add"

### Use the Timezone Converter
1. Go to **Converter** tab
2. Tap "Now" or pick a custom date/time
3. Select "From" timezone
4. Select "To" timezone
5. View:
   - Converted time
   - Day difference
   - UTC offsets
   - Meeting overlap window (based on working hours)

## 🎯 Key Features

### Favorites & Recent Timezones
- **Star icon**: Add timezones to favorites for quick access
- **Recent chips**: Last 5 used timezones appear as quick-select chips

### Working Hours Overlap
The converter automatically calculates the best meeting times based on:
- **Your working hours**: Default 09:00 - 18:00
- **Client working hours**: Default 09:00 - 18:00
- Shows time windows that work for both parties

### Client Tracking
Clients are automatically sorted by "last updated":
- Creating a meeting updates the client's timestamp
- Editing client info updates the timestamp
- Easy to see recent activity

### Meeting Organization
- Meetings show in both your timezone and client's timezone
- "Today/Tomorrow/In X days" labels for quick reference
- Color-coded meeting types (Call, Zoom, On-site)

## 🎨 App Navigation

### Bottom Navigation
- **Home**: Dashboard with upcoming meetings and recent clients
- **Clients**: Full client list with search
- **Converter**: Timezone conversion tool

### Quick Actions
- **+ FAB**: Add client or meeting
- **Edit icons**: In detail pages
- **Delete icons**: In detail pages with confirmation
- **Search**: Available in Clients page
- **Refresh**: Pull-down or tap refresh icon

## 💡 Pro Tips

1. **Star frequently used timezones** for one-tap access
2. **Use the swap button** (⇅) to quickly reverse timezone direction
3. **Copy meeting links** directly from meeting details
4. **Search clients** by name, company, or email
5. **Check overlap window** before scheduling to find ideal meeting times

## 🔧 Troubleshooting

### App won't build?
```bash
flutter clean
flutter pub get
flutter run
```

### Storage issues?
```bash
# The app uses Hive for local storage
# Data is stored in app documents directory
# Uninstalling the app will clear all data
```

### Timezone issues?
```bash
# The app initializes timezone data on startup
# If you see timezone errors, try:
flutter clean
flutter pub get
```

## 📚 Next Steps

- Explore the **neumorphic UI** design with soft shadows
- Test **responsive layouts** on different screen sizes
- Try the app on **web, mobile, and tablet**
- Add multiple clients and schedule meetings
- Experiment with different timezone combinations

## 🌟 Feature Highlights

✅ 60+ searchable IANA timezones
✅ DST-aware conversions
✅ Dual timezone meeting display
✅ Smart overlap window calculator
✅ Neumorphic design system
✅ Fully responsive (phone/tablet/web)
✅ Local storage (no backend needed)
✅ Bottom navigation with 3 tabs
✅ Search & filter clients
✅ Automatic client update tracking

Enjoy using TimeSync! 🚀
