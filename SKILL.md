---
name: flutter-base-project
description: Scaffold or extend Flutter apps using a feature-first MVVM plus Cubit architecture with get_it dependency injection, GoRouter navigation, shared overlays for dialogs and bottom sheets, centralized styles/widgets, ScreenUtil sizing, and localization-ready UI patterns. Use when Codex needs to create a reusable Flutter base project, start a new Flutter app from a neutral starter, or add features, routing, DI, styling, sheets, dialogs, and reusable presentation structure to an existing Flutter app.
---

# Flutter Base Project

Use this skill to create or extend Flutter apps from a neutral Flutter base project with a reusable MVVM plus Cubit foundation.

## Quick Start

1. Confirm whether this is a new app scaffold or an existing app that needs a new feature.
2. For a new app, require the final package name up front before scaffolding is considered complete.
3. Ask whether splash screen assets or launcher icon assets should be configured now or deferred.
4. Read the references that match the task:
   - Read [references/architecture.md](references/architecture.md) for folder layout, state naming, repository structure, and feature boundaries.
   - Read [references/app-bootstrap.md](references/app-bootstrap.md) for `main.dart`, `initApp`, service registration, and package setup.
   - Read [references/navigation-and-overlays.md](references/navigation-and-overlays.md) for `GoRouter`, route constants, typed `extra`, and overlay helpers.
   - Read [references/design-system.md](references/design-system.md) for theme, text helpers, spacing, shared widgets, and neutral branding.
   - Read [references/feature-playbook.md](references/feature-playbook.md) when adding a complete feature end to end.
   - Read [references/project-customization.md](references/project-customization.md) for package-name, splash, and launcher-icon workflows.
5. When starting from scratch, copy the relevant files from [assets/flutter-starter](assets/flutter-starter).
6. Rename placeholder package, route, feature, and asset names to the new app domain.
7. Preserve the architecture and shared UX helpers unless the user explicitly asks for a different pattern.

## Default Workflow

### Create a new app

- Copy the starter structure from `assets/flutter-starter/`.
- Replace placeholder names such as `starter_app`, `sample_feature`, and displayed app labels.
- Add the package-name tool, run the package rename command with the user-provided package name, then remove that temporary dev dependency once the rename is complete.
- Keep the `core/` foundation intact: app bootstrap, service locator, router, overlays, shared widgets, and design system files.
- Keep splash and launcher-icon tooling provisioned so they can be activated later without rethinking the setup.
- Add only the packages the user actually needs, but prefer the same core stack when the request matches the user's usual style.

### Add a feature to an existing app

- Mirror the feature-first structure under `lib/features/<feature_name>/`.
- Add `data/` and `presentation/` layers at minimum; add `utils/` only when the feature has non-trivial local helpers/constants.
- Create repository interfaces plus implementations when the feature has network, storage, or service dependencies.
- Use a `Cubit` with clear state classes and pair it with `BlocBuilder`, `BlocListener`, or `BlocConsumer` in presentation.
- Register new dependencies centrally in the app's service locator/init flow.
- Wire screens through the existing router and prefer typed `extra` payloads over loose globals.

## Non-Negotiable Conventions

- Keep architecture neutral and reusable; do not copy app-specific branding by default.
- Prefer `get_it` for dependency registration and retrieval.
- Prefer `Cubit` for feature state unless the user explicitly asks for a different state-management pattern.
- Prefer shared overlay helpers over ad hoc `showDialog` or `showModalBottomSheet` calls.
- Prefer centralized text styles, spacing, and reusable widgets over inline styling duplication.
- Prefer `ScreenUtil` sizing helpers for responsive UI spacing and typography.
- Keep navigation explicit with route constants and `GoRouter`.
- Make placeholder colors, fonts, labels, and assets easy to replace.
- Treat package name as mandatory for new apps.
- Treat splash and launcher icons as optional asset-driven setup tasks.

## Output Expectations

When using this skill, produce one of these outcomes:

- A ready-to-edit Flutter starter app scaffold in this architecture.
- A new feature scaffold added to an existing Flutter app in this architecture.
- A focused architecture/bootstrap patch that adds routing, DI, overlays, styles, or shared widgets without reworking unrelated code.

Always explain any assumptions you made about branding, packages, Firebase, or backend integrations.

## Package And Asset Tooling

For new Flutter projects created with this skill:

- Require the user to provide the final package name.
- Use `change_app_package_name` as a temporary dev dependency.
- Run `dart run change_app_package_name:main <package-name>` after project creation.
- Remove `change_app_package_name` from `pubspec.yaml` after the rename succeeds.
- Keep `flutter_native_splash` and `flutter_launcher_icons` available as optional dev tooling with ready config files.
- When the user later provides splash or launcher assets, place them in the prepared asset paths, update the matching config, run the package command, and keep the config file in the project for future reuse.
