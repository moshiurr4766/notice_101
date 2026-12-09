# Notice 101

A calm, scannable, single-screen school notice board built with Flutter. Designed for fast reading at a glance—unread notices stand out clearly without relying on colour alone, tapping expands a notice in place and marks it read optimistically, and failed saves roll back gracefully with an instant retry action.

---

## Demo

- **App Walkthrough Video**: [Watch Demo Recording](assets/video/app_video.mp4) (`assets/video/app_video.mp4`)
- **Latest APK Release**: [Notice 101 v1.0.0](https://github.com/moshiurr4766/notice_101/releases/tag/v1.0.0)

---

## Highlights

- **Single-Screen Experience**: Branded splash screen transitioning into a clean notice feed on `/` via `GoRouter`.
- **In-Place Reading & Optimistic Updates**: Tapping a notice expands its full body inline (`AnimatedSize`), decrements the unread badge immediately, and rolls back kindly with a `RETRY` SnackBar if persistence fails.
- **Double-Tap & Concurrency Guards**: Tracks in-flight notice IDs and disables bulk actions while saving to prevent duplicate network calls.
- **Offline-Ready Read State**: Persists read IDs in `SharedPreferences` only after a save succeeds, merging `server || local` on every load so read state survives app restarts.
- **Bilingual (English & বাংলা)**: Full UI, notice content, relative timestamps, and Bangla numerals (`০–৯`) powered by `easy_localization`.
- **Adaptive Light & Dark Theme**: Built around `#0891B2`, `#E6F6FA`, `#0F2530`, and `#E5484D` using `ThemeExtension`, `AppSpacing`, and `AppRadii` tokens (`ThemeMode.system`).
- **Filtering, Attachments & Swipe Actions**: Filter chips (`All`, `Unread`, `Exams`, `Classes`), copyable attachment chips for linked notices, and swipe-to-toggle read/unread with `UNDO`.

---

## Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Framework** | Flutter (3.50+), Dart 3 |
| **State Management** | `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` |
| **Routing** | `go_router` |
| **Networking (Mock)** | `dio` with a custom `HttpClientAdapter` |
| **Models & Serialization** | `freezed`, `json_serializable` |
| **Localization** | `easy_localization`, `intl` |
| **Local Persistence** | `shared_preferences` |

---

## Architecture

The project follows a **feature-first Clean Architecture** layout with strict layer boundaries:

```text
lib/
├── main.dart                         # App bootstrap, localization & ProviderScope DI overrides
├── core/
│   ├── config/app_config.dart        # Mock API delays, asset paths, storage keys
│   ├── debug/debug_flags.dart        # Deterministic debug switches (kDebugMode)
│   ├── l10n/relative_time.dart       # Localized relative time & Bangla numeral formatter
│   ├── router/app_router.dart        # Single-route GoRouter configuration ("/")
│   ├── theme/app_theme.dart          # Light/dark ColorScheme & NoticeThemeExtension tokens
│   └── widgets/
│       ├── pulse_box.dart            # Animated skeleton placeholder unit
│       └── splash_gate.dart          # Branded startup splash transition
└── features/notices/
    ├── domain/                       # Pure entities, repository interface, Riverpod contracts
    ├── data/                         # DTOs, Dio mock adapter, SharedPreferences store, repo impl
    └── presentation/                 # NoticesController, NoticesScreen, cards, chips, state views
```

- **Dependency Rule**: `presentation` depends strictly on `domain` and `core`, never importing `data`. The concrete `NoticesRepositoryImpl` is bound at the composition root in `lib/main.dart`.

---

## Getting Started

### Prerequisites
- Flutter SDK (stable channel, Dart 3.14+)

### Setup & Run

1. **Install packages**
   ```bash
   flutter pub get
   ```

2. **Generate Freezed, JSON, and Riverpod code**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

3. **Launch the app**
   ```bash
   flutter run
   ```

### Quality Checks

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

---

## Engineering Decisions

| Decision | Rationale |
| :--- | :--- |
| **Mock Delays (`5s` load / `500ms` save)** | Centralized in `AppConfig`. A 5-second initial load makes the 5-row skeleton clearly verifiable, while 500ms saves keep optimistic UI and rollback responsive. |
| **ISO-8601 `published_at` Timestamps** | Full ISO-8601 datetimes relative to `server_time` in `assets/mock/notices.json` enable accurate localized formatting (`Just now`, `2 h ago`, `Yesterday`, `Mon`) across locales. |
| **Deterministic Debug Triggers** | A `kDebugMode`-only debug menu in the header provides repeatable one-shot failure and empty-state toggles instead of unpredictable random errors. |
| **Client-Side Filtering + Query Support** | Filter chips filter the loaded feed instantaneously on the client, while `NoticesMockAdapter` also implements `GET /notices?filter=unread` to satisfy the REST contract. |
| **Bangla `MaterialLocalizations` Compatibility** | Explicitly registers `GlobalMaterialLocalizations.delegates` from `package:material_ui` alongside `easy_localization` delegates so Material widgets (e.g., `PopupMenuButton`) localize cleanly in `bn`. |

---

## Verifying App States

Use the app directly or the debug icon (`kDebugMode` only) in the top-right header to verify every state:

| State | How to Verify |
| :--- | :--- |
| **Splash & Loading Skeleton** | Cold start the app (or tap **Retry** on Error) to view the branded splash transition followed by the 5-second pulsing skeleton list. |
| **In-Place Expand & Read** | Tap any unread card (dot + bold title + `New`) to expand its body inline and decrement the unread counter immediately. Restart the app to confirm persistence. |
| **Save Failure & Rollback** | Open the debug menu → **Fail next save once** → tap an unread notice (or **Mark all read**). The item rolls back to unread and displays a floating SnackBar with **RETRY**. |
| **Full-Screen Error** | Open the debug menu → **Simulate load error screen** → shows `"Couldn't load notices"` with a functional **Retry** button. |
| **Pull-to-Refresh Error** | Open the debug menu → **Fail next load once** → pull down on the list → keeps existing notices intact and shows a refresh error SnackBar. |
| **Empty & Caught-Up** | Toggle **Empty mock list** in the debug menu for `"No notices yet"`, or tap **Mark all read** and select **Unread** for `"You're all caught up"`. |
| **Localization & Dark Mode** | Tap `বাংলা` / `EN` in the header to switch language and digits live; toggle system dark mode to inspect `AppTheme.dark()`. |

---

## Scope & Future Improvements

- **Current Trade-offs**: Attachment chips copy the notice URL to the clipboard and confirm via SnackBar instead of launching an external browser, keeping dependencies strictly aligned with the core stack.
- **Next Iterations**:
  - Open attachment links in-app or via `url_launcher`.
  - Add golden screenshot tests across light/dark themes and large accessibility font scales.
  - Introduce paginated fetching and cache-expiry metadata for larger notice feeds.
