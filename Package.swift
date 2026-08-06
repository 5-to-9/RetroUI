// swift-tools-version: 6.0
import PackageDescription

// RetroUI is developed through the Tuist project in `RetroUI/`, but is
// distributed to consumers as a Swift Package. This manifest mirrors the Tuist
// target graph so the same sources compile through either build system.
//
// Consumers depend on the single umbrella product `RetroUI` (one import
// statement). The subsystem modules (`RetroTheme`, `RetroEffects`, …) are
// package-internal implementation boundaries — they are not exposed as
// products, so their split is not part of the public SemVer contract.
let package = Package(
    name: "RetroUI",
    platforms: [.iOS(.v18)],
    products: [
        .library(name: "RetroUI", targets: ["RetroUI"]),
    ],
    targets: [
        // Core tokens; no UI-dependency beyond SwiftUI.
        .target(
            name: "RetroTheme",
            path: "RetroUI/Modules/RetroTheme/Sources"
        ),
        // Rendering primitives built on the tokens.
        .target(
            name: "RetroEffects",
            dependencies: ["RetroTheme"],
            path: "RetroUI/Modules/RetroEffects/Sources"
        ),
        // Control styles (ButtonStyle, ToggleStyle, custom sliders).
        .target(
            name: "RetroStyles",
            dependencies: ["RetroTheme", "RetroEffects"],
            path: "RetroUI/Modules/RetroStyles/Sources"
        ),
        // Composed components and chrome.
        .target(
            name: "RetroComponents",
            dependencies: ["RetroTheme", "RetroEffects", "RetroStyles"],
            path: "RetroUI/Modules/RetroComponents/Sources"
        ),
        // UIKit wrappers for the few controls that need native tracking.
        .target(
            name: "RetroUIKit",
            dependencies: ["RetroTheme", "RetroEffects"],
            path: "RetroUI/Modules/RetroUIKit/Sources"
        ),
        // Public umbrella: `import RetroUI` re-exports the five modules.
        .target(
            name: "RetroUI",
            dependencies: ["RetroTheme", "RetroEffects", "RetroStyles", "RetroComponents", "RetroUIKit"],
            path: "RetroUI/Modules/RetroUI/Sources"
        ),
        // Unit tests use only Swift Testing; no external dependencies.
        .testTarget(
            name: "RetroThemeTests",
            dependencies: ["RetroTheme"],
            path: "RetroUI/Modules/RetroTheme/Tests"
        ),
        .testTarget(
            name: "RetroEffectsTests",
            dependencies: ["RetroEffects"],
            path: "RetroUI/Modules/RetroEffects/Tests"
        ),
        .testTarget(
            name: "RetroStylesTests",
            dependencies: ["RetroStyles"],
            path: "RetroUI/Modules/RetroStyles/Tests"
        ),
        .testTarget(
            name: "RetroComponentsTests",
            dependencies: ["RetroComponents"],
            path: "RetroUI/Modules/RetroComponents/Tests"
        ),
        .testTarget(
            name: "RetroUIKitTests",
            dependencies: ["RetroUIKit"],
            path: "RetroUI/Modules/RetroUIKit/Tests"
        ),
    ],
    swiftLanguageModes: [.v5]
)
