# Navigation And Overlays

Use this reference when wiring screens, route changes, dialogs, bottom sheets, and loading states.

## Navigation

Prefer `GoRouter` with centralized route definitions.

Recommended structure:

```text
core/navigation/
  app_router.dart
  route_paths.dart
```

## Route Style

- Give each screen a route constant such as `static const routeName = '/payments';`
- Keep router setup centralized.
- Use typed `extra` payloads when a screen needs runtime data.
- Use shell routes or indexed-stack branches when the app has bottom-tab navigation.

## Context Helpers

Mirror the ergonomic pattern from the user's project:

- add `BuildContext` extensions for shared navigation helpers
- add methods for showing sheets, dialogs, snackbars, and loading overlays
- prefer `context.showAppAlertDialog(...)` over ad hoc modal code in screens

## Dialog Convention

Prefer route-backed dialog helpers that:

- assign a stable dialog id
- prevent duplicate open dialogs with the same id
- expose close helpers
- optionally handle dismissibility and cleanup callbacks

This keeps behavior consistent and prevents stacked duplicate dialogs.

## Bottom Sheet Convention

Prefer a shared modal bottom sheet helper that:

- assigns a stable sheet id
- exposes `open` and `close` helpers
- supports scroll-controlled content
- supports a shared title/header pattern
- uses consistent background, radius, and padding

## Loading Overlay Convention

Prefer a single shared loading overlay helper that:

- opens a non-dismissible route-backed overlay
- prevents duplicate overlays by id
- provides `show` and `hide` helpers on `BuildContext`

## What To Copy Into New Apps

For a fresh scaffold, copy:

- shared router setup
- `BuildContext` extensions
- dialog, bottom sheet, and loading overlay helpers
- reusable alert dialog and bottom sheet widgets

Then rename routes and payload types to the new domain.
