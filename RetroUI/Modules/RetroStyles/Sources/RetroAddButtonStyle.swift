import SwiftUI
import RetroTheme
import RetroEffects

/// The circular glossy "+" add button used beside list footers and in bars.
public struct RetroAddButtonStyle: ButtonStyle {
    @Environment(\.retroTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(theme.typography.font(.controlGlyph))
            .foregroundStyle(theme.colors.text.inverse)
            .frame(width: theme.metrics.size.iconWell, height: theme.metrics.size.iconWell)
            .background {
                Circle()
                    .fill(fill(configuration.isPressed))
            }
            .overlay {
                Circle()
                    .strokeBorder(theme.colors.border.controlDark, lineWidth: theme.metrics.border.standard)
            }
            .retroGloss(heightFraction: 0.45, opacity: configuration.isPressed ? 0.06 : 0.25)
            .clipShape(Circle())
            .contentShape(Circle())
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

public extension ButtonStyle where Self == RetroAddButtonStyle {
    /// The Retina Classic circular "+" button.
    static var retroAdd: RetroAddButtonStyle { RetroAddButtonStyle() }
}

#Preview {
    Button {
    } label: {
        Image(systemName: "plus")
    }
    .buttonStyle(.retroAdd)
    .accessibilityLabel("Add")
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
