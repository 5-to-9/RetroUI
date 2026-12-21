import SwiftUI

/// A specular gloss overlay: a white gradient that fades from the top of a
/// surface, reproducing the classic glossy "sheen".
public struct RetroGloss: ViewModifier {
    public var heightFraction: CGFloat
    public var opacity: Double

    public init(heightFraction: CGFloat = 0.5, opacity: Double = 0.16) {
        self.heightFraction = heightFraction
        self.opacity = opacity
    }

    public func body(content: Content) -> some View {
        content.overlay {
            LinearGradient(
                stops: [
                    .init(color: .white.opacity(opacity), location: 0),
                    .init(color: .white.opacity(opacity * 0.4), location: 0.35),
                    .init(color: .clear, location: 0.5 * heightFraction + 0.45),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .allowsHitTesting(false)
        }
        .retroReflection(.gloss)
    }
}

public extension View {
    /// Applies a specular gloss highlight across the top of this view.
    func retroGloss(heightFraction: CGFloat = 0.5, opacity: Double = 0.16) -> some View {
        modifier(RetroGloss(heightFraction: heightFraction, opacity: opacity))
    }
}

#Preview {
    RoundedRectangle(cornerRadius: 10, style: .continuous)
        .fill(LinearGradient(
            colors: [Color(hex: "#8DB5DD"), Color(hex: "#3D6E9E")],
            startPoint: .top,
            endPoint: .bottom
        ))
        .frame(width: 160, height: 48)
        .retroGloss()
        .padding()
}
