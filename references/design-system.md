# Design System

Use this reference when creating shared styles and reusable UI primitives.

## Styling Philosophy

The user's pattern favors centralized styling over ad hoc widget-level text styles and spacing.

Default to:

- `core/styles/app_font_size.dart`
- `core/styles/app_text_styles.dart`
- helper text widgets such as `appTextH1`, `appTextS1`, `appTextB1`
- shared containers and buttons in `core/widgets`
- `ScreenUtil`-based sizing for paddings, radii, icon sizes, and typography

## Typography

Keep typography organized into a small scale, for example:

- headings: `h1`, `h2`, `h3`
- subtitles: `s1`, `s2`, `s3`
- body: `b1`, `b2`

Expose both raw `TextStyle` values and helper widgets when it improves speed and consistency.

## Colors And Branding

For this starter skill, keep the theme neutral:

- use placeholder palette names such as `AppPalette.background`, `AppPalette.primary`, `AppPalette.textPrimary`
- avoid hardcoding product-specific asset names, font names, or copy
- make font families and colors easy to swap in one place

If the user asks for a branded variant later, adapt the palette and asset bundle without changing the architecture.

## Shared Widgets

Prefer small, reusable primitives such as:

- `PrimaryButton`
- `AppAlertDialog`
- `AppModalBottomSheet`
- labeled form-field wrappers
- error or empty-state widgets

Keep shared widgets visually opinionated enough to reduce duplication, but not tied to one brand.

## Layout And Responsiveness

Prefer:

- `ScreenUtil` sizing helpers like `.w`, `.h`, `.sp`, `.r`
- shared spacing constants when repeated values appear across screens
- scrollable layouts with clear scaffold/background ownership

## Localization

Keep strings localization-friendly:

- use translation keys when the app already uses localization
- avoid embedding lots of hardcoded display text in widgets
- if starting from scratch, include localization hooks but keep example strings simple
