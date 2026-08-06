import SwiftUI
import RetroTheme
import RetroEffects

/// The Retina Classic alert: a dark navy panel with a bold title, message, and
/// a bottom row of glossy buttons separated by a dark divider.
public struct RetroAlertPanel: View {
    @Environment(\.retroTheme) private var theme

    public var title: String?
    public var message: String?
    public var buttons: [RetroAlertPanel.Button]

    public init(title: String? = nil, message: String? = nil, buttons: [RetroAlertPanel.Button] = []) {
        self.title = title
        self.message = message
        self.buttons = buttons
    }

    public struct Button: Identifiable {
        public let id: UUID
        public let title: String
        public var style: ButtonStyle
        public let action: () -> Void

        public enum ButtonStyle {
            case standard
            case destructive
        }

        public init(title: String, style: ButtonStyle = .standard, action: @escaping () -> Void) {
            self.init(id: UUID(), title: title, style: style, action: action)
        }

        /// Creates a button with an explicit identity, so wrapping an existing
        /// button (e.g. to attach dismissal) preserves its `ForEach` identity.
        public init(id: UUID, title: String, style: ButtonStyle = .standard, action: @escaping () -> Void) {
            self.id = id
            self.title = title
            self.style = style
            self.action = action
        }
    }

    public var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: theme.metrics.spacing.sm) {
                if let title {
                    Text(title)
                        .font(theme.typography.font(.navigationTitle))
                        .foregroundStyle(theme.colors.text.inverse)
                        .multilineTextAlignment(.center)
                }
                if let message {
                    Text(message)
                        .font(theme.typography.font(.rowTitle))
                        .foregroundStyle(theme.colors.text.inverse.opacity(0.9))
                        .multilineTextAlignment(.center)
                }
            }
            .padding(.horizontal, theme.metrics.spacing.xl)
            .padding(.top, theme.metrics.spacing.xl)
            .padding(.bottom, theme.metrics.spacing.lg)

            if !buttons.isEmpty {
                Rectangle()
                    .fill(theme.colors.border.groupedOuter.opacity(0.6))
                    .frame(height: theme.metrics.border.hairline)

                HStack(spacing: 0) {
                    ForEach(Array(buttons.enumerated()), id: \.element.id) { index, button in
                        if index > 0 {
                            Rectangle()
                                .fill(theme.colors.border.groupedOuter.opacity(0.6))
                                .frame(width: theme.metrics.border.hairline)
                                .frame(maxHeight: .infinity)
                        }
                        alertButton(button)
                    }
                }
                .frame(height: theme.metrics.size.minimumHitTarget)
            }
        }
        .frame(maxWidth: theme.metrics.size.alertMaximumWidth)
        .background {
            RoundedRectangle(cornerRadius: theme.metrics.radius.alert, style: .continuous)
                .fill(theme.alertPanelGradient)
        }
        .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.alert, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: theme.metrics.radius.alert, style: .continuous)
                .strokeBorder(theme.colors.chrome.navigationStroke, lineWidth: theme.metrics.border.standard)
        }
        .retroShadow(theme.shadows.floatingPanel)
    }

    private func alertButton(_ button: Button) -> some View {
        SwiftUI.Button(action: button.action) {
            Text(button.title)
                .font(theme.typography.font(.buttonLabel))
                .foregroundStyle(theme.colors.text.inverse)
                .frame(maxWidth: .infinity)
                .frame(maxHeight: .infinity)
                .background(buttonFill(button.style))
                .retroGloss(heightFraction: 0.3, opacity: 0.18)
        }
        .buttonStyle(RetroPanelPressStyle())
    }

    private func buttonFill(_ style: Button.ButtonStyle) -> LinearGradient {
        switch style {
        case .destructive:
            return LinearGradient(
                colors: [theme.colors.accent.redTop, theme.colors.accent.redBottom],
                startPoint: .top,
                endPoint: .bottom
            )
        case .standard:
            return theme.alertButtonGradient
        }
    }
}

#Preview {
    RetroAlertPanel(
        title: "Turn On Location Services",
        message: "Allow RetroUI to determine your location.",
        buttons: [
            .init(title: "Settings", style: .standard) {},
            .init(title: "Cancel", style: .standard) {},
        ]
    )
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
