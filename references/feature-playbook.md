# Feature Playbook

Use this checklist when adding a feature to an existing app or when expanding the starter scaffold.

## 1. Name The Feature

- Pick a domain-specific feature name.
- Create `data/` and `presentation/` folders under `lib/features/<feature_name>/`.

## 2. Model The Data

- Add request or response models when the feature talks to APIs.
- Keep serialization concerns in models, not in widgets or cubits.

## 3. Add Datasource And Repository

- Add a datasource when the feature has remote or storage access.
- Add a repository interface plus implementation to shield presentation from transport details.

## 4. Add Cubit And States

- Create `<Feature>Cubit`.
- Create a paired `<Feature>State` file.
- Start with loading, loaded, and error states; add action-specific states only when needed.

## 5. Build The Screen

- Create a screen with a route constant.
- Obtain the cubit from `get_it` or inject it with `BlocProvider`.
- Use `BlocConsumer` when the screen needs rendering plus side effects like snackbars or navigation.

## 6. Build Supporting Widgets

- Keep widgets small and feature-local.
- Move repeated sections into `presentation/widgets/`.
- Reuse shared widgets from `core/widgets/` before creating new primitives.

## 7. Wire DI

- Register datasource, repository, and cubit in the app's service locator.
- Use `registerFactoryParam` for route-driven runtime values.

## 8. Wire Routing

- Add the route to the central router.
- Pass strongly understood `extra` payloads when needed.

## 9. Add Overlay UX

- Use shared sheet, dialog, and loading helpers.
- Avoid repeating raw modal setup in each screen.

## 10. Sanity-Check Output

Verify that the new feature:

- matches the feature-first folder structure
- uses shared styles/widgets instead of inline duplication
- uses `Cubit` and repository layers cleanly
- keeps branding neutral unless the user asked for custom branding
