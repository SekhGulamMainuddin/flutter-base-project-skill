# Project Customization

Use this reference when creating a new Flutter app from the starter or when the user later asks to change package name, splash screen, or launcher icons.

## Package Name Is Mandatory

For every new project created with this skill:

1. Ask for the final package name before setup is considered complete.
2. Add `change_app_package_name` under `dev_dependencies`.
3. Run `flutter pub get`.
4. Run:

```bash
dart run change_app_package_name:main com.example.app
```

Platform-specific variants are also supported:

```bash
dart run change_app_package_name:main com.example.app --android
dart run change_app_package_name:main com.example.app --ios
```

After the rename succeeds:

1. remove `change_app_package_name` from `pubspec.yaml`
2. run `flutter pub get` again
3. verify the package or bundle identifier in platform files if the app has custom overrides

The package page says the tool updates Android manifest files, Gradle, `MainActivity`, directory structure, and iOS product bundle identifier, but custom `CFBundleIdentifier` overrides may still need manual updates.

## Splash Screen Is Optional

When the user wants a splash screen:

1. ask for the splash image asset and any background color or dark-mode variants
2. place splash assets in a prepared path such as `assets/branding/splash.png`
3. keep configuration in `flutter_native_splash.yaml`
4. run:

```bash
flutter pub get
dart run flutter_native_splash:create
```

If a non-default config file path is used:

```bash
dart run flutter_native_splash:create -p path/to/flutter_native_splash.yaml
```

To revert:

```bash
dart run flutter_native_splash:remove
```

Important notes from the package docs:

- Android 12+ needs its own `android_12` configuration block
- either `color` or `background_image` is required for the general background, but not both together
- image assets should be PNGs sized for high density

## Launcher Icon Is Optional

When the user wants launcher icons:

1. ask for the launcher-icon image and whether adaptive Android icons are needed
2. place the asset in a prepared path such as `assets/branding/launcher_icon.png`
3. keep configuration in `flutter_launcher_icons.yaml`
4. run:

```bash
flutter pub get
dart run flutter_launcher_icons
```

The package can also generate a starter config automatically:

```bash
dart run flutter_launcher_icons:generate
```

If a custom config filename is used:

```bash
dart run flutter_launcher_icons -f flutter_launcher_icons.yaml
```

Useful options from the package docs:

- `android: "launcher_icon"` keeps control over Android output naming
- `ios: true` replaces the default iOS icon set
- adaptive icons require both `adaptive_icon_background` and `adaptive_icon_foreground`
- Android 13 themed icons can use `adaptive_icon_monochrome`

## Asset Placement Rules

Prefer keeping branding assets under:

```text
assets/
  branding/
    splash.png
    splash_dark.png
    launcher_icon.png
    adaptive_foreground.png
    adaptive_background.png
```

Update `pubspec.yaml` assets as needed before running the commands.
