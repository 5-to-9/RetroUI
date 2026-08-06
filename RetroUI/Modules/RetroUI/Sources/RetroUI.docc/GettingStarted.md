# Getting Started

Install RetroUI, adopt the theme, and compose your first retro screen.

## Install with Swift Package Manager

Add the package URL to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/niksawtschuk/RetroUI.git", from: "0.1.0")
],
targets: [
    .target(
        name: "MyApp",
        dependencies: [
            .product(name: "RetroUI", package: "RetroUI")
        ]
    )
]
```

Or add it through Xcode: **File → Add Package Dependencies…**, paste the URL,
and link the **RetroUI** product to your app target. A single
`import RetroUI` exposes the entire design system.

> Important: RetroUI reproduces the pre-iOS 7 aesthetic, so iOS 26 Liquid Glass
> system chrome must be disabled in every host app. Add the
> `UIDesignRequiresCompatibility` Info.plist key set to `true` in your app
> target. There is no runtime API to toggle it — the opt-out is app-wide and
> unconditional.

## Adopt the theme

Install the default Retina Classic theme once at the root of your app:

```swift
import SwiftUI
import RetroUI

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .retroTheme(.retinaClassic)
        }
    }
}
```

Every component reads `@Environment(\.retroTheme)`, so a custom theme
replaces the default anywhere in the hierarchy without touching views.

## Compose a screen

Use ``RetroScreen`` for the chrome, canvas, and back-button scaffolding, then
fill it with grouped lists of rows:

```swift
struct ProfileView: View {
    var body: some View {
        RetroScreen("Profile") {
            RetroGroupedSection(title: "Profile") {
                RetroRows {
                    RetroListRow(title: "Name", value: "Jane Appleseed")
                    RetroListRow(title: "Notifications", accessory: .disclosure)
                }
            }
        }
    }
}
```

``RetroRows`` inserts separators between rows automatically, so you never
hand-place ``RetroSeparator`` between entries.

## Style native controls

RetroUI exposes Apple-style style protocols, so native controls keep their
semantics while wearing the classic material:

```swift
Button("Save") { save() }
    .buttonStyle(.retro)

Toggle("Notifications", isOn: $notifications)
    .toggleStyle(.retro)
```

## A note on SwiftUI controls vs. UIKit wrappers

- ``RetroSlider`` and ``RetroToggleStyle`` are the primary, SwiftUI-native
  controls.
- ``RetroSliderControl`` and ``RetroSwitchControl`` (in `RetroUIKit`) wrap the
  underlying UIKit controls and exist only for the few cases where native
  touch tracking matters more than the hand-rolled rendering. Prefer the
  SwiftUI controls unless you hit a specific tracking limitation.
