# Architecture

Use this reference when creating a new project skeleton or adding a new feature.

## Project Shape

Default to a feature-first Flutter app:

```text
lib/
  core/
    di/
    navigation/
    styles/
    utils/
    widgets/
  features/
    auth/
    home/
    payments/
```

Within each feature, prefer:

```text
features/<feature_name>/
  data/
    datasources/
    models/
    repository/
  presentation/
    cubit/
    screens/
    widgets/
  utils/            # only when needed
```

## Layering Rules

- Put app-wide setup, shared UI primitives, and cross-cutting helpers in `core/`.
- Keep feature-specific models, repositories, cubits, screens, and widgets inside their feature folder.
- Keep repository interfaces and implementations together under `data/repository/`.
- Use remote datasources for Retrofit or Dio-backed API access.
- Avoid leaking API details directly into presentation.

## State Management Pattern

Prefer `Cubit` with sealed or class-based states.

Common naming pattern:

- `<Feature>Cubit`
- `<Feature>State`
- `<Feature>LoadingState`
- `<Feature>LoadedState`
- `<Feature>ErrorState`
- action-specific states when the flow needs them, such as `CouponAppliedState` or `FormSubmittedState`

Prefer:

- `BlocBuilder` for pure rendering
- `BlocListener` for one-off side effects
- `BlocConsumer` when a screen needs both

## Repository Pattern

Prefer this shape:

- repository interface in `data/repository/<feature>_repository.dart`
- implementation in `data/repository/<feature>_repository_impl.dart`
- datasource in `data/datasources/<feature>_remote_data_source.dart`

Use typed result aliases such as `ResultFuture<T>` and `ResultVoid` when the app already has them. When starting from scratch, keep the same spirit:

- return typed success or failure values
- avoid throwing raw exceptions into presentation
- convert transport or SDK exceptions into app-level failures

## Naming Guidance

- Use singular or domain-accurate feature names; avoid vague folders like `misc`.
- Keep screen names explicit: `PaymentScreen`, `TrainerDetailScreen`, `EditProfileScreen`.
- Keep widget names descriptive and local to the feature where possible.
- Use `routeName` constants on screens when the project follows that pattern.

## Feature Checklist

For a new feature, usually create:

1. data models
2. datasource interface or implementation
3. repository interface
4. repository implementation
5. cubit
6. states
7. screen
8. supporting widgets
9. DI registration
10. router entry

## What To Avoid

- Do not spread feature logic across `core/` unless it is truly shared.
- Do not bypass the repository layer for HTTP calls in widgets or cubits.
- Do not inline repeated styling and spacing values across screens.
- Do not add branding assumptions unless the user explicitly wants them.
