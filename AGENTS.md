# Project Memory

- This repo is a SwiftUI design-system library (**RetroUI**, "Retina Classic" theme). There is no shipping app here; the `RetroUIExample` target is a dev/launchable host for previews, the component catalog, and testing.
- The authoritative design intent lives in `Brief/` and `docs/`. `Tokens/retina-classic-starter-tokens.json` is the calibration source — keep semantic token names, adjust central values, never patch per-view.
- Reference images under `References/` are visual evidence only. Never copy them into `Assets/` or compile them into the library. Every shipping asset needs a provenance record (see `docs/ASSET-PROVENANCE.md`).

## Toolchain

- Tools are pinned with `mise` (`mise.toml` at repo root): `tuist = "4.141.0"`. Xcode is pinned in `.xcode-version` (26.4).
- The Tuist project lives in `RetroUI/` (mirrors `Traffic/` and `StopScout/` layout: project files + `Tuist/` + modules + app).
- Run everything through mise so the pinned toolchain is used: `mise install` once after cloning.

## Common commands

```sh
# Resolve SPM deps (external packages in RetroUI/Tuist/Package.swift)
mise exec -- tuist install

# Generate the Xcode project/workspace (run after any Project.swift/Tuist change)
# AND after adding NEW source files — Tuist resolves Sources/** globs into concrete
# file references at generate time, so new files are silently skipped until then.
# NOTE: `tuist generate` opens Xcode by default (hence the --no-open); mise.toml
# also defaults TUIST_GENERATE_OPEN=false. Add `--open` only when you want it.
mise exec -- tuist generate --no-open

# Regenerate + open in Xcode (opt-in)
mise exec -- tuist generate --open

# Build the example app for the simulator
xcodebuild -workspace RetroUI/RetroUI.xcworkspace -scheme RetroUIExample \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' build

# Run all unit tests through the example scheme
xcodebuild test -workspace RetroUI/RetroUI.xcworkspace -scheme RetroUIExample \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

> **Never run `tuist generate` from the repo root.** Always run it from inside
> `RetroUI/` (the directory containing `Project.swift`). Running it from the
> root writes stray `RetroUI.xcodeproj`/`Workspace.xcworkspace` artifacts at
> the repo root that shadow the Swift Package (root `Package.swift`) — a stale
> one made `xcodebuild -scheme RetroUI` resolve the outdated Tuist project
> instead of the package. Delete any root-level `RetroUI.xcodeproj` and
> `Workspace.xcworkspace` if they appear.

## Conventions

- SwiftUI-first; UIKit wrappers (`RetroUIKit`) only where precise tracking/animation justifies them.
- No hard-coded visual constants outside `RetroTheme` tokens. Reuse `RetroEffects` primitives (gloss/bevel/inner-shadow/noise/linen).
- Every new component ships with a `#Preview` macro next to it, a live entry in the catalog, and tests (see "When adding a component").
- No third-party dependency without approval. To add one: declare it in `RetroUI/Tuist/Package.swift`, run `tuist install`, and reference it as `.external(name:)`. Approved so far: `SnapshotTesting` (test-only).
- Deployment target is iOS 18.0; SWIFT_VERSION is 5.0 by default.

## Testing

- Unit and snapshot tests use **Swift Testing** (`@Test`, `#expect`) with backtick
  function names — e.g. `@Test func `retro toggle flips its value`()`. No
  `XCTAssert*`, no `@Test("…")` display-name strings (the backtick name is the
  display name).
- **UI tests must stay XCTest** — Xcode aliases the `Testing` module to
  `_Testing_Unavailable` for `.uiTests` targets, so Swift Testing is
  unsupported in UI test bundles.
- Snapshot tests use `swift-snapshot-testing` (Point-Free). Renders are compared
  pixel-perfect against PNGs committed under `SnapshotTests/__Snapshots__/`.
  - Every snapshot is captured in **both light and dark appearance**
    (`*.light.png` and `*.dark.png`), because all colors are adaptive
    (`Color.adaptive(light:dark:)` on every token).
  - A new snapshot auto-records on first run and fails; re-run to verify. Force
    re-record by passing `record: .all` to `assertRetroSnapshot`.
  - Prefer automatic (`sizeThatFits`) sizing; pass `width`/`height` only for
    cards, chrome bars, canvas backgrounds, and accessibility-size composites.
  - Cover device layouts where they change rendering: `SnapshotTests/DeviceSnapshots.swift`
    snapshots chrome, linen, and cards at iPhone-landscape and iPad-landscape widths.
  - A snapshot that is all one color (or tiny) means the component renders
    nothing in the offscreen capture — e.g. a bare `Rectangle()` over a
    background paints opaque black; render the background view directly.
  - **Keep the README's "Visual snapshots" section in sync.** It renders a
    small set of representative fixtures inline in a Light/Dark table via
    relative-path `<img>` references (never copied or resized copies — the
    `__Snapshots__` PNGs are the single source of truth). Whenever you rename,
    delete, or substantially re-render a fixture that the README references,
    update both the `<img src>` and the `href` on the same row in the same
    commit; add a newly committed snapshot when it becomes a better
    representative, and drop one that no longer illustrates the current look.
    Verify every path resolves against `SnapshotTests/__Snapshots__/`.

## When adding a component

A component is not done until it has coverage in all three layers:

1. **Snapshot test** — add to the matching suite in `RetroUI/SnapshotTests/`
   (or a new suite). Cover its states (normal/pressed/selected/disabled/on/off),
   and a landscape/iPad width if it renders full-bleed. Record, then re-run to
   verify; add the PNG to the commit.
2. **UI test** — if the component is interactive (toggles, sliders, segmented
   control, rows with actions), exercise it in `Example/UITests/RetroUIExampleUITests.swift`
   (XCTest) by navigating into the relevant gallery and asserting the bound
   state changes.
3. **Catalog entry + preview** — add it to the relevant gallery in
   `Example/Sources/` and give it a `#Preview` in the library.

Run `mise exec -- tuist generate --no-open` after adding any new source file,
then the full `xcodebuild test ...` suite before finishing.

## Build troubleshooting

- If build or project-structure failures persist and the root cause is unclear, regenerate the Tuist project/workspace (`tuist generate`) and retry before concluding the issue is blocked.
- Run `xcodebuild` directly in the command string. Do not wrap it in `/bin/zsh -lc "..."` when invoking builds/tests.
- Avoid combining `xcodebuild` with log-filter pipes in the same command when approval reuse is important; run filtering as a separate follow-up command.
