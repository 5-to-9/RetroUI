import SwiftUI
import RetroTheme
import RetroComponents

/// Bars & Chrome gallery: the blue navigation chrome over a faux Settings-style
/// screen, plus the dark glossy tab-bar chrome in a live tab view.
struct BarsGallery: View {
    @Environment(\.retroTheme) private var theme
    @State private var tab = 0

    var body: some View {
        GalleryScreen("Bars & Chrome") {
            VStack(spacing: theme.metrics.spacing.groupGap) {
                RetroGroupedSection(title: "Navigation Bar") {
                    RetroListRow(title: "General", systemImage: "gear", iconColor: .gray, accessory: .disclosure)
                    RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
                    RetroListRow(
                        title: "Notifications",
                        value: "On",
                        systemImage: "bell.fill",
                        iconColor: .red,
                        accessory: .disclosure
                    )
                    RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
                    RetroListRow(title: "Sound Effects", subtitle: "This bar's chrome is the live one", accessory: .disclosure)
                }

                RetroGroupedSection(title: "Tab Bar") {
                    TabView(selection: $tab) {
                        Text("First")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .retroLinenBackground()
                            .tabItem { Label("First", systemImage: "star") }
                            .tag(0)
                        Text("Second")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .retroLinenBackground()
                            .tabItem { Label("Second", systemImage: "gear") }
                            .tag(1)
                        Text("Third")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .retroLinenBackground()
                            .tabItem { Label("Third", systemImage: "square.grid.2x2") }
                            .tag(2)
                    }
                    .frame(height: 260)
                    .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.groupedCard, style: .continuous))
                    .retroTabBarBackground()
                    .padding(theme.metrics.spacing.sm)
                }

                RetroGroupedSection(title: "Title") {
                    VStack(alignment: .leading, spacing: theme.metrics.spacing.sm) {
                        Text("The bar above is the RetroNavigationGradient with an embossed title and arrow back button.")
                            .font(theme.typography.font(.caption))
                            .foregroundStyle(theme.colors.text.secondary)
                    }
                    .padding(theme.metrics.spacing.md)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        BarsGallery()
    }
    .retroTheme(.retinaClassic)
}
