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

/// A white grouped card: dark outer stroke, restrained shadow, and a tight
/// corner radius. Hosts `RetroListRow`s and separators as one clipped surface.
public struct RetroGroupedCard<Content: View>: View {
    @Environment(\.retroTheme) private var theme

    @ViewBuilder public var content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        // One zero-spacing stack so all rows share a single clipped card surface
        // (separately-outlined children caused doubled edges and stray dividers
        // in offscreen snapshot renders).
        VStack(spacing: 0) { content }
            .background(theme.colors.background.groupedCard)
            .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.groupedCard, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: theme.metrics.radius.groupedCard, style: .continuous)
                    .strokeBorder(theme.colors.border.groupedOuter, lineWidth: theme.metrics.border.standard)
                    .allowsHitTesting(false)
            }
            .retroShadow(theme.shadows.groupedCard)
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
        VStack(alignment: .leading, spacing: theme.usesPinstripes ? theme.metrics.spacing.sm : theme.metrics.spacing.xs) {
            if let title {
                Text(title)
                    .font(theme.sectionFont)
                    .foregroundStyle(theme.colors.text.secondary)
                    .padding(.leading, theme.metrics.spacing.sectionTitleInset ?? theme.metrics.spacing.sm)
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
