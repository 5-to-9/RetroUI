import SwiftUI
import RetroTheme
import RetroEffects

/// The iOS 6 "rounded rect" button: a white/light-grey surface with a soft
/// bevel and dark blue label — distinct from the glossy blue accent button,
/// matching the iOS 6 reference crop.
public struct RetroRoundedRectButtonStyle: ButtonStyle {
    @Environment(\.retroTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(theme.typography.font(.buttonLabel))
            .foregroundStyle(theme.colors.text.link)
            .padding(.horizontal, theme.metrics.spacing.lg)
            .frame(minHeight: theme.metrics.size.buttonMinimumHeight)
            .background {
                RoundedRectangle(cornerRadius: theme.metrics.radius.button, style: .continuous)
                    .fill(theme.fieldGradient)
            }
            .overlay {
                RoundedRectangle(cornerRadius: theme.metrics.radius.button, style: .continuous)
                    .strokeBorder(theme.colors.border.groupedOuter.opacity(0.7), lineWidth: theme.metrics.border.standard)
            }
            .retroInnerShadow(radius: 1, y: 1, cornerRadius: theme.metrics.radius.button)
            .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.button, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: theme.metrics.radius.button, style: .continuous))
            .offset(y: configuration.isPressed ? 1 : 0)
            .brightness(configuration.isPressed ? -0.04 : 0)
            .opacity(isEnabled ? 1 : 0.55)
            .saturation(isEnabled ? 1 : 0.55)
            .animation(.retro(.easeOut(duration: theme.motion.pressDuration), reduceMotion: reduceMotion), value: configuration.isPressed)
    }
}

public extension ButtonStyle where Self == RetroRoundedRectButtonStyle {
    /// The Retina Classic rounded rect button (white surface, blue label).
    static var retroRoundedRect: RetroRoundedRectButtonStyle { RetroRoundedRectButtonStyle() }

    /// Deprecated. Use ``retroRoundedRect``.
    @available(*, deprecated, renamed: "retroRoundedRect")
    static var retroPlain: RetroRoundedRectButtonStyle { RetroRoundedRectButtonStyle() }
}

/// Deprecated. Use ``RetroRoundedRectButtonStyle``.
@available(*, deprecated, renamed: "RetroRoundedRectButtonStyle")
public typealias RetroPlainButtonStyle = RetroRoundedRectButtonStyle

#Preview {
    VStack(spacing: 16) {
        Button("Button") {}
            .buttonStyle(.retroRoundedRect)
        Button("Button") {}
            .buttonStyle(.retroRoundedRect)
            .disabled(true)
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
