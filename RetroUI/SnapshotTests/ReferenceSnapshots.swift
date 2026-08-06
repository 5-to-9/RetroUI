import Testing
import SwiftUI
import RetroReference

@MainActor
@Suite("Reference screens")
struct ReferenceSnapshots {
    @Test
    func `settings reference renders`() {
        assertRetroSnapshot(
            SettingsScreenExample(),
            width: 320,
            height: 560
        )
    }

    @Test
    func `music player reference renders`() {
        assertRetroSnapshot(
            MusicPlayerScreenExample(),
            width: 320,
            height: 520
        )
    }
}
