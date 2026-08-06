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
    public var shadows: RetroShadows

    /// The default Retina Classic theme, calibrated from
    /// `Tokens/retina-classic-starter-tokens.json`.
    public static let retinaClassic = RetroTheme(
        colors: .retinaClassic,
        metrics: .retinaClassic,
        typography: .retinaClassic,
        texture: .retinaClassic,
        motion: .retinaClassic,
        shadows: .retinaClassic
    )

    public init(
        colors: RetroColors, metrics: RetroMetrics, typography: RetroTypography, texture: RetroTexture,
        motion: RetroMotion, shadows: RetroShadows = .retinaClassic
    ) {
        self.colors = colors
        self.metrics = metrics
        self.typography = typography
        self.texture = texture
        self.motion = motion
        self.shadows = shadows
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

    /// The glossy blue toggle gradient.
    var toggleGradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: colors.toggle.onStopTop, location: 0),
                .init(color: colors.toggle.onStopUpperMid, location: 0.48),
                .init(color: colors.toggle.onStopLowerMid, location: 0.52),
                .init(color: colors.toggle.onStopBottom, location: 1),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The glossy white/silver off-state toggle gradient.
    var toggleOffGradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: colors.toggle.offTop, location: 0),
                .init(color: colors.toggle.offMid, location: 0.48),
                .init(color: colors.toggle.offBottom, location: 1),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The glossy circular switch thumb gradient.
    var toggleThumbGradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: colors.toggle.thumbTop, location: 0),
                .init(color: colors.toggle.thumbUpperMid, location: 0.48),
                .init(color: colors.toggle.thumbBottom, location: 1),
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

    /// The dark charcoal selected segment of a segmented control.
    var segmentSelectedGradient: LinearGradient {
        LinearGradient(
            colors: [colors.metal.segmentSelectedTop, colors.metal.segmentSelectedBottom],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The white form-field surface (text fields, system-style button).
    var fieldGradient: LinearGradient {
        LinearGradient(
            colors: [colors.form.fieldTop, colors.form.fieldBottom],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The glossy progress fill.
    var progressFillGradient: LinearGradient {
        LinearGradient(
            colors: [colors.form.progressFillTop, colors.form.progressFillBottom],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The dark navy alert panel.
    var alertPanelGradient: LinearGradient {
        LinearGradient(
            colors: [colors.form.alertPanelTop, colors.form.alertPanelBottom],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The glossy blue-grey alert button.
    var alertButtonGradient: LinearGradient {
        LinearGradient(
            colors: [colors.form.alertButtonTop, colors.form.alertButtonBottom],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The light slate action-sheet panel.
    var sheetPanelGradient: LinearGradient {
        LinearGradient(
            colors: [colors.form.sheetPanelTop, colors.form.sheetPanelBottom],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    /// The charcoal action-sheet button (cancel).
    var sheetCharcoalGradient: LinearGradient {
        LinearGradient(
            colors: [colors.form.sheetCharcoalTop, colors.form.sheetCharcoalBottom],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}
