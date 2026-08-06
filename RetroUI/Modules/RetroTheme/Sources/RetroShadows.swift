import SwiftUI

/// A single shadow recipe, applied with ``View/retroShadow(_:)``.
///
/// Values mirror `Tokens/retina-classic-starter-tokens.json` under `shadow.*`.
public struct RetroShadow: Sendable, Equatable {
    public var color: Color
    public var opacity: Double
    public var x: CGFloat
    public var y: CGFloat
    public var blur: CGFloat

    public init(color: Color, opacity: Double, x: CGFloat, y: CGFloat, blur: CGFloat) {
        self.color = color
        self.opacity = opacity
        self.x = x
        self.y = y
        self.blur = blur
    }
}

/// Shadow calibration for the Retina Classic theme.
public struct RetroShadows: Sendable, Equatable {
    public var groupedCard: RetroShadow
    public var floatingPanel: RetroShadow
    public var sliderThumb: RetroShadow
    public var toggleThumb: RetroShadow

    public static let retinaClassic = RetroShadows(
        groupedCard: RetroShadow(color: .black, opacity: 0.15, x: 0, y: 1, blur: 2),
        floatingPanel: RetroShadow(color: .black, opacity: 0.40, x: 0, y: 4, blur: 8),
        sliderThumb: RetroShadow(color: .black, opacity: 0.35, x: 0, y: 1.5, blur: 2),
        toggleThumb: RetroShadow(color: .black, opacity: 0.22, x: 0, y: 1, blur: 1)
    )

    public init(
        groupedCard: RetroShadow,
        floatingPanel: RetroShadow,
        sliderThumb: RetroShadow,
        toggleThumb: RetroShadow
    ) {
        self.groupedCard = groupedCard
        self.floatingPanel = floatingPanel
        self.sliderThumb = sliderThumb
        self.toggleThumb = toggleThumb
    }
}

public extension View {
    /// Applies a theme shadow recipe to this view.
    func retroShadow(_ shadow: RetroShadow) -> some View {
        self.shadow(color: shadow.color.opacity(shadow.opacity), radius: shadow.blur, x: shadow.x, y: shadow.y)
    }
}
