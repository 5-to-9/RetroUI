import SwiftUI
import RetroTheme

/// A standard grouped-list row: optional icon well, title, optional value and
/// accessory, with pressed and selected surface treatments.
public struct RetroListRow: View {
    @Environment(\.retroTheme) private var theme

    public var title: String
    public var subtitle: String?
    public var value: String?
    public var badge: String?
    public var systemImage: String?
    public var iconColor: Color?
    public var glyphColor: Color?
    public var accessory: RetroListRowAccessory
    public var isSelected: Bool
    public var action: (() -> Void)?

    public init(
        title: String,
        subtitle: String? = nil,
        value: String? = nil,
        badge: String? = nil,
        systemImage: String? = nil,
        iconColor: Color? = nil,
        glyphColor: Color? = nil,
        accessory: RetroListRowAccessory = .none,
        isSelected: Bool = false,
        action: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.value = value
        self.badge = badge
        self.systemImage = systemImage
        self.iconColor = iconColor
        self.glyphColor = glyphColor
        self.accessory = accessory
        self.isSelected = isSelected
        self.action = action
    }

    public enum RetroListRowAccessory: Sendable, Equatable {
        case none
        case disclosure
        case checkmark
        case externalLink
    }

    public var body: some View {
        Group {
            if let action {
                Button(action: action) { rowContent }
                    .buttonStyle(RetroRowPressStyle())
            } else {
                rowContent
            }
        }
        .background(isSelected ? theme.colors.background.groupedCardSelected : Color.clear)
    }

    private var rowContent: some View {
        HStack(spacing: theme.metrics.spacing.iconToLabel) {
            if let systemImage {
                RetroIconWell(
                    color: iconColor ?? theme.colors.text.tertiary,
                    systemImage: systemImage,
                    glyphColor: glyphColor ?? .white
                )
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(theme.typography.font(.rowTitle))
                    .foregroundStyle(theme.colors.text.primary)
                    .lineLimit(theme.usesPinstripes ? nil : 1)
                if let subtitle {
                    Text(subtitle)
                        .font(theme.typography.font(.caption))
                        .foregroundStyle(theme.colors.text.secondary)
                        .lineLimit(theme.usesPinstripes ? nil : 1)
                }
            }

            Spacer(minLength: 0)

            if let value {
                Text(value)
                    .font(theme.typography.font(.rowValue))
                    .foregroundStyle(theme.colors.text.link)
                    .lineLimit(theme.usesPinstripes ? nil : 1)
            }

            if let badge {
                Text(badge)
                    .font(theme.typography.font(.badge))
                    .foregroundStyle(theme.colors.text.inverse)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 3)
                    .background {
                        Capsule()
                            .fill(theme.colors.form.badgeFill)
                    }
                    .accessibilityHidden(true)
            }

            accessoryView
        }
        .padding(.horizontal, theme.metrics.spacing.rowHorizontal)
        .padding(.vertical, theme.metrics.spacing.rowVertical)
        .frame(minHeight: theme.metrics.size.groupedRowMinimumHeight, alignment: .leading)
        .contentShape(Rectangle())
    }

    @ViewBuilder
    private var accessoryView: some View {
        switch accessory {
        case .none:
            EmptyView()
        case .disclosure:
            RetroDisclosureIndicator()
        case .externalLink:
            Image(systemName: "arrow.up.right")
                .font(theme.typography.font(.glyphSecondary))
                .foregroundStyle(theme.colors.text.secondary)
                .accessibilityHidden(true)
        case .checkmark:
            Image(systemName: "checkmark")
                .font(theme.typography.font(.glyph))
                .foregroundStyle(theme.colors.accent.blueBottom)
        }
    }
}

private struct RetroRowPressStyle: ButtonStyle {
    @Environment(\.retroTheme) private var theme

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(configuration.isPressed ? theme.colors.background.groupedCardPressed : Color.clear)
    }
}

#Preview {
    VStack(spacing: 0) {
        RetroListRow(title: "General", systemImage: "gear", iconColor: .gray, accessory: .disclosure)
        RetroSeparator(inset: 12)
        RetroListRow(title: "Notifications", value: "On", systemImage: "bell.fill", iconColor: .red, accessory: .disclosure)
        RetroSeparator(inset: 12)
        RetroListRow(title: "Airplane Mode", subtitle: "Flying soon", accessory: .checkmark, isSelected: true)
        RetroSeparator(inset: 12)
        RetroListRow(title: "Delete Account", systemImage: "trash", iconColor: .red) {}
    }
    .background(.white)
    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
