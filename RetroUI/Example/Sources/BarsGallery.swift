import SwiftUI
import RetroTheme
import RetroComponents

/// Bars & Chrome gallery: the blue navigation chrome over a faux Settings-style
/// screen, plus the dark glossy tab-bar chrome.
struct BarsGallery: View {
    @Environment(\.retroTheme) private var theme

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
                    ZStack(alignment: .top) {
                        RetroTabBarChrome()
                        HStack {
                            Label("First", systemImage: "star")
                            Spacer()
                            Label("Second", systemImage: "gear")
                            Spacer()
                            Label("Third", systemImage: "square.grid.2x2")
                        }
                        .font(theme.typography.font(.caption))
                        .foregroundStyle(theme.colors.tabBar.icon)
                        .padding(.horizontal, theme.metrics.spacing.xl)
                        .padding(.top, theme.metrics.spacing.sm)
                        .frame(maxHeight: .infinity, alignment: .top)
                    }
                    .frame(height: theme.metrics.size.tabBarVisualHeight + theme.metrics.spacing.xl)
                    .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.groupedCard, style: .continuous))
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
