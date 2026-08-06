import SwiftUI
import RetroTheme
import RetroEffects
import RetroComponents

/// The gallery destinations reachable from the catalog root.
enum CatalogDestination: Hashable {
    case bars
    case rows
    case buttons
    case controls
}

/// Live catalog of every Retina Classic component. The root is a category list;
/// each row pushes a dedicated gallery so the navigation stack, retro chrome,
/// and back button are all exercised. Each component also carries its own
/// `#Preview` in the library for the Xcode canvas.
public struct ComponentCatalogView: View {
    @Environment(\.retroTheme) private var theme

    public init() {}

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: theme.metrics.spacing.groupGap) {
                    categoriesSection
                }
                .padding(.horizontal, theme.metrics.spacing.screenHorizontal)
                .padding(.top, theme.metrics.spacing.sm)
                .padding(.bottom, theme.metrics.spacing.xxl)
            }
            .scrollContentBackground(.hidden)
            .retroLinenBackground()
            .retroNavigationBar("RetroUI")
            .navigationDestination(for: CatalogDestination.self) { destination in
                switch destination {
                case .bars: BarsGallery()
                case .rows: RowsGallery()
                case .buttons: ButtonsGallery()
                case .controls: ControlsGallery()
                }
            }
        }
    }

    private var categoriesSection: some View {
        RetroGroupedSection(title: "Components") {
            NavigationLink(value: CatalogDestination.bars) {
                RetroListRow(
                    title: "Bars & Chrome",
                    subtitle: "Navigation bar, tab bar",
                    systemImage: "rectangle.topthird.inset.filled",
                    iconColor: .blue,
                    accessory: .disclosure
                )
            }
            RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
            NavigationLink(value: CatalogDestination.rows) {
                RetroListRow(
                    title: "Grouped Rows",
                    subtitle: "Cards, list rows, icon wells",
                    systemImage: "square.grid.3x3.fill",
                    iconColor: .green,
                    accessory: .disclosure
                )
            }
            RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
            NavigationLink(value: CatalogDestination.buttons) {
                RetroListRow(
                    title: "Buttons",
                    subtitle: "Glossy, bar, back arrow, add",
                    systemImage: "cursorarrow.click",
                    iconColor: .orange,
                    accessory: .disclosure
                )
            }
            RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
            NavigationLink(value: CatalogDestination.controls) {
                RetroListRow(
                    title: "Controls",
                    subtitle: "Toggles, sliders, segmented, search",
                    systemImage: "slider.horizontal.3",
                    iconColor: .red,
                    accessory: .disclosure
                )
            }
        }
    }
}

#Preview {
    ComponentCatalogView()
        .retroTheme(.retinaClassic)
}
