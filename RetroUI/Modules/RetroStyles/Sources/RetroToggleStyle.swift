import SwiftUI
import RetroTheme
import RetroEffects

/// The Retina Classic switch: a 79×27 capsule track with a metal thumb. The on
/// state uses the green gradient; the off state a neutral grey. Pressing
/// physically moves the thumb and re-lights the track.
public struct RetroToggleStyle: ToggleStyle {
    @Environment(\.retroTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: theme.metrics.spacing.md) {
            configuration.label
            Spacer(minLength: 0)
            switchView(configuration)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            configuration.isOn.toggle()
        }
        .animation(.retro(.easeInOut(duration: theme.motion.standardDuration), reduceMotion: reduceMotion), value: configuration.isOn)
        .accessibilityRepresentation {
            Toggle(isOn: Binding(get: { configuration.isOn }, set: { configuration.isOn = $0 })) {
                configuration.label
            }
        }
    }

    private func switchView(_ configuration: Configuration) -> some View {
        ZStack(alignment: configuration.isOn ? .trailing : .leading) {
            Capsule()
                .fill(trackFill(configuration.isOn))
                .overlay {
                    Capsule()
                        .strokeBorder(trackStroke(configuration.isOn), lineWidth: theme.metrics.border.standard)
                }

            Capsule()
                .fill(theme.metalThumbGradient)
                .frame(
                    width: theme.metrics.size.toggleHeight - theme.metrics.border.standard * 2,
                    height: theme.metrics.size.toggleHeight - theme.metrics.border.standard * 2
                )
                .overlay {
                    Capsule()
                        .strokeBorder(theme.colors.border.controlDark.opacity(0.5), lineWidth: theme.metrics.border.hairline)
                }
                .padding(.horizontal, theme.metrics.border.standard)
        }
        .frame(width: theme.metrics.size.toggleWidth, height: theme.metrics.size.toggleHeight)
    }

    private func trackFill(_ isOn: Bool) -> LinearGradient {
        isOn ? theme.greenToggleGradient : theme.metalTrackGradient
    }

    private func trackStroke(_ isOn: Bool) -> Color {
        isOn ? theme.colors.accent.greenStroke : theme.colors.metal.trackStroke
    }
}

public extension ToggleStyle where Self == RetroToggleStyle {
    /// The Retina Classic switch.
    static var retro: RetroToggleStyle { RetroToggleStyle() }
}

#Preview {
    @Previewable @State var notifications = true
    @Previewable @State var wifi = false

    VStack(spacing: 20) {
        Toggle("Notifications", isOn: $notifications)
            .toggleStyle(.retro)
        Toggle("Airplane Mode", isOn: $wifi)
            .toggleStyle(.retro)
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 24)
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
