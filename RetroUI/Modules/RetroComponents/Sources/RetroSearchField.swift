import SwiftUI
import RetroTheme
import RetroEffects

/// The Retina Classic search field: a recessed white field with a
/// magnifying-glass icon.
public struct RetroSearchField: View {
    @Environment(\.retroTheme) private var theme

    @Binding public var text: String
    public var prompt: String

    public init(text: Binding<String>, prompt: String = "Search") {
        _text = text
        self.prompt = prompt
    }

    public var body: some View {
        HStack(spacing: theme.metrics.spacing.sm) {
            Image(systemName: "magnifyingglass")
                .font(theme.typography.font(.glyphSecondary))
                .foregroundStyle(theme.colors.text.tertiary)

            TextField(prompt, text: $text)
                .font(theme.typography.font(.rowTitle))
                .foregroundStyle(theme.colors.text.primary)
                .textFieldStyle(.plain)
                .accessibilityLabel(prompt)
        }
        .padding(.horizontal, theme.metrics.spacing.sm + 2)
        .frame(height: theme.metrics.size.searchFieldHeight)
        .background {
            RoundedRectangle(cornerRadius: theme.metrics.radius.searchField, style: .continuous)
                .fill(theme.colors.background.groupedCard)
        }
        .overlay {
            RoundedRectangle(cornerRadius: theme.metrics.radius.searchField, style: .continuous)
                .strokeBorder(theme.colors.border.groupedOuter.opacity(0.6), lineWidth: theme.metrics.border.standard)
        }
        .retroInnerShadow(radius: 1.5, y: 1, cornerRadius: theme.metrics.radius.searchField)
    }
}

#Preview {
    @Previewable @State var query = ""

    VStack(spacing: 20) {
        RetroSearchField(text: $query, prompt: "Stations, routes")
        RetroSearchField(text: $query, prompt: "Search Mail")
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
