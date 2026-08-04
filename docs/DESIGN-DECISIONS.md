# Design decisions

## Theme

**Retina Classic** is a general-purpose system theme, not an iOS emulator and not a music-player skin.

- Base language: iOS 6 Settings-style system UI.
- Tactile depth: restrained gloss, bevel, inner highlight/shadow, and pressed displacement.
- Modern requirements: native control semantics, Dynamic Type, VoiceOver, RTL, keyboard/pointer focus, Reduce Motion, increased contrast, and 44pt minimum hit targets.

## Typography

Use the system-installed Helvetica Neue family directly; no font file is bundled.

```swift
Font.custom("HelveticaNeue", size: 17, relativeTo: .body)
Font.custom("HelveticaNeue-Medium", size: 15, relativeTo: .subheadline)
Font.custom("HelveticaNeue-Bold", size: 20, relativeTo: .headline)
```

These are working names to validate in the target runtime before committing APIs. The future typography API uses semantic roles (`navigationTitle`, `rowTitle`, `rowValue`, `sectionHeader`, `buttonLabel`, `caption`) and always scales relative to a text style.

Avoid Thin, UltraLight, and Rounded variants for the default Retina Classic theme.

## Textures and image-backed chrome

Shipping assets are allowed and expected where an original resizable image produces a more faithful or more maintainable result than layered gradients. Every shipping asset must be newly created for this project and have provenance recorded.

The first required original recreations are listed in `docs/ASSET-RECREATION-BACKLOG.md`.

## Product boundary

The future music/live-radio app composes RetroUI but is not represented here. Playback controls, station/live indicators, album art, radio-specific materials, and product typography belong to that app, not this package.
