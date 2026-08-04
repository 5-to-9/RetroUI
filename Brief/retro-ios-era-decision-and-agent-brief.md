# Retro iOS Reference Pack

## Era decision, visual reference catalogue, and coding-agent brief

**Recommended direction:** **Retina Classic** — iOS 6 system UI as the base, with a restrained amount of iOS 4–5 tactile depth and modern interaction/accessibility underneath.

**Suggested influence split**

- 75% iOS 6 system UI
- 20% iOS 4–5 tactile rendering
- 5% modern simplification

This should feel unmistakably pre-iOS 7 without becoming an emulator, jailbreak theme, or collection of unrelated nostalgic effects.

---

## 1. Era decision

| Era | Visual identity | Best suited to | Main drawback |
|---|---|---|---|
| iPhone OS 1–3 | Strong blue chrome, pinstripes, black glossy tab bars, compact layouts | Explicit first-generation iPhone nostalgia | Can feel like 2008 Web 2.0; original geometry is cramped on current devices |
| iOS 4–5 | Peak gloss, bevels, textures, stitched or metallic materials, dimensional controls | Music, media, playful, enthusiast, or highly branded apps | Visually busy; expensive to reproduce coherently |
| iOS 6 system UI | Mature blue-grey chrome, grouped cards, polished controls, clearer hierarchy | Utilities, transit, productivity, finance, and information apps | Less theatrical than peak skeuomorphism |
| iOS 6 app-specific | Notes paper/leather, Game Center felt/wood, Voice Memos metal | One app with a strong physical metaphor | Not a general-purpose system; metaphors clash when mixed |

### Decision

Use **iOS 6 Settings-style system UI** as the default language. Borrow the richer gloss and physical pressed states of iOS 4–5, but use no more than one app-specific material (for example brushed metal, paper, or stitched leather).

The result should preserve current safe areas, Dynamic Type, VoiceOver, localization, keyboard/pointer support, and platform-standard interaction behaviour.

---

## 2. High-quality reference catalogue

Use references in this order: Apple component references for geometry and states; real-device screenshots for whole-screen composition; runnable/code recreations for implementation ideas.

### A. Primary component references

#### Apple — archived iOS 7 UI Transition Guide

These pages compare iOS 6 and iOS 7 components side by side. They are the best surviving component-level references for proportions, states, and the appearance of standard controls.

