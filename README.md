# RetroUI

A reusable, SwiftUI-first **Retina Classic** design-system project: iOS 6 system UI as the base, with restrained iOS 4–5 tactile depth and modern accessibility/interaction behavior.

## Visual snapshots

The committed snapshot fixtures under `RetroUI/SnapshotTests/__Snapshots__/` are the
authoritative visual record of the library. The table below renders a few
representative fixtures — the iOS 6 Settings whole-screen reference, the music
player reference, the `RetroScreen` scaffold, the grouped card, and the toggle —
in both light and dark appearance. Click any image to open the full-size file.

| | Light | Dark |
|:---:|:---:|:---:|
| **Settings reference**<br><sub>blue chrome, linen, grouped cards</sub> | <a href="RetroUI/SnapshotTests/__Snapshots__/ReferenceSnapshots/settings-reference-renders.light.png"><img src="RetroUI/SnapshotTests/__Snapshots__/ReferenceSnapshots/settings-reference-renders.light.png" width="360" alt="Settings reference, light appearance"></a> | <a href="RetroUI/SnapshotTests/__Snapshots__/ReferenceSnapshots/settings-reference-renders.dark.png"><img src="RetroUI/SnapshotTests/__Snapshots__/ReferenceSnapshots/settings-reference-renders.dark.png" width="360" alt="Settings reference, dark appearance"></a> |
| **Music player reference**<br><sub>dark media treatment</sub> | <a href="RetroUI/SnapshotTests/__Snapshots__/ReferenceSnapshots/music-player-reference-renders.light.png"><img src="RetroUI/SnapshotTests/__Snapshots__/ReferenceSnapshots/music-player-reference-renders.light.png" width="360" alt="Music player reference, light appearance"></a> | <a href="RetroUI/SnapshotTests/__Snapshots__/ReferenceSnapshots/music-player-reference-renders.dark.png"><img src="RetroUI/SnapshotTests/__Snapshots__/ReferenceSnapshots/music-player-reference-renders.dark.png" width="360" alt="Music player reference, dark appearance"></a> |
| **Pinstripe Classic**<br><sub>painted bar, icon well, switches and selection</sub> | <a href="RetroUI/SnapshotTests/__Snapshots__/ScaffoldSnapshots/pinstripe-controls-320.light.png"><img src="RetroUI/SnapshotTests/__Snapshots__/ScaffoldSnapshots/pinstripe-controls-320.light.png" width="320" alt="Pinstripe Classic, light"></a> | <a href="RetroUI/SnapshotTests/__Snapshots__/ScaffoldSnapshots/pinstripe-controls-320.dark.png"><img src="RetroUI/SnapshotTests/__Snapshots__/ScaffoldSnapshots/pinstripe-controls-320.dark.png" width="320" alt="Pinstripe Classic, dark"></a> |
| **RetroScreen scaffold**<br><sub>chrome, title, back button</sub> | <a href="RetroUI/SnapshotTests/__Snapshots__/ScaffoldSnapshots/retro-screen-renders-chrome-with-title-and-content.light.png"><img src="RetroUI/SnapshotTests/__Snapshots__/ScaffoldSnapshots/retro-screen-renders-chrome-with-title-and-content.light.png" width="360" alt="RetroScreen scaffold, light appearance"></a> | <a href="RetroUI/SnapshotTests/__Snapshots__/ScaffoldSnapshots/retro-screen-renders-chrome-with-title-and-content.dark.png"><img src="RetroUI/SnapshotTests/__Snapshots__/ScaffoldSnapshots/retro-screen-renders-chrome-with-title-and-content.dark.png" width="360" alt="RetroScreen scaffold, dark appearance"></a> |
| **Grouped card**<br><sub>card, borders, separators</sub> | <a href="RetroUI/SnapshotTests/__Snapshots__/GroupedListSnapshots/grouped-card-with-rows-renders.light.png"><img src="RetroUI/SnapshotTests/__Snapshots__/GroupedListSnapshots/grouped-card-with-rows-renders.light.png" width="360" alt="Grouped card with rows, light appearance"></a> | <a href="RetroUI/SnapshotTests/__Snapshots__/GroupedListSnapshots/grouped-card-with-rows-renders.dark.png"><img src="RetroUI/SnapshotTests/__Snapshots__/GroupedListSnapshots/grouped-card-with-rows-renders.dark.png" width="360" alt="Grouped card with rows, dark appearance"></a> |
| **Toggle (on)**<br><sub>glossy capsule switch</sub> | <a href="RetroUI/SnapshotTests/__Snapshots__/ControlSnapshots/toggle-renders-in-its-on-state.light.png"><img src="RetroUI/SnapshotTests/__Snapshots__/ControlSnapshots/toggle-renders-in-its-on-state.light.png" width="360" alt="Toggle in its on state, light appearance"></a> | <a href="RetroUI/SnapshotTests/__Snapshots__/ControlSnapshots/toggle-renders-in-its-on-state.dark.png"><img src="RetroUI/SnapshotTests/__Snapshots__/ControlSnapshots/toggle-renders-in-its-on-state.dark.png" width="360" alt="Toggle in its on state, dark appearance"></a> |

