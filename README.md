# Notice 101

A calm, clear, single-screen school notice board built with Flutter, Dart 3, Riverpod (codegen), GoRouter, Dio (mock `HttpClientAdapter`), Freezed, EasyLocalization (EN / বাংলা), and SharedPreferences.

> AI prompt log: [docs/AI_PROMPTS.md](docs/AI_PROMPTS.md)

---

## How to Run

1. **Install dependencies**
   ```bash
   flutter pub get
   ```
2. **Generate Freezed, JSON, and Riverpod code**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. **Run the app**
   ```bash
   flutter run
   ```
4. **Verify static analysis, formatting, and tests**
   ```bash
   dart format --output=none --set-exit-if-changed lib test
   flutter analyze
   flutter test
   ```

---

## Architecture

- **`lib/core/`**
  - `config/app_config.dart`: Centralized mock delays (`5s` load, `500ms` save), empty-list flag (`mockReturnEmptyList`), asset paths, and storage keys.
  - `debug/debug_flags.dart`: Deterministic one-shot failure and empty-list switches (`DebugFailureFlags`, exposed only in `kDebugMode`).
  - `theme/app_theme.dart`: Light and dark `ThemeData` built from the brief palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) using `NoticeThemeExtension`, `AppSpacing`, and `AppRadii`.
  - `l10n/relative_time.dart`: Localized relative time (`Just now`, `2 h ago`, `Yesterday`, `Mon`, `Dec 4`) and Bangla numeral formatting (`০–৯`).
  - `router/app_router.dart`: `GoRouter` setup with the single `/` route.
- **`lib/features/notices/domain/`**
  - Freezed `Notice` and `NoticesFeed` entities, `NoticeCategory`, `NoticeFailure`, abstract `NoticesRepository`, and Riverpod providers (`noticesRepositoryProvider`, `debugFailureFlagsProvider`).
- **`lib/features/notices/data/`**
  - `NoticeDto` / `NoticesResponseDto` (`freezed` + `json_serializable`).
  - `NoticesMockAdapter`: Dio `HttpClientAdapter` serving `assets/mock/notices.json` in memory for `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all`.
  - `SharedPrefsReadStateStore`: Stores read notice IDs in `SharedPreferences` only after API saves succeed.
  - `NoticesRepositoryImpl`: Merges read state on load (`server.isRead || localReadIds.contains(id)`).
- **`lib/features/notices/presentation/`**
  - Strictly depends only on `domain/` and `core/` (never imports `data/`). Concrete wiring happens via `ProviderScope` overrides in `lib/main.dart`.
  - `NoticesController` (`AsyncNotifier`) handles optimistic mark-read, in-flight double-tap protection, `markAllRead` snapshot + rollback, pull-to-refresh preserving existing notices on error, and swipe-to-toggle with Undo.

---

## Key Decisions & Resolved Ambiguities

1. **Mock API Delays (`5s` load vs `~500ms` save)**: The brief mentions a 5-second delay on pages 2–3 and ~0.5s in the Mock API table. `AppConfig.loadDelay` uses `5s` so the 5-row skeleton is visibly verifiable, while `AppConfig.saveDelay` uses `500ms` so optimistic interactions and rollback feel snappy.
2. **Timestamps (`published_at`)**: The sample JSON in the PDF used time-only strings (`"09:45:00"`), whereas the wireframes show `"2 h ago"`, `"Yesterday"`, and `"Mon"`. `assets/mock/notices.json` uses full ISO-8601 timestamps relative to `server_time` so `LocaleTimeFormatter` produces accurate, localized relative labels.
3. **Deterministic Error & Empty Verification**: Instead of turning off device Wi-Fi or commenting out mock code, a `kDebugMode`-only bug icon in the header lets testers arm a deterministic one-shot load failure, one-shot save failure, empty list toggle (also configurable via `AppConfig.mockReturnEmptyList`), or local read-state reset.
4. **Category Icons & Unread Badge**: Mapped `exams` → assignment icon, `classes` → video icon, and `general` → campaign/megaphone icon, paired with a compact unread pill badge beside the `"Notices"` heading.
5. **Client-Side Chip Filtering**: Filter chips (`All`, `Unread`, `Exams`, `Classes`) filter loaded notices client-side for instant switching without re-triggering the 5s load, while `NoticesMockAdapter` also implements `GET /notices?filter=unread` per the API contract.
6. **Flutter 3.50+ Material Import**: Uses `package:material_ui/material_ui.dart` (the non-deprecated Material package in Flutter 3.50+) to keep `flutter analyze` completely clean.

---

## How to Verify All States

1. **Loading State (5s skeleton)**: Launch the app (or tap **Retry** from Error state). Five pulsing skeleton rows appear for 5 seconds before notices load.
2. **Unread & In-Place Expand**: Tap any notice marked with a leading dot, bold title, and `"New"`. It expands smoothly in place, clears `"New"`, decrements the unread badge immediately, and persists across restarts.
3. **Save Failed (Rollback + Retry)**: Open the debug bug menu (`kDebugMode`) → **Fail next save once** → tap an unread notice (or **Mark all read**). It marks read optimistically for ~500ms, then rolls back to unread and shows the dark pill SnackBar (`"Couldn't mark as read"` with `"RETRY"`). Tapping **RETRY** completes the save.
4. **Error State (Full-Screen & Pull-to-Refresh)**:
   - **Full-screen error**: Open the debug bug menu → **Simulate load error screen** → shows the 5s skeleton followed by `"Couldn't load notices"` with the **Retry** button (tapping **Retry** recovers cleanly).
   - **Pull-to-refresh error**: Open the debug bug menu → **Fail next load once** → pull down to refresh → keeps the existing notices visible and shows the `"Couldn't refresh notices"` SnackBar.
5. **Empty & Caught-Up States**:
   - **Empty**: Open the debug bug menu → **Empty mock list** (or set `AppConfig.mockReturnEmptyList = true`) → shows `"No notices yet"`.
   - **Caught-up**: Tap **Mark all read** and switch to the **Unread** filter chip → shows `"You're all caught up"`.
6. **EN ↔ বাংলা & Dark Mode**: Tap the `বাংলা` / `EN` pill in the top bar to switch UI, notice content, and digits (`০–৯`). Toggle system dark mode to verify `ThemeMode.system`.

---

## What I Cut & What I'd Do With More Time

- **Cut**: External browser launch on attachment chip tap (currently copies the link to clipboard and shows a confirmation SnackBar to avoid adding extra platform plugins outside the brief's stack).
- **With More Time**:
  - Open attachment URLs via `url_launcher` or an in-app preview sheet.
  - Add golden screenshot tests covering light/dark mode and EN/বাংলা text scaling.
  - Add offline cache timestamps and pagination for larger notice feeds.
