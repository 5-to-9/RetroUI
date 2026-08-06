import SwiftUI
import RetroTheme

/// A dimensional bevel: a dark outer stroke paired with a light inner
/// highlight, used to give raised controls their "edge".
public struct RetroBevel: ViewModifier {
    @Environment(\.retroTheme) private var theme

    public var strokeColor: Color?
    public var highlightColor: Color?
    public var cornerRadius: CGFloat
    public var strokeWidth: CGFloat

    public init(
        strokeColor: Color? = nil,
        highlightColor: Color? = nil,
        cornerRadius: CGFloat = 6,
        strokeWidth: CGFloat = 1
    ) {
        self.strokeColor = strokeColor
        self.highlightColor = highlightColor
        self.cornerRadius = cornerRadius
        self.strokeWidth = strokeWidth
    }

    public func body(content: Content) -> some View {
        content
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(resolvedStroke, lineWidth: strokeWidth)
                    .allowsHitTesting(false)
            }
            .overlay {
                RoundedRectangle(cornerRadius: max(cornerRadius - strokeWidth, 0), style: .continuous)
                    .strokeBorder(resolvedHighlight, lineWidth: strokeWidth)
                    .padding(strokeWidth)
                    .allowsHitTesting(false)
            }
    }

    private var resolvedStroke: Color {
        strokeColor ?? theme.colors.border.controlDark
    }

    private var resolvedHighlight: Color {
        highlightColor ?? theme.colors.border.controlLight
    }
}

public extension View {
    /// Applies an outer stroke plus inner top highlight (a bevel).
    func retroBevel(
        strokeColor: Color? = nil,
        highlightColor: Color? = nil,
        cornerRadius: CGFloat = 6,
        strokeWidth: CGFloat = 1
    ) -> some View {
        modifier(RetroBevel(
            strokeColor: strokeColor,
            highlightColor: highlightColor,
            cornerRadius: cornerRadius,
            strokeWidth: strokeWidth
        ))
    }
}

#Preview {
    RoundedRectangle(cornerRadius: 10, style: .continuous)
        .fill(Color(hex: "#FFFFFF"))
        .frame(width: 180, height: 52)
        .retroBevel(cornerRadius: 10)
        .padding()
        .retroTheme(.retinaClassic)
}
