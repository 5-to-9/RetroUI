import SwiftUI
import RetroTheme
import RetroEffects

/// A hairline separator used between grouped-card rows.
public struct RetroSeparator: View {
    @Environment(\.retroTheme) private var theme

    public var inset: CGFloat

    public init(inset: CGFloat = 0) {
        self.inset = inset
    }

    public var body: some View {
        Rectangle()
            .fill(theme.colors.border.separator)
            .frame(height: theme.metrics.border.hairline)
            .padding(.leading, inset)
    }
}

/// A white grouped card: dark outer stroke, inner top highlight, restrained
/// shadow, and a 10pt corner radius. Hosts `RetroListRow`s and separators.
public struct RetroGroupedCard<Content: View>: View {
    @Environment(\.retroTheme) private var theme

    @ViewBuilder public var content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        content
            .background(theme.colors.background.groupedCard)
            .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.groupedCard, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: theme.metrics.radius.groupedCard, style: .continuous)
                    .strokeBorder(theme.colors.border.groupedOuter, lineWidth: theme.metrics.border.standard)
                    .allowsHitTesting(false)
            }
            .overlay {
                RoundedRectangle(cornerRadius: theme.metrics.radius.groupedCard, style: .continuous)
                    .strokeBorder(theme.colors.border.groupedInner.opacity(0.8), lineWidth: theme.metrics.border.standard)
                    .padding(theme.metrics.border.standard)
                    .allowsHitTesting(false)
            }
            .shadow(color: .black.opacity(0.15), radius: 2, y: 1)
    }
}

/// A titled group: a section header above a `RetroGroupedCard`.
public struct RetroGroupedSection<Content: View>: View {
    @Environment(\.retroTheme) private var theme

    public var title: String?
    @ViewBuilder public var content: Content

    public init(title: String? = nil, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: theme.metrics.spacing.xs) {
            if let title {
                Text(title)
                    .font(theme.typography.font(.sectionHeader))
                    .foregroundStyle(theme.colors.text.secondary)
                    .padding(.leading, theme.metrics.spacing.sm)
                    .textCase(nil)
            }
            RetroGroupedCard { content }
        }
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 18) {
            RetroGroupedSection(title: "Profile") {
                RetroListRow(title: "Name", value: "Jane Appleseed")
                RetroSeparator(inset: 12)
                RetroListRow(title: "Email", value: "jane@example.com", accessory: .disclosure)
            }
            RetroGroupedSection {
                RetroListRow(title: "Edit", systemImage: "pencil", iconColor: .blue, accessory: .disclosure)
                RetroSeparator(inset: 12)
                RetroListRow(title: "Delete", systemImage: "trash", iconColor: .red, accessory: .none)
            }
        }
        .padding(.horizontal, 10)
    }
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
