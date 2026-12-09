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