- [Bars and Bar Buttons](https://developer.apple.com/library/archive/documentation/UserExperience/Conceptual/TransitionGuide/Bars.html) — navigation bars, back and bar buttons, tab bars, toolbars, search/scope bars
- [Content Views](https://developer.apple.com/library/archive/documentation/UserExperience/Conceptual/TransitionGuide/ContentViews.html) — tables, editing controls, disclosure/checkmark accessories, collection and scroll views
- [Controls](https://developer.apple.com/library/archive/documentation/UserExperience/Conceptual/TransitionGuide/Controls.html) — buttons, switches, sliders, segmented controls, text fields, pickers, progress views
- [Temporary Views](https://developer.apple.com/library/archive/documentation/UserExperience/Conceptual/TransitionGuide/TempViews.html) — alerts, action sheets, modal presentation
- [Supporting iOS 6](https://developer.apple.com/library/archive/documentation/UserExperience/Conceptual/TransitionGuide/SupportingEarlieriOS.html) — layout and asset differences
- [Complete archived PDF](https://blog.thiebault.be/wp-content/uploads/2014/03/IOS7-TransitionGuide.pdf) — convenient offline-style overview if individual archive pages fail

**How to use:** treat screenshots as visual evidence, not as pixel-perfect dimensions for a current device. Measure relationships (bar height vs. title, corner radius vs. row height, border vs. highlight) and adapt them to current safe areas and accessibility sizes.

### B. Whole-screen references

#### Martin Nobel — iOS 6 Revisited

[Open the complete real-device screenshot set](https://www.martinnobel.com/techresearch/ios-6-screenshots)

Captured on an iPhone 5 running iOS 6.0. It includes the home and lock screens plus Calendar, Camera, Notes, Game Center, Settings, Calculator, Voice Memos, Phone, Messages, Music, and other first-party apps.

**Use for:**

- Whole-screen composition
- Spacing between chrome and content
- Type hierarchy
- How multiple components coexist
- App-specific material treatments
- Density and use of separators

#### Version Museum — visual history of iOS

[Open the iOS visual history](https://www.versionmuseum.com/history-of/ios)

Use this to compare iPhone OS 1–3 with later releases and decide how strongly the result should evoke the original iPhone rather than generalized skeuomorphism. Early captures are lower-resolution, so do not treat them as texture masters.

### C. Runnable and code references

#### The OldOS Project

[Open the OldOS source repository](https://github.com/zzanehip/The-OldOS-Project)

OldOS is a SwiftUI-heavy recreation of classic iOS. It is valuable as a runnable visual museum and a source of decomposition/rendering ideas for title bars, gradients, embossed text, toolbars, toggles, and full screens.

**Use it as:**

- A reference for component decomposition
- A source of candidate gradient/shadow values to calibrate
- A way to study difficult controls and transitions
- A visual comparison target

**Do not:** make it the app's design-system dependency, copy Apple-extracted assets, or assume its layout/accessibility decisions are production-ready.

#### Jordan Singer — iOS 6 Settings in SwiftUI

[Open the SwiftUI gist](https://gist.github.com/jordansinger/8292656606972e672c0b3a1f4a330273)

This concise reconstruction demonstrates the central vocabulary: blue navigation chrome, grouped cards, textured background, glossy icon wells, separators, and old-style hierarchy. It is easier for a coding agent to understand than a full OS recreation, but it is not a complete design system.

### Reference handling rules

1. Keep links and screenshots beside each implementation ticket.
2. Record which reference is authoritative for each component.
3. Recreate the language with original code and artwork; do not ship extracted Apple assets.
4. Store screenshot comparison fixtures in the repository with source/usage notes.
5. When references disagree, prefer iOS 6 system UI over app-specific themes.

---

## 3. Retina Classic visual specification

### Design principles

1. **Depth explains interaction.** Raised elements press inward; inset elements remain recessed; selection changes material, not just opacity.
2. **Chrome frames content.** Navigation and tab bars may be strong, but reading surfaces stay quieter.
3. **Texture is subordinate.** Linen, noise, metal, or paper must never impair text.
4. **One material metaphor.** Do not combine felt, leather, wood, paper, and brushed metal on the same product.
5. **Consistency beats spectacle.** Shared tokens control all gradients, borders, highlights, and shadows.
6. **Modern behaviour is non-negotiable.** The look is retro; interaction, accessibility, localization, and safety are current.

### Core appearance

- Four-stop blue-grey navigation gradient with a gently tightened midpoint
- White semibold navigation title with a dark one-point shadow/emboss effect
- Bordered bar buttons and an arrow-shaped back button
- Subtle blue-grey pinstripe or fine linen content background
- White grouped cards with dark outer stroke, inner top highlight, and restrained shadow
- Dark opaque tab bar with gloss and a distinct selected well
- Dimensional normal, pressed, selected, focused, destructive, and disabled states
- Low-contrast original textures at a scale that avoids moiré
- Original icons/illustrations; SF Symbols may be redrawn or framed to match, subject to Apple's usage terms

### Avoid

- Flat fills plus a generic drop shadow
- Excessive blur or modern translucent glass
- Large contemporary corner radii everywhere
- Soft monochrome “neumorphism”
- A different gradient recipe per screen
- Reduced-opacity-only pressed states
- Tiny historical hit targets
- Faux leather stitching on every surface
- Shipping copied Apple bitmaps, icons, or textures

---

## 4. Architecture recommendation

Keep the application modern and implement only a focused visual package:

```text
RetroUI
├── Theme
│   ├── RetroTheme.swift
│   ├── RetroColors.swift
│   ├── RetroMetrics.swift
│   └── RetroTypography.swift
├── Effects
│   ├── Gloss.swift
│   ├── Bevel.swift
│   ├── InnerShadow.swift
│   ├── NoiseTexture.swift
│   └── LinenBackground.swift
├── Styles
│   ├── RetroButtonStyle.swift
│   ├── RetroToggleStyle.swift
│   ├── RetroSliderStyle.swift
│   └── RetroSegmentedStyle.swift
├── Components
│   ├── RetroNavigationBar.swift
│   ├── RetroGroupedSection.swift
│   ├── RetroListRow.swift
│   ├── RetroTabBar.swift
│   ├── RetroAlert.swift
│   └── RetroSearchField.swift
└── UIKit
    ├── RetroSwitchControl.swift
    └── RetroSliderControl.swift
```

### SwiftUI first

Use SwiftUI for app structure, navigation, data flow, lists, buttons, grouped surfaces, background textures, bar visuals, alerts/panels, progress views, search fields, and icon wells.

Use native semantic controls with custom styles:

```swift
Button("Save") { save() }
    .buttonStyle(RetroGlossyButtonStyle())

Toggle("Notifications", isOn: $notificationsEnabled)
    .toggleStyle(RetroSwitchStyle())
```

### Selective UIKit wrappers

Use `UIViewRepresentable` only when precise tracking, state animation, or rendering quality justifies it—typically the classic switch and slider, possibly segmented control. Keep target-action, accessibility values, focus, and UI-test identifiers intact.

### Image-backed chrome

For highly authentic surfaces, original nine-slice assets may outperform stacks of gradients. Use resizable images with cap insets, include @2x/@3x output, document their authorship, and test stretching at every supported size.

---

## 5. Component inventory and build order

### Phase 0 — foundation

- Semantic tokens for colour, typography, metrics, radii, borders, shadows, and motion
- Theme environment value and a default `retinaClassic` theme
- Light/dark decision: the classic theme may be intentionally appearance-locked, but still support increased contrast
- Procedural test textures with deterministic seeds
- Rendering primitives: gloss, bevel, inner shadow, embossed text, one-pixel dividers

### Phase 1 — highest leverage

1. Glossy button and bar-button styles
2. Linen/pinstripe background
3. Grouped section and rows
4. Navigation bar and arrow back button
5. Icon well and disclosure indicator

After Phase 1, most utility screens should already look coherent.

### Phase 2 — signature controls

6. Toggle
7. Segmented control
8. Slider and progress view
9. Search field
10. Tab bar

### Phase 3 — temporary and system surfaces

11. Alert/dialog panel
12. Action sheet
13. Empty/loading/error states
14. Keyboard/focus treatments
15. App-specific material, if the product truly needs one

### Every component must include

- Normal, pressed, focused, selected, disabled, and destructive states where applicable
- Light/dark/increased-contrast policy
- Dynamic Type previews, including accessibility sizes
- VoiceOver label, value, hint, traits, and adjustable actions as appropriate
- Left-to-right and right-to-left previews
- Reduce Motion behaviour
- 44×44 point minimum interactive region
- Snapshot coverage and an interactive preview matrix
- No hard-coded visual constants outside theme tokens

---

## 6. Rendering primitives checklist

Implement and validate these before proliferating components:

- Multi-stop axial gradient
- Hard/tight midpoint option for classic glossy transitions
- Outer stroke plus inner highlight
- Inner shadow clipped to arbitrary shapes
- Embossed/debossed text
- Specular gloss overlay
- Pressed-state displacement and highlight inversion
- Deterministic fine noise
- Pinstripe/linen tile that scales cleanly at @2x and @3x
- Nine-slice image helper
- Pixel-aligned one-point and hairline dividers
- Shape-aware hit area independent from visible bounds
- Increased-contrast token overrides
- Reduced-motion animation overrides

---

## 7. Copy-and-paste coding-agent brief

```text
You are implementing a production-quality SwiftUI design system named RetroUI.

VISUAL TARGET
Create “Retina Classic”: 75% iOS 6 system UI, 20% iOS 4–5 tactile depth,
and 5% modern simplification. Use iOS 6 Settings as the default system
language. Do not make a pixel-for-pixel OS emulator or a jailbreak theme.

PRIMARY REFERENCES
1. Apple archived iOS 7 Transition Guide pages showing iOS 6 bars, content
   views, controls, and temporary views.
2. Martin Nobel’s iOS 6 Revisited real-device screenshots.
3. OldOS and Jordan Singer’s iOS 6 Settings SwiftUI gist as implementation
   references only.

NON-NEGOTIABLE ENGINEERING RULES
- Keep NavigationStack, state/data flow, scrolling, sheets, localization,
  safe areas, and platform semantics modern.
- Use native Button, Toggle, Slider, TextField, and accessibility semantics.
- UIKit wrappers are allowed only for controls where precise tracking or
  animation materially improves the result.
- Use shared semantic tokens. No component-local colour, gradient, radius,
  shadow, typography, or animation constants.
- Never ship extracted Apple artwork. Recreate textures and icons with
  original assets or procedural rendering.
- Support Dynamic Type, VoiceOver, RTL, keyboard/pointer focus, Reduce Motion,
  increased contrast, and at least 44×44-point hit targets.
- Prefer restrained, low-contrast textures and verify readability.
- A pressed state must change depth/material, not only opacity.

VISUAL RULES
- Four-stop blue-grey navigation chrome with a tight mid transition.
- White semibold navigation titles with a restrained dark embossed shadow.
- Bordered bar buttons and an arrow-shaped back button.
- Fine blue-grey pinstripe/linen behind grouped content.
- White grouped cards with dark border, top inner highlight, separators, and
  a subtle outer shadow.
- Dark opaque glossy tab bar with a distinct selected well.
- Use at most one app-specific physical material.

DELIVERY PROCESS
1. Inspect the existing theme/token APIs and reference screenshots.
2. Implement one reusable primitive or component at a time.
3. Add a preview matrix covering all states, Dynamic Type, contrast, and RTL.
4. Add or update snapshot tests before beginning the next component.
5. Compare screenshots at matched size and record visual deltas.
6. Fix shared tokens before applying local exceptions.
7. Report changed files, test results, remaining deltas, and any accessibility
   compromise. Do not claim pixel fidelity without a screenshot comparison.

DEFINITION OF DONE
- Builds with the project’s current Xcode/Swift toolchain.
- Public API is documented and contains no reference-only hacks.
- Unit/snapshot/accessibility checks pass.
- Preview matrix demonstrates required states and environments.
- Screenshot review shows consistent chrome, borders, highlights, spacing,
  typography, and interaction states across components.
```

---

## 8. Component-level prompt template

```text
Implement [COMPONENT NAME] in RetroUI using the existing Retina Classic tokens.

Reference:
- [LINK OR LOCAL SCREENSHOT]
- Match: [LIST OF AUTHORITATIVE VISUAL DETAILS]
- Do not copy: [APPLE/THIRD-PARTY ASSET OR OUT-OF-SCOPE DETAIL]

Required variants/states:
- [NORMAL / PRESSED / SELECTED / DISABLED / DESTRUCTIVE / FOCUSED]

Behaviour:
- Preserve native [Button/Toggle/Slider/TextField] semantics.
- Minimum 44×44-point hit region.
- Support Dynamic Type, VoiceOver, RTL, keyboard/pointer focus,
  increased contrast, and Reduce Motion.

Implementation constraints:
- No hard-coded visual constants outside RetroTheme.
- Reuse existing Gloss, Bevel, InnerShadow, and texture primitives.
- Do not add a third-party dependency without approval.
- Keep the public API small and previewable.

Deliverables:
- Production implementation.
- Doc comments for public API.
- Preview matrix for every state and environment.
- Snapshot tests at standard and accessibility text sizes.
- Short comparison note: what matches, what differs, and why.
```

### Example

```text
Implement RetroGlossyButtonStyle using existing RetroTheme tokens.

Requirements:
- normal, pressed, focused, disabled, and destructive variants
- native SwiftUI Button semantics
- minimum 44-point hit target
- two-stage/four-stop vertical gradient
- one-point top inner highlight
- dark outer stroke
- restrained text shadow
- pressed state moves inward and changes highlights; not opacity-only
- no hard-coded colours outside RetroTheme
- preview matrix for every state and Dynamic Type size
```

---

## 9. Screenshot review workflow

1. Capture the reference and implementation at matched logical size.
2. Crop away device frames unless the frame is under review.
3. Overlay at 50% opacity and blink between versions.
4. Review in this order: geometry, spacing, type, colour, border, highlight, shadow, texture, state transition.
5. Correct theme tokens before component-local code.
6. Re-run standard, accessibility-size, increased-contrast, and RTL snapshots.
7. Record intentional differences caused by modern safe areas or accessibility.

### Review checklist

#### Geometry

- Bar and row heights preserve the intended visual proportions.
- Corner radii are period-appropriate and consistent.
- Back-button arrow, icon wells, dividers, and control tracks align cleanly.
- Hairlines land on device pixels at @2x and @3x.

#### Typography

- Title hierarchy is clear without reproducing obsolete fixed font sizes.
- Emboss/text shadow is restrained and never reduces legibility.
- Truncation, wrapping, and large Dynamic Type do not break chrome.

#### Materials

- Gradient stops create depth rather than muddy colour bands.
- Highlights agree with one light direction.
- Pressed surfaces visibly move inward.
- Texture remains low contrast and shows no moiré.

#### Interaction and accessibility

- Visible state, semantic state, and accessibility value stay synchronized.
- Hit targets meet minimum size even if visible controls look compact.
- Keyboard, pointer, VoiceOver, Reduce Motion, increased contrast, and RTL work.
- Disabled/destructive states do not rely on colour alone.

#### Consistency

- Components use shared tokens.
- No screen introduces an unapproved gradient, radius, shadow, or material.
- App-specific material appears only where the product metaphor requires it.

---

## 10. Starter tokens

The accompanying `retina-classic-starter-tokens.json` contains implementation-oriented calibration values for colours, gradients, typography, borders, radii, shadows, control sizes, interaction states, accessibility, and motion.

Treat the numbers as **starter calibration points**, not definitive historical specifications. Adjust them through matched screenshot review. Preserve semantic token names and change central values rather than patching individual views.

---

## 11. Product and legal guidance

- Recreate the visual language; do not distribute Apple system assets extracted from firmware, screenshots, or apps.
- Use original textures, icons, and control artwork, or properly licensed third-party assets.
- Keep provenance/license notes beside every non-code asset.
- Avoid Apple trademarks or product dress in marketing that could imply an official Apple theme.
- Validate current App Store and trademark requirements with qualified counsel before release if the product heavily imitates an Apple system appearance.

---

## Final recommendation

Build a small first-party `RetroUI` package rather than importing an abandoned theming engine or styling every screen independently. Start with tokens, depth primitives, grouped content, buttons, and navigation chrome. Add tactile controls only after the shared rendering language is stable.

The correct success criterion is not “looks old.” It is: **a coherent modern app whose material, hierarchy, and feedback unmistakably evoke a polished iOS 6 system interface.**
