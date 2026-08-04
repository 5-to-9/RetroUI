# RetroUI

A reusable, SwiftUI-first **Retina Classic** design-system project: iOS 6 system UI as the base, with restrained iOS 4–5 tactile depth and modern accessibility/interaction behavior.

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

Read `docs/DESIGN-DECISIONS.md`, then `docs/REFERENCE-CATALOG.md`, before implementation.
