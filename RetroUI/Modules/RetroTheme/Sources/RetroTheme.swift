import SwiftUI

/// The Retina Classic design system theme: colors, metrics, and typography.
///
/// The theme is deliberately a value type. Assign it to the SwiftUI environment
/// once at the root of a preview or app with `retroTheme(_:)`; components read
/// it with `@Environment(\.retroTheme)`.
public struct RetroTheme: Sendable, Equatable {
    /// Opt-in grouped screen treatment; the default retains native toolbar plumbing.
    public private(set) var usesPinstripes = false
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

public extension RetroTheme {
    /// Center a bounded column within the available safe width. Compute from
    /// the original theme on each resize, not the previous resolved gutter.
    func fittingScreen(width: CGFloat, maximumContentWidth: CGFloat,
                       minimumGutter: CGFloat = 0) -> Self {
        var result = self
        result.metrics.spacing.screenHorizontal = max(
            metrics.spacing.screenHorizontal, minimumGutter, (width - maximumContentWidth) / 2
        )
        return result
    }

    /// A pinstriped canvas, painted chrome and blue selection for grouped utilities.
    static let pinstripeClassic: RetroTheme = {
        var t = retinaClassic
        t.usesPinstripes = true
        t.metrics.size.segmentedControlHeight = 44
        t.metrics.size.navigationBarVisualHeight = 46
        t.metrics.size.groupedRowMinimumHeight = 50
        t.metrics.size.iconWell = 30
        t.metrics.size.toggleWidth = 77
        t.metrics.size.toggleHeight = 29
        t.metrics.radius.groupedCard = 11
        t.metrics.radius.sm = 7
        t.metrics.spacing.screenHorizontal = 12
        t.colors.background.canvas = .adaptive(light: "#D8DDE5", dark: "#202933")
        t.colors.background.groupedCard = .adaptive(light: "#FAFAFC", dark: "#303944")
        t.colors.border.groupedOuter = .adaptive(light: "#99A3B1", dark: "#101419")
        t.colors.border.separator = .adaptive(light: "#A8B1BF", dark: "#151D26")
        t.colors.text.primary = .adaptive(light: "#15191D", dark: "#FAFAFA")
        t.colors.text.secondary = .adaptive(light: "#4C5D74", dark: "#BBCADA")
        t.colors.text.link = .adaptive(light: "#365990", dark: "#9ECBFF")
        t.colors.chrome.navigationTop = .adaptive(light: "#A9BDD2", dark: "#59697D")
        t.colors.chrome.navigationUpperMid = .adaptive(light: "#819DBB", dark: "#374759")
        t.colors.chrome.navigationLowerMid = .adaptive(light: "#6687AA", dark: "#293947")
        t.colors.chrome.navigationBottom = .adaptive(light: "#436487", dark: "#202D39")
        t.colors.toggle.onStopTop = Color(hex: "#164D99")
        t.colors.toggle.onStopUpperMid = Color(hex: "#3174CA")
        t.colors.toggle.onStopLowerMid = Color(hex: "#3579D0")
        t.colors.toggle.onStopBottom = Color(hex: "#559FFC")
        t.colors.toggle.offLabel = .adaptive(light: "#424855", dark: "#F3F6FA")
        t.colors.toggle.offTop = .adaptive(light: "#A3A5AC", dark: "#242D38")
        t.colors.toggle.offMid = .adaptive(light: "#CFD2D9", dark: "#354455")
        t.colors.toggle.offBottom = .adaptive(light: "#EFEFF2", dark: "#506073")
        return t
    }()

    var statusFill: Color { .adaptive(light: "#526C89", dark: "#293947") }
    var pinstripeInk: Color { .adaptive(light: "#4055780C", dark: "#FFFFFF09") }
    var segmentEdge: Color { .adaptive(light: "#657182", dark: "#101820") }
    var sectionFont: Font {
        usesPinstripes ? .custom("HelveticaNeue-Bold", size: 16, relativeTo: .headline)
            : typography.font(.sectionHeader)
    }
    var switchCaption: Font {
        usesPinstripes ? .system(size: 14, weight: .bold) : typography.font(.controlCaption)
    }
    var segmentFont: Font {
        usesPinstripes ? .custom("HelveticaNeue-Bold", size: 14, relativeTo: .subheadline)
            : typography.font(.buttonLabel)
    }
    func beveledSegment(selected: Bool) -> LinearGradient {
        let stops: [Color] = selected
            ? ["568ED1", "2861A8", "124D97", "0A4388"].map { Color(hex: $0) }
            : [.adaptive(light: "#FDFDFD", dark: "#677787"),
               .adaptive(light: "#D9DDE3", dark: "#475564"),
               .adaptive(light: "#C4C9D0", dark: "#344352"),
               .adaptive(light: "#E5E8ED", dark: "#455363")]
        return LinearGradient(stops: [
            .init(color: stops[0], location: 0), .init(color: stops[1], location: 0.49),
            .init(color: stops[2], location: 0.51), .init(color: stops[3], location: 1)
        ], startPoint: .top, endPoint: .bottom)
    }
    func iconFace(_ color: Color) -> LinearGradient {
        if usesPinstripes {
            return LinearGradient(stops: [
                .init(color: color.mix(with: .white, by: 0.27), location: 0),
                .init(color: color, location: 0.47),
                .init(color: color.mix(with: .black, by: 0.18), location: 0.5),
                .init(color: color.mix(with: .black, by: 0.34), location: 1)
            ], startPoint: .top, endPoint: .bottom)
        }
        return LinearGradient(colors: [color.mix(with: .black, by: 0.88), color.mix(with: .black, by: 0.12)],
                              startPoint: .top, endPoint: .bottom)
    }
}
