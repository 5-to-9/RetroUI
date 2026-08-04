# Curated reference catalogue

All files under `References/` are **reference-only**. They are excluded from shipping assets and exist to support matched screenshot review. Their sources are recorded in `References/sources.json`.

## Theme-library authorities

| Reference | Local file | Use it for | Do not use it for |
|---|---|---|---|
| iOS 6 Settings whole screen | `MartinNobel/ios6-settings.png` | grouped content density, linen canvas, separators, row hierarchy | fixed current-device layout or copied artwork |
| iOS 6 navigation bar | `Apple/navigation-bar-ios6.png` | blue chrome gradient, title placement, shadow | source artwork |
| iOS 6 tab bar | `Apple/tab-bar-ios6.png` | dark gloss, selected well, label/icon hierarchy | app tab icon design |
| iOS 6 bordered bar buttons | `Apple/bordered-bar-buttons-ios6.png` | normal/pressed dimensional construction | button text/copy |
| iOS 6 grouped table | `Apple/grouped-table-settings-ios6.png` | card/row geometry, selection, separators, accessories | full-screen proportions |
| iOS 6 controls | `Apple/{rounded-button,segmented-control,slider,switch,progress-view,text-fields}-ios6.png` | control-specific construction and state details | native behavior or obsolete hit targets |
| iOS 6 alerts/action sheet | `Apple/{alert,action-sheet}-ios6.png` | later temporary-surface implementation | modern system alert semantics |

## Product composition authority

`MartinNobel/ios6-music-player.png` is the sole whole-screen music-product reference. It may inform the relationship among media artwork, metadata, transport, and progress—but never establishes the RetroUI public API or its shipping assets.

## Texture/chrome research authority

`TextureSpecs/iad-ios5-asset-map.md` records the archived Apple iAd stylesheet’s asset names and cap-inset behavior. It is a reconstruction specification only; it is not a license or source of shippable artwork.
