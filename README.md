# RetroUI

A reusable, SwiftUI-first **Retina Classic** design-system project: iOS 6 system UI as the base, with restrained iOS 4–5 tactile depth and modern accessibility/interaction behavior.

## Visual snapshots

The committed snapshot fixtures under `RetroUI/SnapshotTests/__Snapshots__/` are the
authoritative visual record of the library, captured in both light and dark
appearances. A few representative examples — the links point at the `.light.png`
fixtures, each with a matching `*.dark.png`:

- **[iOS 6 Settings reference](RetroUI/SnapshotTests/__Snapshots__/ReferenceSnapshots/settings-reference-renders.light.png)** — the flagship whole-screen look: blue navigation chrome, linen canvas, grouped cards, glossy icon wells, and a working Airplane Mode switch.
- **[Music player reference](RetroUI/SnapshotTests/__Snapshots__/ReferenceSnapshots/music-player-reference-renders.light.png)** — the dark media treatment with brushed-metal sliders and a scrubbing progress bar.
- **[RetroScreen scaffold](RetroUI/SnapshotTests/__Snapshots__/ScaffoldSnapshots/retro-screen-renders-chrome-with-title-and-content.light.png)** — a composed screen: chrome with an embossed title, arrow back button, and grouped content.
- **[Grouped card with rows](RetroUI/SnapshotTests/__Snapshots__/GroupedListSnapshots/grouped-card-with-rows-renders.light.png)** — the grouped-list surface: white card, dark outer stroke, inner highlight, and separators.
- **[Toggle in its on state](RetroUI/SnapshotTests/__Snapshots__/ControlSnapshots/toggle-renders-in-its-on-state.light.png)** — a signature control: glossy blue capsule track and near-full-height thumb.

These are plain links to the fixtures, not copies — the single source of truth is
the `__Snapshots__` directory that the snapshot tests assert against. Keep the list
in sync with the fixtures (see `AGENTS.md`).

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
    .package(url: "https://github.com/niksawtschuk/RetroUI.git", from: "0.1.0")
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
  - `RetroEffects` — rendering primitives: gloss, bevel, inner shadow, deterministic noise, linen background.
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
