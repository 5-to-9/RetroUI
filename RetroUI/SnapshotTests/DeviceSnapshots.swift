import Testing
import SwiftUI
import RetroComponents
import RetroEffects

@MainActor
@Suite("Device layouts")
struct DeviceSnapshots {
    /// iPhone 17 Pro landscape logical width.
    private let phoneLandscapeWidth: CGFloat = 874
    /// iPad Pro 11-inch landscape logical width.
    private let padLandscapeWidth: CGFloat = 1194

    @Test
    func `navigation chrome renders at iPad landscape width`() {
        assertRetroSnapshot(
            ZStack {
                RetroNavigationChrome()
                RetroNavigationTitle("Settings")
            },
            width: padLandscapeWidth,
            height: 44
        )
    }

    @Test
    func `tab bar chrome renders at iPad landscape width`() {
        assertRetroSnapshot(
            RetroTabBarChrome(),
            width: padLandscapeWidth,
            height: 49
        )
    }

    @Test
    func `linen canvas renders at iPad landscape size`() {
        assertRetroSnapshot(
            RetroLinenBackground(),
            width: padLandscapeWidth,
            height: 400
        )
    }

    @Test
    func `grouped card renders at iPhone landscape width`() {
        assertRetroSnapshot(
            RetroGroupedSection(title: "Profile") {
                RetroListRow(title: "Name", value: "Jane Appleseed")
                RetroSeparator(inset: 12)
                RetroListRow(title: "Email", value: "jane@example.com", accessory: .disclosure)
            }
            .padding(16),
            width: phoneLandscapeWidth,
            height: 320
        )
    }

    @Test
    func `grouped card renders at iPad landscape width`() {
        assertRetroSnapshot(
            RetroGroupedSection(title: "Profile") {
                RetroListRow(title: "Name", value: "Jane Appleseed")
                RetroSeparator(inset: 12)
                RetroListRow(title: "Email", value: "jane@example.com", accessory: .disclosure)
                RetroSeparator(inset: 12)
                RetroListRow(title: "General", systemImage: "gear", iconColor: .gray, accessory: .disclosure)
            }
            .padding(16),
            width: padLandscapeWidth,
            height: 360
        )
    }
}
