# Decisions

- **Flutter target:** Android-first for this MVP. Flutter stable 3.47.8 and Dart
  3.13.7 are installed in the development environment. The Android SDK is
  missing command-line tools and licenses, so native build/device verification
  may require additional setup.
- **Aladhan request shape:** use `GET https://api.aladhan.com/v1/calendar/{year}/{month}` with
  `latitude`, `longitude`, and `method`, or
  `GET https://api.aladhan.com/v1/calendarByCity/{year}/{month}` with `city`,
  `country`, and `method`.
  The calendar response contains daily `timings` and `meta.timezone`; a month
  can therefore cover any requested date range without guessing a day-specific
  endpoint. Endpoint/query details are documented at
  https://aladhan.com/prayer-times-api. Calculation method IDs come from the
  published https://api.aladhan.com/v1/methods list.
- **Timezone conversion:** keep event instants in UTC and retain the IANA zone
  returned in `meta.timezone`. Use the Dart `timezone` database to interpret API
  wall-clock prayer times and evaluate rule weekdays across DST.
- **Alarm adapter:** use the maintained `alarm` Flutter plugin rather than
  writing an AlarmManager channel. It provides exact native scheduling,
  notifications, audio playback, and reboot recovery. Android remains the only
  supported platform for actual scheduling in this release.
- **Shared-text input:** register TimeSync as an Android `ACTION_SEND` target
  for `text/plain`. Parse only text explicitly shared by the user (or pasted
  into the app), matching time-bearing lines by a user-selected keyword. Do not
  scrape arbitrary app screens or website pages.
- **Shared-text alarms:** interpret imported times in the phone's IANA timezone.
  A time without a date is a one-time event at its next occurrence; an explicit
  date is accepted in `dd/mm/yyyy` or `yyyy-mm-dd` format. Generate each
  reminder from the configured first offset and inter-alarm interval.
- **Clock integration:** schedule imported reminders through TimeSync's alarm
  adapter. Do not assume third-party apps can insert alarms into Samsung,
  Xiaomi, or other manufacturers' Clock apps.
- **Background sync:** use WorkManager periodic scheduling, which is best effort
  and not an exact daily timer. Exact alarm execution is independently handled
  by the alarm plugin.
- **Source entry:** allow either city + country or latitude + longitude. The
  city is user-entered and is sent only to Aladhan. The API response supplies
  the IANA timezone for either request form. A newly added source starts with a
  UTC placeholder until its first successful API response replaces it.
- **Alarm horizon:** use `[nowUtc, nowUtc + 7 days)` for generated alarm
  instants. Rule weekday matching uses the source-local calendar day of the
  source event, before applying its offset.
- **Alarm identity:** derive stable IDs from source event and rule IDs; edits
  therefore update an existing scheduled alarm instead of duplicating it.
- **Sound default:** use the device's default alarm sound. Rules retain a sound
  identifier so future bundled sound choices can be added without changing
  the sync contract.

## Package versions checked on pub.dev (2026-10-28)

Versions selected from the current stable releases available during setup:

| Package | Version |
|---|---:|
| `alarm` | 5.15.0 |
| `dio` | 5.11.1 |
| `drift` | 2.35.3 |
| `drift_flutter` | 0.3.1 |
| `flutter_riverpod` | 3.4.3 |
| `permission_handler` | 13.0.2 |
| `timezone` | 0.11.2 |
| `uuid` | 4.6.0 |
| `workmanager` | 0.10.10 |
| `drift_dev` | 2.35.2 |
| `build_runner` | 2.17.1 |

These releases support the installed Dart/Flutter SDK. The lockfile records the
resolved transitive dependency versions.
