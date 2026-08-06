import SwiftUI

/// The Retina Classic design system theme: colors, metrics, and typography.
///
/// The theme is deliberately a value type. Assign it to the SwiftUI environment
/// once at the root of a preview or app with `retroTheme(_:)`; components read
/// it with `@Environment(\.retroTheme)`.
public struct RetroTheme: Sendable, Equatable {
    public var colors: RetroColors
    public var metrics: RetroMetrics
    public var typography: RetroTypography
    public var texture: RetroTexture
    public var motion: RetroMotion

    /// The default Retina Classic theme, calibrated from
    /// `Tokens/retina-classic-starter-tokens.json`.
    public static let retinaClassic = RetroTheme(
        colors: .retinaClassic,
        metrics: .retinaClassic,
        typography: .retinaClassic,
        texture: .retinaClassic,
        motion: .retinaClassic
    )

    public init(
        colors: RetroColors, metrics: RetroMetrics, typography: RetroTypography, texture: RetroTexture,
        motion: RetroMotion
    ) {
        self.colors = colors
        self.metrics = metrics
        self.typography = typography
        self.texture = texture
        self.motion = motion
    }
}

public extension EnvironmentValues {
    @Entry var retroTheme: RetroTheme = .retinaClassic
}

public extension View {
    /// Installs a theme into the environment for this view and its children.
    func retroTheme(_ theme: RetroTheme = .retinaClassic) -> some View {
        environment(\.retroTheme, theme)
    }
}

public extension Animation {
    /// Collapses an animation to an instant one when Reduce Motion is enabled.
    static func retro(_ base: Animation, reduceMotion: Bool) -> Animation {
        reduceMotion ? .linear(duration: 0) : base
    }
}

public extension RetroTheme {
    /// The four-stop navigation chrome gradient.
    var navigationGradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: colors.chrome.navigationTop, location: 0),
                .init(color: colors.chrome.navigationUpperMid, location: 0.46),
                .init(color: colors.chrome.navigationLowerMid, location: 0.54),
                .init(color: colors.chrome.navigationBottom, location: 1),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The dark tab-bar chrome gradient.
    var tabBarGradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: colors.tabBar.top, location: 0),
                .init(color: colors.tabBar.mid, location: 0.18),
                .init(color: colors.tabBar.bottom, location: 1),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The glossy blue button gradient.
    var blueButtonGradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: colors.accent.blueHighlight, location: 0),
                .init(color: colors.accent.blueTop, location: 0.48),
                .init(color: colors.accent.blueMid, location: 0.52),
                .init(color: colors.accent.blueBottom, location: 1),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The pressed-state blue button gradient (highlight inverts).
    var blueButtonPressedGradient: LinearGradient {
        LinearGradient(
            colors: [colors.accent.bluePressedTop, colors.accent.bluePressedBottom],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The glossy green toggle gradient.
    var greenToggleGradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: colors.accent.greenHighlight, location: 0),
                .init(color: colors.accent.greenTop, location: 0.48),
                .init(color: colors.accent.greenMid, location: 0.52),
                .init(color: colors.accent.greenBottom, location: 1),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The metal control thumb (slider/toggle).
    var metalThumbGradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: colors.metal.thumbTop, location: 0),
                .init(color: colors.metal.thumbUpperMid, location: 0.45),
                .init(color: colors.metal.thumbLowerMid, location: 0.55),
                .init(color: colors.metal.thumbBottom, location: 1),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The recessed metal track (slider/toggle off state).
    var metalTrackGradient: LinearGradient {
        LinearGradient(
            colors: [colors.metal.trackTop, colors.metal.trackBottom],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The light metal segmented-control track.
    var segmentTrackGradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: colors.metal.segmentTop, location: 0),
                .init(color: colors.metal.trackTop, location: 0.5),
                .init(color: colors.metal.segmentBottom, location: 1),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}
