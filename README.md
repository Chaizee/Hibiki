# Hibiki (Resonant Sanctuary)

Offline-first Flutter application (**Android & iOS**) for on-device voice emotional check-ins, stress tracking, reflection journaling, and anti-stress practices.

> Legacy v1 implementation is preserved in branch `legacy/v1`.  
> Architecture blueprint (C1–C3 & User Story Map): [`docs/architecture_c1_c3_usm.md`](docs/architecture_c1_c3_usm.md).

## Architecture Overview

- **Feature-First Clean Architecture**: `presentation/` (BLoC/Cubit + UI) -> `domain/` (Entities, Use Cases, Contracts) -> `data/` (Repositories, Drift DAO, Remote DTOs).
- **Offline-First SSOT**: Local relational SQLite database powered by **Drift** (`mood_checkins`, `journal_entries`, `outbox_sync_queue`, `cached_practices`).
- **State Management**: `flutter_bloc` (`BLoC` / `Cubit`) with immutable `Equatable` states.
- **Dependency Injection**: `get_it` service locator (`lib/core/di/injection.dart`).
- **Localization**: Built-in `en` / `ru` support persisted via `LocaleCubit`.

## Getting Started

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```
