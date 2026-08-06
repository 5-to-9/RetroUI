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

## Liquid Glass opt-out

iOS 26 introduced Liquid Glass as the system-wide design language. RetroUI reproduces the pre-iOS 7 aesthetic, so Liquid Glass system chrome (navigation bars, tab bars, toolbars, sheets, keyboards, controls) must be disabled.

Apple's sanctioned mechanism is the `UIDesignRequiresCompatibility` Info.plist key:

```xml
<key>UIDesignRequiresCompatibility</key>
<true/>
```

Set it to `true` in every host app that adopts RetroUI. There is no public runtime API to toggle it, so the opt-out is unconditional and app-wide by design. The example app (`RetroUIExample`) already sets this key; the Tuist project comment marks it as a consumer requirement.

This is a compatibility measure and should be re-verified when the system appearance evolves: if Apple changes or removes the key, evaluate whether RetroUI's own chrome is sufficient or whether the system surfaces need explicit materials.

## Product boundary

The future music/live-radio app composes RetroUI but is not represented here. Playback controls, station/live indicators, album art, radio-specific materials, and product typography belong to that app, not this package.

## SwiftUI controls vs. UIKit wrappers

RetroUI ships one primary SwiftUI-native control for each interaction, plus an optional UIKit wrapper where precise native tracking or animation matters:

- **Primary (use these):** `RetroToggleStyle` (`.toggleStyle(.retro)`), `RetroSlider`, `RetroSegmentedControl`, `RetroProgressView`, `RetroSearchField`.
- **Opt-in wrappers (`RetroUIKit`):** `RetroSwitchControl`, `RetroSliderControl`. These wrap the underlying UIKit controls and exist only for the rare case where the native control's touch tracking or animation behavior is required. Prefer the SwiftUI control unless a specific tracking limitation is hit.

The gallery shows both so the difference is easy to evaluate; the SwiftUI controls are the default choice.
