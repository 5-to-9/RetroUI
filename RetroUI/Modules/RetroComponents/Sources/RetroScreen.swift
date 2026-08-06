import SwiftUI
import RetroTheme
import RetroEffects
import RetroStyles

/// The Retina Classic screen scaffold: a scrolling linen canvas under the blue
/// navigation chrome, with a titled bar and an arrow back button for pushed
/// screens. Covers the boilerplate every screen would otherwise repeat:
/// scroll container, hidden scroll background, linen canvas, chrome, title,
/// and back button.
///
/// ```swift
/// RetroScreen("Profile") {
///     RetroGroupedSection(title: "Profile") {
///         RetroRows {
///             RetroListRow(title: "Name", value: "Jane Appleseed")
///             RetroListRow(title: "Notifications", accessory: .disclosure)
///         }
///     }
/// }
/// ```
public struct RetroScreen<Content: View>: View {
    @Environment(\.retroTheme) private var theme

    public var title: String
    public var showsBackButton: Bool
    @ViewBuilder public var content: Content

    public init(
        _ title: String,
        showsBackButton: Bool = true,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.showsBackButton = showsBackButton
        self.content = content()
    }

    public var body: some View {
        ScrollView {
            content
                .padding(.horizontal, theme.metrics.spacing.screenHorizontal)
                .padding(.top, theme.metrics.spacing.sm)
                .padding(.bottom, theme.metrics.spacing.xxl)
        }
        .scrollContentBackground(.hidden)
        .retroLinenBackground()
        .retroNavigationBar(title, showsBackButton: showsBackButton)
    }
}

#Preview {
    NavigationStack {
        RetroScreen("Profile") {
            RetroGroupedSection(title: "Profile") {
                RetroRows {
                    RetroListRow(title: "Name", value: "Jane Appleseed")
                    RetroListRow(title: "Email", value: "jane@example.com", accessory: .disclosure)
                    RetroListRow(title: "Notifications", systemImage: "bell.fill", iconColor: .red, accessory: .disclosure)
                }
            }
        }
    }
    .retroTheme(.retinaClassic)
}