The images render the actual committed fixtures via relative paths —
the `__Snapshots__` directory remains the single source of truth that the snapshot
tests assert against. Keep the table in sync with the fixtures (see `AGENTS.md`).

## Decisions locked so far

- **Scope:** generic theme library; no music, radio, playback, album-art, or product-specific concepts.
- **Reference split:** 75% iOS 6 system UI, 20% iOS 4–5 tactile depth, 5% modern simplification.
- **Typography:** use the platform-installed `Helvetica Neue` family by name. Do not bundle a font binary.
- **Textures/chrome:** include original, recreated assets where they earn their keep. The files under `References/` are strictly visual evidence and must never ship.
- **Asset rights:** do not extract, copy, or redistribute Apple artwork. Recreate every shipping asset and document its provenance.

## Contents

- `Brief/` — the supplied reference-pack brief, preserved verbatim.
- `Tokens/` — supplied starter calibration tokens.
- `References/` — curated, reference-only iOS 6 imagery plus its source manifest.
- `docs/` — decisions, implementation boundaries, image catalogue, and asset backlog.
- `Assets/` — intentionally empty shipping-asset locations, ready for original recreations.
- `scripts/` — repeatable reference-image fetcher.
- `RetroUI/` — the Tuist project: library modules + launchable example app.

Read `docs/DESIGN-DECISIONS.md`, then `docs/REFERENCE-CATALOG.md`, before implementation.

## Installing RetroUI

RetroUI is distributed as a Swift Package (the root `Package.swift`), while it
is developed through the Tuist project in `RetroUI/`. Both build systems compile
the same sources, including the `RetroUI` umbrella module.

```swift
dependencies: [
    .package(url: "https://github.com/5-to-9/RetroUI.git", from: "0.1.0")
]
```

Add the product to your app target:

```swift
.product(name: "RetroUI", package: "RetroUI"),
```

A single `import RetroUI` re-exports every subsystem (`RetroTheme`,
`RetroEffects`, `RetroStyles`, `RetroComponents`, `RetroUIKit`).

Every host app must set `UIDesignRequiresCompatibility` to `true` in its
Info.plist to disable iOS 26 Liquid Glass chrome. See
`docs/DESIGN-DECISIONS.md`.

## Tuist project (`RetroUI/`)

Generated from `RetroUI/Project.swift`. Targets:

- **Library modules** (dynamic frameworks under `RetroUI/Modules/`):
  - `RetroTheme` — semantic tokens: colors, metrics, typography, texture, motion + `retroTheme(...)` environment.
  - `RetroEffects` — rendering primitives: gloss, bevel, inner shadow, deterministic noise, linen background, opt-in surface reflections.
  - `RetroStyles` — `RetroButtonStyle`, `RetroBarButtonStyle`, `RetroToggleStyle`, `RetroSlider`.
  - `RetroComponents` — navigation/tab-bar chrome, grouped cards, list rows, icon wells, disclosure, segmented control, search field.
  - `RetroUIKit` — `UIViewRepresentable` wrappers (`RetroSwitchControl`, `RetroSliderControl`) for the controls that need native tracking.
- **`RetroUIExample` app** (`RetroUI/Example/`) — a launchable host whose `ComponentCatalogView` renders every component live; each component also ships its own `#Preview` for the Xcode canvas.
- Each module has an XCTest target with smoke tests (deterministic-noise, token, constructibility checks).

## Toolchain and setup

Pinned via `mise` (`mise.toml`): `tuist = "4.141.0"`. Xcode is pinned in `.xcode-version`.

```sh
mise install                 # install the pinned toolchain (first clone only)
mise exec -- tuist install   # resolve SPM deps (RetroUI/Tuist/Package.swift)
mise exec -- tuist generate --no-open  # (re)generate the workspace after Project.swift changes
mise exec -- tuist generate --open     # generate and open in Xcode (opt-in)
```

`tuist generate` opens Xcode by default, so the standard command uses `--no-open`
(also defaulted via `TUIST_GENERATE_OPEN=false` in `mise.toml`). Pass `--open` only
when you want it.

`*.xcodeproj` / `*.xcworkspace` are generated and gitignored — commit `Project.swift` and friends, not the generated projects.

Build and test:

