# AI Usage & Prompts Log

This file records every prompt provided during the development of **Notice 101**, in chronological order, along with a short summary of the outcome.

---

## Prompt 1
**Prompt:**
> Read `Assessment Brief.pdf` (including wireframes) and build **Notice 101** — a localized (EN/বাংলা) single-screen notice board in Flutter using Riverpod (with `riverpod_annotation` codegen), `go_router`, `dio` mock adapter, `freezed` + `json_serializable`, `easy_localization`, and `shared_preferences`. Work step by step with at least 5 meaningful git commits, matching all states (Loading, Empty, Caught-up, Error, Optimistic mark-read + rollback, Mark all read + rollback, double-tap protection), theme palette, accessibility, unit tests, README, and AI prompt log.

**Outcome:**
- Summarized `Assessment Brief.pdf` and resolved ambiguities (5s load / 500ms save delays, ISO-8601 timestamps relative to `server_time`, `kDebugMode` one-shot failure & empty switches, category icons/badge, client-side filtering + `?filter=unread` mock endpoint, and `docs/AI_PROMPTS.md` linked from README).
- Completed 6 milestone commits:
  1. Initial Flutter template + 12-notice EN/BN mock dataset + required package dependencies.
  2. Core layer (`AppTheme` light/dark + `NoticeThemeExtension`, `AppConfig`, `DebugFailureFlags`, `LocaleTimeFormatter` with Bangla digits, `GoRouter`, `assets/translations/{en,bn}.json`).
  3. Domain & data layers (`Notice`, `NoticesFeed`, `NoticesRepository`, `NoticeDto`, `NoticesMockAdapter`, `SharedPrefsReadStateStore`, `NoticesRepositoryImpl`, `build_runner` codegen).
  4. Presentation layer (`NoticesController`, `NoticesScreen`, `NoticeCard`, `NoticeFilterChips`, `NoticeSkeletonList`, `NoticesEmptyView`, `NoticesErrorView`, `main.dart` wiring).
  5. Unit and widget tests covering repository `server || local` merge logic, persist-on-success, optimistic mark-read + rollback, double-tap guard, mark-all rollback, pull-to-refresh error preservation, and in-place card expansion.
  6. Documentation (`README.md`, `docs/AI_PROMPTS.md`) and verification checklist.

---

## Prompt 2
**Prompt:**
> This type all issue fixed and full app check and review if any issue then solve (with screenshots showing `No MaterialLocalizations found` on `PopupMenuButton` and overflow).

**Outcome:**
- Root-caused the `No MaterialLocalizations found` crash when switching to Bangla (`Locale('bn')`): `package:material_ui` uses its own `MaterialLocalizations`, and its `DefaultMaterialLocalizations.delegate` only supports `en`, while `context.localizationDelegates` from `easy_localization` only supplies `flutter_localizations`'s legacy delegate. Fixed by including `...GlobalMaterialLocalizations.delegates` from `package:material_ui/material_ui.dart` and `initializeDateFormatting()` in `lib/main.dart`, plus a safe `DateFormat.localeExists` fallback in `LocaleTimeFormatter`.
- Fixed a Riverpod 3.x state bug caught by full-flow widget testing: `NoticesScreen` previously guarded `isLoading`/`hasError` with `viewState == null`, which masked loading skeletons and `NoticesErrorView` on `retryLoad()` because Riverpod 3 retains the prior `value` inside `AsyncLoading`/`AsyncError`.
- Made `_NoticesHeader` responsive with `Wrap` so narrow screens (`320dp`) and `1.4x` large text in Bangla never overflow, kept expanded items visible in the `Unread` filter until collapsed, guarded `Dismissible` while in-flight, and safely handled trailing slashes in attachment chip URLs.
- Expanded `test/widget_test.dart` to cover the full EN/BN flow, all states, and narrow dark mode at `1.4x` text scale (`9/9` tests passing, `flutter analyze` clean).

---

## Prompt 3 & 4
**Prompt:**
> Create logo, add logo, then add splash screen; analyze `Assessment Brief.pdf` and verify whether every requirement in the brief is complete.

**Outcome:**
- Generated a crisp `#0891B2` / `#E6F6FA` / `#F59E0B` brand logo (`assets/images/logo.png`), Android launcher icons (`mipmap-mdpi` through `mipmap-xxxhdpi`), web icons, and light/dark native Android launch backgrounds (`android/app/src/main/res/drawable*/launch_background.xml`).
- Added the logo badge to `_NoticesHeader` and created `SplashGate` (`lib/core/widgets/splash_gate.dart`) wired into `Notice101App` with localized title/tagline and smooth fade transition into `NoticesScreen`, plus a widget test verifying the splash-to-board transition.
- Audited every requirement and wireframe in `Assessment Brief.pdf` against the codebase and verified `dart format`, `flutter analyze`, and all `10/10` unit & widget tests.

---

## Prompt 5
**Prompt:**
> in one row (header controls wrapping onto a second line on phone).

**Outcome:**
- Refactored `_NoticesHeader` in `lib/features/notices/presentation/screens/notices_screen.dart` to a single `Row` with `Expanded` + `FittedBox(fit: BoxFit.scaleDown)` on the brand/title/badge group and actions group so `[Logo] Notices [Count]` and `[Mark all read] [বাংলা] [Debug]` stay on one clean horizontal row without overflowing on narrow phones or large text.
