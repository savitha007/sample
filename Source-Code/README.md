# SpecialPro

**SpecialPro** is a responsive Flutter application designed for families of children with disabilities. It helps caregivers manage daily routines, access practical support guides, track upcoming appointments, and keep important child care details in one place across **mobile**, **tablet**, and **web** layouts.

---

## Features

- **Responsive Navigation**
  - **Mobile (`< 600px`)**: `AppBar` + bottom `NavigationBar`
  - **Tablet (`600px – 1023px`)**: Compact `NavigationRail`
  - **Desktop / Web (`>= 1024px`)**: Extended `NavigationRail` with centered content container (`maxWidth: 1200px`)
- **Home Dashboard**: Welcome banner, quick summary stat cards, next upcoming appointment, and today’s remaining routines.
- **Daily Routines**: Interactive checklist with progress bar and category filters (`All`, `Morning`, `Therapy`, `Sensory`, `Evening`).
- **Family Resources**: Searchable library of guides with bookmarking and a `Saved only` filter.
- **Schedule**: Upcoming therapy sessions and school meetings in a responsive grid.
- **Profile & Appearance**: Child care details, communication style, notes, emergency contact, and theme switcher (`System`, `Light`, `Dark`).

---

## Project Structure

```text
Source-Code/
├── lib/
│   ├── main.dart                     # Application entry point
│   ├── app.dart                      # Root MaterialApp, theme, and state wiring
│   ├── core/
│   │   └── app_constants.dart        # App name, breakpoints, spacing, and radius tokens
│   ├── models/
│   │   ├── appointment_item.dart     # Appointment data model
│   │   ├── child_profile.dart        # Child & caregiver profile model
│   │   ├── resource_item.dart        # Resource guide model
│   │   └── routine_item.dart         # Daily routine model
│   ├── providers/
│   │   └── app_state.dart            # ChangeNotifier managing navigation, theme, routines, and bookmarks
│   ├── routes/
│   │   └── app_destinations.dart     # Shared navigation destinations for mobile, tablet, and web
│   ├── screens/
│   │   ├── home_screen.dart          # Dashboard overview
│   │   ├── routines_screen.dart      # Daily routines checklist
│   │   ├── resources_screen.dart     # Searchable family guides
│   │   ├── appointments_screen.dart  # Therapy & school schedule
│   │   └── profile_screen.dart       # Care profile and theme settings
│   ├── services/
│   │   └── sample_data_service.dart  # Sample data for initial display
│   ├── theme/
│   │   └── app_theme.dart            # Material 3 light & dark themes
│   ├── utils/
│   │   └── responsive.dart           # Screen size breakpoints, grid column & padding helpers
│   └── widgets/
│       ├── responsive_scaffold.dart  # Adaptive shell (BottomNav / NavigationRail)
│       ├── info_card.dart            # Reusable card for appointments & profile details
│       ├── resource_card.dart        # Guide card with category chip & bookmark toggle
│       ├── routine_tile.dart         # Checkable routine item card
│       ├── section_header.dart       # Section title with optional action button
│       └── stat_card.dart            # Compact summary metric card
└── test/
    └── widget_test.dart              # Widget tests for navigation & tablet layout
```

---

## Getting Started

All Flutter commands should be run from the `Source-Code/` directory:

```powershell
cd Source-Code
flutter pub get
```

### Run on Web (Chrome)
```powershell
flutter run -d chrome --web-port=8080
```

### Run on Android Device / Emulator
```powershell
flutter run
```

### Run Tests & Analyzer
```powershell
flutter analyze
flutter test
```

### Build Release APK
```powershell
flutter build apk --release
```

---

## Tech Stack

- **Flutter** (Material 3)
- **State Management**: Built-in `ChangeNotifier` + `ListenableBuilder`
- **Responsive Design**: Custom `Responsive` utility + `ResponsiveScaffold`
