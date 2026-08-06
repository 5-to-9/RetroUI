# RetroUI

A reusable, SwiftUI-first **Retina Classic** design system: iOS 6 system UI as the base, with restrained iOS 4–5 tactile depth and modern interaction, accessibility, and localization behavior underneath.

RetroUI reproduces the pre-iOS 7 aesthetic as a coherent theme library. It is not an OS emulator: buttons remain `Button`, toggles remain `Toggle`, navigation stays in `NavigationStack`, and the modern platform semantics are preserved while the material, depth, and typography evoke a polished classic interface.

## Topics

### Essentials

- <doc:GettingStarted>
- ``RetroTheme``
- ``RetroFontRole``
- ``RetroMetrics``

### Effects

- ``retroGloss(heightFraction:opacity:)``
- ``retroBevel(strokeColor:highlightColor:cornerRadius:strokeWidth:)``
- ``retroInnerShadow(color:radius:x:y:cornerRadius:)``
- ``retroLinenBackground()``
- ``retroNoise(opacity:)``
- ``RetroBrushedMetal``

### Styles

- ``RetroButtonStyle``
- ``RetroRoundedRectButtonStyle``
- ``RetroBarButtonStyle``
- ``RetroBackButtonStyle``
- ``RetroAddButtonStyle``
- ``RetroToggleStyle``
- ``RetroSlider``

### Components

- ``RetroScreen``
- ``retroNavigationBar(_:showsBackButton:)``
- ``retroNavigationBarBackground()``
- ``retroTabBarBackground()``
- ``RetroGroupedSection``
- ``RetroGroupedCard``
- ``RetroRows``
- ``RetroListRow``
- ``RetroSeparator``
- ``RetroIconWell``
- ``RetroDisclosureIndicator``
- ``RetroSegmentedControl``
- ``RetroSegment``
- ``RetroSearchField``
- ``RetroTextField``
- ``RetroProgressView``
- ``RetroAlertPanel``
- ``RetroActionSheetPanel``
- ``RetroPresentationHost``
- ``retroAlert(title:message:isPresented:buttons:)``
- ``retroActionSheet(isPresented:actions:cancelTitle:onCancel:)``
