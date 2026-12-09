# AI Usage & Prompts Log

This file records every prompt provided during the development of **Notice 101**, in chronological order, along with a short summary of the outcome.

---

## Prompt 1
**Prompt:**
> Read `Assessment Brief.pdf` (including wireframes) and build **Notice 101** — a localized (EN/বাংলা) single-screen notice board in Flutter using Riverpod (with `riverpod_annotation` codegen), `go_router`, `dio` mock adapter, `freezed` + `json_serializable`, `easy_localization`, and `shared_preferences`. Work step by step with at least 5 meaningful git commits, matching all states (Loading, Empty, Caught-up, Error, Optimistic mark-read + rollback, Mark all read + rollback, double-tap protection), theme palette, accessibility, unit tests, README, and AI prompt log.

**Outcome:**
- Read and summarized `Assessment Brief.pdf` requirements and resolved ambiguities (5s load vs 500ms save delays, debug one-shot fail switch, ISO-8601 `published_at` timestamps, unread count badge placement, client-side filtering alongside `?filter=unread`, category icons, and prompt log path).
- Proposed a 5-milestone plan and began Step 1 (git initialization and package installation).
