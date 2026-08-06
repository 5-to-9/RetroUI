import SwiftUI
import RetroTheme
import RetroEffects

/// A plain Retina Classic text field: a white rounded rectangle with a dark
/// outer stroke, inner highlight, and soft shadow, matching the era's form
/// fields.
public struct RetroTextField: View {
    @Environment(\.retroTheme) private var theme
    @Environment(\.displayScale) private var displayScale

    @Binding public var text: String
    public var prompt: String

    public init(text: Binding<String>, prompt: String = "Name") {
        _text = text
        self.prompt = prompt
    }

    public var body: some View {
        TextField(prompt, text: $text)
            .font(theme.typography.font(.rowTitle))
            .foregroundStyle(theme.colors.text.primary)
            .textFieldStyle(.plain)
            .padding(.horizontal, theme.metrics.spacing.md)
            .frame(height: theme.metrics.size.searchFieldHeight)
            .background {
                RoundedRectangle(cornerRadius: theme.metrics.radius.searchField, style: .continuous)
                    .fill(theme.fieldGradient)
            }
            .overlay {
                RoundedRectangle(cornerRadius: theme.metrics.radius.searchField, style: .continuous)
                    .strokeBorder(theme.colors.border.groupedOuter.opacity(0.7), lineWidth: theme.metrics.border.standard)
            }
            .retroInnerShadow(radius: 1 / displayScale, y: 1, cornerRadius: theme.metrics.radius.searchField)
            .accessibilityLabel(prompt)
    }
}

#Preview {
    @Previewable @State var name = "Jane Appleseed"

    VStack(spacing: 16) {
        RetroTextField(text: $name, prompt: "Name")
        RetroTextField(text: .constant(""), prompt: "Email")
    }
    .frame(width: 280)
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
