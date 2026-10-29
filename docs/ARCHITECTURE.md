# Architecture

## Data flow

`TimeSource -> TimeEvent[] -> RulesEngine -> DesiredAlarm[] -> SyncEngine -> AlarmScheduler`

- A source owns its configuration and time zone. The source interface returns
  events with UTC instants and an IANA time-zone identifier.
- Rules select source events by title, weekday, and an optional next-N limit;
  they apply a signed minute offset and can emit multiple reminders with a
  configured interval.
- `AppTimeSource` dispatches Aladhan requests and locally persisted shared-text
  events. The Android share target accepts only text the user explicitly shares;
  matching lines are parsed for times and optional dates.
- The rules engine is pure Dart. Event weekdays are evaluated in the event's
  source time zone; offsets are applied to the UTC instant, so midnight and DST
  transitions do not depend on the phone's configured time zone.
- The sync engine compares stable alarm IDs, trigger instants, labels, and sound
  against the scheduler's list. It schedules only new/changed alarms and cancels
  only alarms no longer desired. It records each sync outcome.
- `SyncCoordinator` loads stored sources/rules, fetches only the range needed
  for the configured offsets, refreshes the source timezone from API metadata,
  and records source-fetch failures as sync warnings.
- Drift stores source configuration, rules, imported events, scheduled-alarm
  metadata, and the last sync result. `AlarmScheduler` isolates platform APIs
  from the domain.

## Folders

`lib/` is feature-first:

- `core/`: shared persistence, background work, and app wiring.
- `features/sources/`: source models, source interface, Aladhan implementation,
  shared-text parser, and source/import screens.
- `features/rules/`: rule model, pure rule engine, and preview/editor screen.
- `features/alarms/`: scheduler adapters, sync engine, and alarm/status screen.

## Sync lifecycle

The app syncs on demand, after source/rule changes, and through an Android
WorkManager periodic task (nominally daily; Android controls actual execution
time). The sync engine maintains a rolling seven-day window. An error result or
a last successful sync older than 24 hours is presented as a warning.

## Platform boundary

Android scheduling uses the `alarm` plugin, with reboot rescheduling, exact
alarm and notification permissions, and a foreground playback service. iOS has
an `IosAlarmScheduler` implementation that throws `UnsupportedError` until
AlarmKit support is implemented.