```sh
xcodebuild -workspace RetroUI/RetroUI.xcworkspace -scheme RetroUIExample \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' build

xcodebuild test -workspace RetroUI/RetroUI.xcworkspace -scheme RetroUIExample \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

Testing: unit and snapshot tests use **Swift Testing** (`@Test`/`#expect`) with
backtick function names; UI tests use XCTest (Swift Testing is unavailable in
`.uiTests` bundles). Snapshot tests use Point-Free's `swift-snapshot-testing`
against committed PNGs in `RetroUI/SnapshotTests/__Snapshots__/` — new snapshots
auto-record on first run, then assert on re-run. See `AGENTS.md`.

The only approved third-party dependency is `SnapshotTesting` (test-only);
declare any new one in `RetroUI/Tuist/Package.swift` and reference it with
`.external(name:)`.

### iOS 26 Liquid Glass

RetroUI reproduces the pre-iOS 7 aesthetic, so iOS 26 Liquid Glass system chrome must be disabled in every host app. Set `UIDesignRequiresCompatibility` to `true` in the app's Info.plist (the example app already does). There is no runtime API — the opt-out is app-wide and unconditional. See `docs/DESIGN-DECISIONS.md`.

### Full-width scrolling headers

Use the optional `header:` builder on `RetroScreen` for a banner that scrolls
under the navigation bar. Its container spans the available safe width;
the body retains the theme’s normal top, horizontal and bottom insets.
Keep text padding inside the banner and apply its background after expanding.
For persistent controls, use a safe-area inset instead. Existing content-only
calls need no changes. See Scaffolds & Layout in the example app.

```swift
RetroScreen("Directory") {
    Text("Featured").frame(maxWidth: .infinity).background(.thinMaterial)
} content: {
    RetroGroupedSection(title: "People") {
        RetroListRow(title: "Jane Appleseed")
    }
}
```

### Pinstripe Classic

Use `.retroTheme(.pinstripeClassic)` on a navigation stack for the opt-in
utility treatment. It keeps SwiftUI navigation and dismiss actions, but
`RetroScreen` hides the system navigation bar and paints its own safe-area
inset. This prevents newer system materials from surrounding the buttons.
For a custom centered title and a single trailing action use `barItems` on
the screen **before** other view modifiers. Give the action a 44 pt hit
area and its own accessibility label. Ordinary system toolbar items are not
visible in this style. Keep `.retinaClassic` (the default) for native toolbars.

```swift
NavigationStack {
    RetroScreen("Directory", showsBackButton: false) {
        RetroGroupedSection(title: "Filters") {
            Toggle("Favorites", isOn: $favorites).toggleStyle(.retro)
        }
    }
    .barItems {
        RetroNavigationTitle("Directory")
    } trailing: {
        Button(action: edit) {
            Image(systemName: "pencil").frame(width: 44, height: 44)
        }
        .foregroundStyle(.white)
        .accessibilityLabel("Edit")
    }
}
.retroTheme(.pinstripeClassic)
```

This variant also supplies adaptive pinstripes and grouped surfaces, colored
icon wells, wrapping list labels, a padded switch row and blue selected
segments. Do not double-pad switch rows. Give a two-line `RetroSegment`
a stable ID and a full `accessibilityLabel` when abbreviating the visible
text. Allow 44 pt per segment; use a horizontal scroll fallback on narrow
screens. The generic controls do not interpret dates or know about a host’s
data. See Scaffolds & Layout and the 320/844 pt light/dark snapshot pairs.

### Insets in resizable windows

Resolve gutters from the **available safe width**, not the physical screen
or an iPad model. Recompute from the base theme on resize or rotation:

```swift
var theme = RetroTheme.pinstripeClassic.fittingScreen(
    width: availableWidth, maximumContentWidth: 1120, minimumGutter: 24
)
theme.metrics.spacing.sectionTitleInset = 0
```

Install this value with `.retroTheme(theme)`. The maximum bounds the inset
body, not the background or full-width header. Use the resolved
`theme.metrics.spacing.screenHorizontal` once for header or footer content;
do not apply it again inside the already inset body. A nil section title
inset retains the standard small indentation; zero aligns titles with card
edges. Keep side-safe areas clear of interactive content even when painting
the navigation material under them. The host owns column count and when to
stack controls, including at accessibility text sizes.


### Optional surface reflections

Inject a stable `RetroLightSource` with `.retroLightSource(source)` on a container. Set its `tilt` to a normalized screen-space point (positive right/down), or nil for the original static finish. The host owns input, sampling and lifecycle. Gloss, metal slider tracks and thumbs, segmented controls, switches, icon wells and painted navigation chrome respond automatically. Brushed plates reflect a bright band and dark flanks, turned surfaces rotate paired highlights, and glossy keys carry a moving ridge. For custom surfaces, use `.retroReflection(.brushedMetal)`, `.turnedMetal`, `.glass` or `.gloss` **before** clipping. Reduce Motion suppresses the effect. The Media gallery shows fixed examples.
