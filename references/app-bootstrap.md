# App Bootstrap

Use this reference when creating the app entrypoint and shared setup.

## Entry Flow

Mirror this startup order:

1. `WidgetsFlutterBinding.ensureInitialized()`
2. initialize platform services such as Firebase if required
3. set global Flutter and async error handlers
4. call a central `initApp()` function
5. run `MainApp`

Keep `main.dart` thin. Push setup work into `core/init_app.dart` and smaller helpers.

## `initApp()` Responsibilities

Prefer `initApp()` to handle:

- localization initialization
- orientation locks if the product wants them
- local storage or Hive bootstrapping
- service locator registration
- router initialization
- package info or environment setup
- notification or analytics setup when required

## Dependency Registration

Prefer `get_it` and centralize registrations in one place, usually:

- `core/init_app.dart`, or
- `core/di/service_locator.dart` called by `initApp()`

Registration order should flow from infrastructure to features:

1. shared SDK instances
2. services and interceptors
3. datasources
4. repositories
5. cubits

Use:

- `registerLazySingleton` for shared services
- `registerFactory` for cubits that should be recreated
- `registerFactoryParam` when a cubit or service needs route/runtime parameters

## Recommended Core Packages

Use only what the task needs, but the user's normal stack is:

- `flutter_bloc` and `bloc`
- `get_it`
- `go_router`
- `flutter_screenutil`
- `easy_localization`
- `dio`
- `retrofit`
- `json_annotation`
- `equatable`
- `flutter_gen_runner`
- `build_runner`

For new app bootstrapping with this skill, also account for:

- `change_app_package_name` as a temporary dev dependency used only to apply the final package name
- `flutter_native_splash` as optional splash tooling
- `flutter_launcher_icons` as optional launcher-icon tooling

## `MainApp` Pattern

Keep `MainApp` responsible for:

- wrapping localization
- wrapping `ScreenUtilInit`
- configuring `MaterialApp.router`
- wiring the `GoRouter`
- providing the app theme

Prefer a neutral base theme with:

- one body font family
- explicit page transitions
- app bar, scrollbar, and checkbox theme overrides
- shared colors and text styles from `core/styles`

## Starter Defaults

When bootstrapping a new app from this skill:

- require the package name before finishing setup
- add the temporary package-name dependency, run the rename command, then remove it
- keep Firebase optional unless the user asks for it
- keep generated asset/color/font hooks prepared in `pubspec.yaml`
- keep splash and launcher icon config stubs ready even if the user does not provide assets yet
- keep placeholder app name and package imports easy to rename
- avoid copying any product-specific environment values
