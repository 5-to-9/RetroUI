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

## Conventions

- SwiftUI-first; UIKit wrappers (`RetroUIKit`) only where precise tracking/animation justifies them.
- No hard-coded visual constants outside `RetroTheme` tokens. Reuse `RetroEffects` primitives (gloss/bevel/inner-shadow/noise/linen).
- Prefer `#Preview` macros next to every component for the Xcode canvas, plus a live entry in `Example/Sources/ComponentCatalogView.swift`.
- No third-party dependency without approval. To add one: declare it in `RetroUI/Tuist/Package.swift`, run `tuist install`, and reference it as `.external(name:)`.
- Deployment target is iOS 18.0; SWIFT_VERSION is 5.0 by default.

## Build troubleshooting

- If build or project-structure failures persist and the root cause is unclear, regenerate the Tuist project/workspace (`tuist generate`) and retry before concluding the issue is blocked.
- Run `xcodebuild` directly in the command string. Do not wrap it in `/bin/zsh -lc "..."` when invoking builds/tests.
- Avoid combining `xcodebuild` with log-filter pipes in the same command when approval reuse is important; run filtering as a separate follow-up command.
