import Testing
import SwiftUI
import RetroComponents

@MainActor
@Suite("Chrome")
struct ChromeSnapshots {
    @Test
    func `navigation chrome renders with an embossed title`() {
        assertRetroSnapshot(
            ZStack {
                RetroNavigationChrome()
                RetroNavigationTitle("Settings")
            },
            width: 320,
            height: 44
        )
    }

    @Test
    func `tab bar chrome renders`() {
        assertRetroSnapshot(
            RetroTabBarChrome(),
            width: 320,
            height: 49
        )
    }
}
