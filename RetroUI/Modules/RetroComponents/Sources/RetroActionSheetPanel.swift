import SwiftUI
import RetroTheme
import RetroEffects

/// The Retina Classic action sheet: a slate panel of stacked glossy buttons
/// (red destructive, white, charcoal) with a detached cancel button below.
public struct RetroActionSheetPanel: View {
    @Environment(\.retroTheme) private var theme

    public var actions: [RetroActionSheetPanel.Action]
    public var cancelTitle: String
    public var cancelAction: () -> Void

    public init(
        actions: [RetroActionSheetPanel.Action],
        cancelTitle: String = "Cancel",
        cancelAction: @escaping () -> Void = {}
    ) {
        self.actions = actions
        self.cancelTitle = cancelTitle
        self.cancelAction = cancelAction
    }

    public struct Action: Identifiable {
        public let id: UUID
        public let title: String
        public var style: ActionStyle
        public let action: () -> Void

        public enum ActionStyle {
            case destructive
            case normal
            case charcoal
        }

        public init(title: String, style: ActionStyle = .normal, action: @escaping () -> Void) {
            self.init(id: UUID(), title: title, style: style, action: action)
        }

        /// Creates an action with an explicit identity, so wrapping an existing
        /// action (e.g. to attach dismissal) preserves its `ForEach` identity.
        public init(id: UUID, title: String, style: ActionStyle = .normal, action: @escaping () -> Void) {
            self.id = id
            self.title = title
            self.style = style
            self.action = action
        }
    }

    public var body: some View {
        VStack(spacing: theme.metrics.spacing.sm) {
            panel
            cancelButton
        }
        .frame(maxWidth: theme.metrics.size.alertMaximumWidth)
        .retroShadow(theme.shadows.floatingPanel)
    }

    private var panel: some View {
        VStack(spacing: 6) {
            ForEach(actions) { action in
                sheetButton(action.title, style: action.style, action: action.action)
            }
        }
        .padding(theme.metrics.spacing.xs)
        .background {
            RoundedRectangle(cornerRadius: theme.metrics.radius.md, style: .continuous)
                .fill(theme.sheetPanelGradient)
        }
        .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.md, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: theme.metrics.radius.md, style: .continuous)
                .strokeBorder(theme.colors.border.controlDark.opacity(0.8), lineWidth: theme.metrics.border.standard)
        }
    }

    private var cancelButton: some View {
        Button(action: cancelAction) {
            Text(cancelTitle)
                .font(theme.typography.font(.buttonLabel))
                .foregroundStyle(theme.colors.text.inverse)
                .frame(maxWidth: .infinity)
                .frame(height: theme.metrics.size.minimumHitTarget)
                .background {
                    RoundedRectangle(cornerRadius: theme.metrics.radius.md, style: .continuous)
                        .fill(theme.sheetCharcoalGradient)
                }
                .retroGloss(heightFraction: 0.3, opacity: 0.12)
        }
        .buttonStyle(RetroPanelPressStyle())
        .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.md, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: theme.metrics.radius.md, style: .continuous)
                .strokeBorder(theme.colors.border.controlDark.opacity(0.9), lineWidth: theme.metrics.border.standard)
        }
    }

    private func sheetButton(_ title: String, style: Action.ActionStyle, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(theme.typography.font(.buttonLabel))
                .foregroundStyle(foreground(style))
                .frame(maxWidth: .infinity)
                .frame(height: theme.metrics.size.minimumHitTarget)
                .background {
                    RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous)
                        .fill(fill(style))
                }
                .retroGloss(heightFraction: 0.35, opacity: 0.2)
        }
        .buttonStyle(RetroPanelPressStyle())
        .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous)
                .strokeBorder(theme.colors.border.controlDark.opacity(0.85), lineWidth: theme.metrics.border.standard)
        }
    }

    private func foreground(_ style: Action.ActionStyle) -> Color {
        style == .normal ? theme.colors.text.primary : theme.colors.text.inverse
    }

    private func fill(_ style: Action.ActionStyle) -> LinearGradient {
        switch style {
        case .destructive:
            return LinearGradient(
                colors: [theme.colors.accent.redTop, theme.colors.accent.redBottom],
                startPoint: .top,
                endPoint: .bottom
            )
        case .charcoal:
            return theme.sheetCharcoalGradient
        case .normal:
            return theme.fieldGradient
        }
    }
}

#Preview {
    RetroActionSheetPanel(
        actions: [
            .init(title: "Delete Draft", style: .destructive) {},
            .init(title: "Save Draft", style: .normal) {},
        ],
        cancelTitle: "Cancel"
    )
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
