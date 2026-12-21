import SwiftUI
import RetroTheme
import RetroEffects

/// The Retina Classic switch: a 79×27 glossy capsule track with a near-full-height
/// circular thumb. The on state uses the blue gradient; the off state a light
/// silver. Pressing physically moves the thumb and re-lights the track.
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
        .padding(.horizontal, theme.usesPinstripes ? theme.metrics.spacing.rowHorizontal : 0)
        .frame(minHeight: theme.usesPinstripes ? theme.metrics.size.groupedRowMinimumHeight : nil)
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
                .retroReflection(.gloss)
                .overlay {
                    Capsule()
                        .strokeBorder(trackStroke(configuration.isOn), lineWidth: theme.metrics.border.standard)
                }
                .overlay {
                    Capsule()
                        .strokeBorder(
                            LinearGradient(
                                stops: [
                                    .init(color: .white.opacity(0.68), location: 0),
                                    .init(color: .white.opacity(0.12), location: 0.45),
                                    .init(color: .black.opacity(0.18), location: 1),
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            ),
                            lineWidth: theme.metrics.border.standard
                        )
                        .padding(theme.metrics.border.standard)
                }

            // The original control exposes just the active-side label.
            HStack {
                if configuration.isOn {
                    Text("ON")
                        .font(theme.switchCaption)
                        .foregroundStyle(theme.colors.text.inverse)
                        .padding(.leading, theme.usesPinstripes ? theme.metrics.spacing.md : theme.metrics.spacing.sm)
                }
                Spacer(minLength: 0)
                if !configuration.isOn {
                    Text("OFF")
                        .font(theme.switchCaption)
                        .foregroundStyle(theme.colors.toggle.offLabel)
                        .padding(.trailing, theme.metrics.spacing.sm)
                }
            }

            // Glossy circular thumb, nearly track height.
            Circle()
                .fill(theme.toggleThumbGradient)
                .frame(
                    width: theme.metrics.size.toggleHeight - theme.metrics.border.standard * 2,
                    height: theme.metrics.size.toggleHeight - theme.metrics.border.standard * 2
                )
                .overlay {
                    Circle()
                        .strokeBorder(theme.colors.toggle.thumbRim, lineWidth: theme.metrics.border.standard)
                }
                .overlay(alignment: .top) {
                    Circle()
                        .strokeBorder(.white.opacity(0.48), lineWidth: theme.metrics.border.standard)
                        .padding(theme.metrics.border.standard)
                }
                .retroReflection(.turnedMetal, in: Circle())
                .retroShadow(theme.shadows.toggleThumb)
        }
        .frame(width: theme.metrics.size.toggleWidth, height: theme.metrics.size.toggleHeight)
        .clipShape(Capsule())
        .compositingGroup()
    }

    private func trackFill(_ isOn: Bool) -> LinearGradient {
        isOn ? theme.toggleGradient : theme.toggleOffGradient
    }

    private func trackStroke(_ isOn: Bool) -> Color {
        isOn ? theme.colors.toggle.onStroke : theme.colors.toggle.offStroke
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
