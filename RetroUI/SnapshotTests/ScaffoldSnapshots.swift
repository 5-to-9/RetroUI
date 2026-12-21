import Testing
import SwiftUI
import RetroComponents
import RetroStyles
import RetroTheme

@MainActor
@Suite("Scaffolds")
struct ScaffoldSnapshots {
    @Test(arguments: [320, 844])
    func `pinstripe screen paints its own controls`(width: Int) {
        assertRetroSnapshot(
            NavigationStack {
                RetroScreen("Options") {
                    RetroGroupedSection(title: "Display") {
                        RetroSegmentedControl(selection: .constant(0), options: [("All", 0), ("Favorites", 1)])
                        RetroListRow(title: "Website", systemImage: "globe", iconColor: .blue, accessory: .externalLink)
                        RetroSeparator()
                        Toggle("Sounds", isOn: .constant(true)).toggleStyle(.retro)
                        RetroSeparator()
                        Toggle("Haptics", isOn: .constant(false)).toggleStyle(.retro)
                    }
                }
            }
            .retroTheme(.pinstripeClassic),
            width: CGFloat(width),
            height: 300,
            testName: "pinstripe-controls-\(width)"
        )
    }

    @Test(arguments: [320, 844])
    func `screen header spans the viewport above inset rows`(width: Int) {
        assertRetroSnapshot(
            NavigationStack {
                RetroScreen("Directory", showsBackButton: false) {
                    Text("Featured").frame(maxWidth: .infinity).background(.secondary)
                } content: {
                    RetroGroupedSection(title: "People") {
                        RetroListRow(title: "Jane Appleseed")
                    }
                }
            },
            width: CGFloat(width),
            height: 280,
            testName: "screen-header-\(width)"
        )
    }

    @Test
    func `retro screen renders chrome with title and content`() {
        assertRetroSnapshot(
            NavigationStack {
                RetroScreen("Profile", showsBackButton: true) {
                    RetroGroupedSection(title: "Profile") {
                        RetroRows {
                            RetroListRow(title: "Name", value: "Jane Appleseed")
                            RetroListRow(title: "Notifications", systemImage: "bell.fill", iconColor: .red, accessory: .disclosure)
                        }
                    }
                }
            },
            width: 320,
            height: 420
        )
    }

    @Test
    func `rows render with automatic separators`() {
        assertRetroSnapshot(
            RetroGroupedSection(title: "Auto") {
                RetroRows {
                    RetroListRow(title: "No icon", value: "inset 0")
                    RetroListRow(title: "With icon", systemImage: "gear", iconColor: .gray, accessory: .disclosure)
                    RetroListRow(title: "Another icon row", systemImage: "bell.fill", iconColor: .red)
                }
            }
            .padding(16),
            width: 320,
            height: 220
        )
    }

    @Test
    func `rows render with an overridden separator inset`() {
        assertRetroSnapshot(
            RetroGroupedSection(title: "Inset") {
                RetroRows(separatorInset: 24) {
                    RetroListRow(title: "Inset 24", systemImage: "music.note", iconColor: .green, accessory: .disclosure)
                    RetroListRow(title: "Inset 24 too", systemImage: "heart.fill", iconColor: .red)
                }
            }
            .padding(16),
            width: 320,
            height: 160
        )
    }

    @Test
    func `lazy data driven rows render`() {
        assertRetroSnapshot(
            RetroGroupedSection(title: "Lazy") {
                RetroRows(0..<6, lazy: true, id: \.self) { index in
                    RetroListRow(title: "Row \(index)", value: index.isMultiple(of: 2) ? "even" : "odd", accessory: .disclosure)
                }
            }
            .padding(16),
            width: 320,
            height: 320
        )
    }
}
