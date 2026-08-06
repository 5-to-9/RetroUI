/// The RetroUI public umbrella.
///
/// Importing `RetroUI` re-exports every subsystem so consumers need a single
/// import statement:
///
/// ```swift
/// import RetroUI
/// ```
///
/// This exposes:
/// - `RetroTheme` — semantic tokens and the `retroTheme(_:)` environment.
/// - `RetroEffects` — gloss, bevel, inner shadow, noise, linen background.
/// - `RetroStyles` — button/toggle styles and the custom slider.
/// - `RetroComponents` — chrome, grouped cards, list rows, controls.
/// - `RetroUIKit` — `UIViewRepresentable` wrappers for native tracking.
@_exported import RetroTheme
@_exported import RetroEffects
@_exported import RetroStyles
@_exported import RetroComponents
@_exported import RetroUIKit
