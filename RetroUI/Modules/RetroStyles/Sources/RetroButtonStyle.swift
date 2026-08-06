import SwiftUI
import RetroTheme
import RetroEffects

/// The glossy dimensional button: blue gradient, dark outer stroke, specular
/// gloss, and a pressed state that pushes the surface inward and inverts the
/// highlight rather than just dimming it.
public struct RetroButtonStyle: ButtonStyle {
    @Environment(\.retroTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(theme.typography.font(.buttonLabel))
            .foregroundStyle(theme.colors.text.inverse)
            .frame(minHeight: theme.metrics.size.buttonMinimumHeight)
            .padding(.horizontal, theme.metrics.spacing.lg)
            .background {
                RoundedRectangle(cornerRadius: theme.metrics.radius.button, style: .continuous)
                    .fill(fill(configuration.isPressed))
            }
            .overlay {
                RoundedRectangle(cornerRadius: theme.metrics.radius.button, style: .continuous)
                    .strokeBorder(theme.colors.border.controlDark, lineWidth: theme.metrics.border.standard)
            }
            .retroGloss(heightFraction: 0.35, opacity: configuration.isPressed ? 0.06 : 0.18)
            .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.button, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: theme.metrics.radius.button, style: .continuous))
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

public extension ButtonStyle where Self == RetroButtonStyle {
    /// The Retina Classic glossy button.
    static var retro: RetroButtonStyle { RetroButtonStyle() }
}

#Preview {
    VStack(spacing: 16) {
        Button("Save") {}
            .buttonStyle(.retro)
        Button {
        } label: {
            Label("Continue", systemImage: "arrow.right")
        }
        .buttonStyle(.retro)
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
