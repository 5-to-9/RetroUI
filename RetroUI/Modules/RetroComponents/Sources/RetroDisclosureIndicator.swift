import SwiftUI
import RetroTheme

/// A chevron used to signal navigation into another screen.
public struct RetroDisclosureIndicator: View {
    @Environment(\.retroTheme) private var theme

    public init() {}

    public var body: some View {
        Image(systemName: "chevron.right")
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(theme.colors.text.tertiary)
            .fixedSize()
            .accessibilityHidden(true)
    }
}

#Preview {
    HStack(spacing: 16) {
        Text("General")
        RetroDisclosureIndicator()
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
