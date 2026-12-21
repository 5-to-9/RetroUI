import SwiftUI
import RetroTheme
import RetroEffects

/// The classic arrow-shaped back button shape: a rounded pill whose leading
/// edge tapers to a point, pointing left.
public struct RetroBackArrowShape: Shape {
    public init() {}

    public func path(in rect: CGRect) -> Path {
        var path = Path()
        let pointLength = min(rect.height * 0.38, rect.width * 0.4)
        let cornerRadius = rect.height * 0.28

        path.move(to: CGPoint(x: rect.maxX - cornerRadius, y: rect.minY))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX, y: rect.minY + cornerRadius),
            control: CGPoint(x: rect.maxX, y: rect.minY)
        )
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - cornerRadius))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX - cornerRadius, y: rect.maxY),
            control: CGPoint(x: rect.maxX, y: rect.maxY)
        )
        path.addLine(to: CGPoint(x: rect.minX + pointLength, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.minX + pointLength, y: rect.minY))
        path.closeSubpath()
        return path
    }
}

/// The arrow-shaped back button used in navigation bars.
public struct RetroBackButtonStyle: ButtonStyle {
    @Environment(\.retroTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(theme.typography.font(.buttonLabel))
            .foregroundStyle(theme.colors.text.inverse)
            // Back buttons are fixed-size: never let a constrained bar layout
            // (e.g. an offscreen toolbar capture) truncate the label.
            .fixedSize(horizontal: true, vertical: false)
            .padding(.horizontal, theme.metrics.spacing.lg)
            .frame(height: theme.metrics.size.barButtonMinimumHeight)
            .background {
                RetroBackArrowShape()
                    .fill(fill(configuration.isPressed))
            }
            .overlay {
                RetroBackArrowShape()
                    .stroke(theme.colors.border.controlDark, lineWidth: theme.metrics.border.standard)
            }
            .retroGloss(heightFraction: 0.35, opacity: configuration.isPressed ? 0.05 : 0.16)
            .clipShape(RetroBackArrowShape())
            .contentShape(RetroBackArrowShape())
            .frame(minHeight: theme.usesPinstripes ? theme.metrics.size.minimumHitTarget : nil)
            .contentShape(Rectangle())
            .offset(y: configuration.isPressed ? 1 : 0)
            .brightness(configuration.isPressed ? -0.06 : 0)
            .opacity(isEnabled ? 1 : 0.55)
            .saturation(isEnabled ? 1 : 0.55)
            .animation(.retro(.easeOut(duration: theme.motion.pressDuration), reduceMotion: reduceMotion), value: configuration.isPressed)
    }

    private func fill(_ pressed: Bool) -> LinearGradient {
        pressed ? theme.blueButtonPressedGradient : theme.blueButtonGradient
    }
}

public extension ButtonStyle where Self == RetroBackButtonStyle {
    /// The Retina Classic arrow-shaped back button.
    static var retroBack: RetroBackButtonStyle { RetroBackButtonStyle() }
}

#Preview {
    HStack(spacing: 12) {
        Button("Back") {}
            .buttonStyle(.retroBack)
        Button("Back") {}
            .buttonStyle(.retroBack)
            .disabled(true)
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
