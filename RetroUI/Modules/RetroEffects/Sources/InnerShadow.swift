import SwiftUI
import RetroTheme

/// An inner shadow clipped to a rounded-rect shape, giving recessed tracks and
/// wells their "cut into the surface" depth.
public struct RetroInnerShadow: ViewModifier {
    @Environment(\.retroTheme) private var theme

    public var color: Color?
    public var radius: CGFloat
    public var x: CGFloat
    public var y: CGFloat
    public var cornerRadius: CGFloat

    public init(color: Color? = nil, radius: CGFloat = 2, x: CGFloat = 0, y: CGFloat = 1, cornerRadius: CGFloat = 0) {
        self.color = color
        self.radius = radius
        self.x = x
        self.y = y
        self.cornerRadius = cornerRadius
    }

    public func body(content: Content) -> some View {
        content.overlay {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .strokeBorder(resolvedColor, lineWidth: radius * 2)
                .blur(radius: radius)
                .offset(x: x, y: y)
                .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .allowsHitTesting(false)
        }
    }

    private var resolvedColor: Color {
        color ?? theme.colors.border.controlDark.opacity(0.5)
    }
}

public extension View {
    /// Applies an inset (inner) shadow clipped to a rounded-rect shape.
    func retroInnerShadow(
        color: Color? = nil,
        radius: CGFloat = 2,
        x: CGFloat = 0,
        y: CGFloat = 1,
        cornerRadius: CGFloat = 0
    ) -> some View {
        modifier(RetroInnerShadow(color: color, radius: radius, x: x, y: y, cornerRadius: cornerRadius))
    }
}

#Preview {
    RoundedRectangle(cornerRadius: 8, style: .continuous)
        .fill(Color(hex: "#B7BBC0"))
        .frame(width: 180, height: 28)
        .retroInnerShadow(radius: 3, y: 1, cornerRadius: 8)
        .padding()
        .retroTheme(.retinaClassic)
}
