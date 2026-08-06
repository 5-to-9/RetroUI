import SwiftUI
import RetroTheme
import RetroEffects

/// A compact bordered bar button for navigation bars and toolbars, with a
/// normal/standard (blue) and destructive (red) variant.
public struct RetroBarButtonStyle: ButtonStyle {
    @Environment(\.retroTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.isEnabled) private var isEnabled

    public var destructive: Bool

    public init(destructive: Bool = false) {
        self.destructive = destructive
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(theme.typography.font(.buttonLabel))
            .foregroundStyle(foregroundColor)
            .padding(.horizontal, theme.metrics.spacing.md)
            .frame(minHeight: theme.metrics.size.barButtonMinimumHeight)
            .background {
                RoundedRectangle(cornerRadius: theme.metrics.radius.barButton, style: .continuous)
                    .fill(fill(configuration.isPressed))
            }
            .overlay {
                RoundedRectangle(cornerRadius: theme.metrics.radius.barButton, style: .continuous)
                    .strokeBorder(theme.colors.border.controlDark, lineWidth: theme.metrics.border.standard)
            }
            .retroGloss(heightFraction: 0.3, opacity: configuration.isPressed ? 0.04 : 0.16)
            .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.barButton, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: theme.metrics.radius.barButton, style: .continuous))
            .offset(y: configuration.isPressed ? 1 : 0)
            .opacity(isEnabled ? 1 : 0.55)
            .saturation(isEnabled ? 1 : 0.55)
            .animation(.retro(.easeOut(duration: theme.motion.pressDuration), reduceMotion: reduceMotion), value: configuration.isPressed)
    }

    private var foregroundColor: Color {
        destructive ? theme.colors.text.destructive : theme.colors.text.inverse
    }

    private func fill(_ pressed: Bool) -> LinearGradient {
        if destructive {
            return LinearGradient(
                colors: pressed
                    ? [theme.colors.accent.redBottom, theme.colors.accent.redTop]
                    : [theme.colors.accent.redTop, theme.colors.accent.redBottom],
                startPoint: .top,
                endPoint: .bottom
            )
        }
        return pressed ? theme.blueButtonPressedGradient : theme.blueButtonGradient
    }
}

public extension ButtonStyle where Self == RetroBarButtonStyle {
    /// The Retina Classic bordered bar button.
    static var retroBar: RetroBarButtonStyle { RetroBarButtonStyle() }

    /// The Retina Classic destructive bar button.
    static var retroBarDestructive: RetroBarButtonStyle { RetroBarButtonStyle(destructive: true) }
}

#Preview {
    HStack(spacing: 12) {
        Button("Cancel") {}
            .buttonStyle(.retroBar)
        Button {
        } label: {
            Label("Add", systemImage: "plus")
        }
        .buttonStyle(.retroBar)
        Button("Delete") {}
            .buttonStyle(.retroBarDestructive)
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
