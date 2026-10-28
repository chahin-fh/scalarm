# TimeSync

TimeSync turns events from configurable time sources into phone alarms. Prayer
times from Aladhan are the first source; sources and rules are deliberately
separate so calendars and APIs can be added later.

## Status

The MVP targets Android. It includes Aladhan prayer times, per-event minute
adjustments, rules, a seven-day alarm window, diff-based syncing, and a local
database. iOS scheduling is an explicit unsupported stub.

## Run

1. Install Flutter stable and the Android SDK; run `flutter doctor`.
2. From this directory, run `flutter pub get`.
3. Run `dart run build_runner build` after changing Drift table definitions.
4. Connect an Android 12+ device or start an emulator, then run `flutter run`.
5. Grant notification and exact-alarm access when Android requests it.

Run checks with `flutter analyze` and `flutter test`.

## Product documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Implementation decisions](docs/DECISIONS.md)

Aladhan is a public HTTP API. This app does not use API keys, scrape websites,
or upload user data to a TimeSync backend.

The Aladhan calendar endpoint and query parameters are documented at
https://aladhan.com/prayer-times-api. Method identifiers are provided by
https://api.aladhan.com/v1/methods.
