# 📚 FlashCard Quiz App — Flutter

A polished, feature-rich flashcard study app built with Flutter. 

## Features

- **Flip animation** — Tap any card to reveal the answer with a smooth 3D flip
- **Navigate** — Previous / Next buttons + dot indicator (tap any dot to jump)
- **Show / Hide Answer** button in addition to tapping
- **Add cards** — Bottom sheet with category selector
- **Edit cards** — Inline editing for question, answer & category
- **Delete cards** — With confirmation dialog
- **Shuffle** — Randomise deck order
- **Card List screen** — Browse all cards grouped by category
- **Persistent storage** — Cards saved via `shared_preferences`
- **5 sample cards** included on first launch (Biology, Physics, Math, Literature)

## Tech Stack

| Package | Purpose |
|---|---|
| `provider ^6.x` | State management |
| `shared_preferences ^2.2` | Local persistence |
| `uuid ^4.3` | Unique card IDs |
| `google_fonts ^6.1` | Playfair Display + Lato typefaces |

## Project Structure

```
lib/
├── main.dart                          # Entry point
├── theme.dart                         # Colors, typography, AppTheme
├── models/
│   └── flashcard.dart                 # Flashcard data model
├── providers/
│   └── flashcard_provider.dart        # State management (ChangeNotifier)
├── screens/
│   ├── home_screen.dart               # Main quiz interface
│   └── card_list_screen.dart          # All-cards list
└── widgets/
    ├── flashcard_widget.dart          # Animated flip card
    └── add_edit_card_sheet.dart       # Bottom sheet form
```

## Setup & Run

### Prerequisites
- Flutter SDK ≥ 3.0 — https://flutter.dev/docs/get-started/install
- Dart SDK ≥ 3.0 (bundled with Flutter)
- Android Studio / Xcode / VS Code with Flutter extension

### Steps

```bash
# 1. Navigate into the project
cd flashcard_app

# 2. Install dependencies
flutter pub get

# 3. Run the app (connect a device or start an emulator first)
flutter run

# 4. Build release APK (Android)
flutter build apk --release

# 5. Build release IPA (iOS — requires Mac + Xcode)
flutter build ios --release
```

### Run on Web (optional)
```bash
flutter run -d chrome
```

## Screenshots (Screens)

| Home — Front | Home — Answer | Card List | Add Card |
|---|---|---|---|
| Deep navy card with question | Warm cream card with answer | Grouped by category | Category picker + form |

## Customization

### Add more categories
In `theme.dart`, add to `categoryColors`:
```dart
'Computer Science': Color(0xFF2B6CB0),
```
Then add to the `_categories` list in `add_edit_card_sheet.dart`.

### Change color scheme
Edit the constants at the top of `theme.dart`:
```dart
static const Color primary = Color(0xFF1B2B4B);
static const Color accent  = Color(0xFFE8523A);
```
