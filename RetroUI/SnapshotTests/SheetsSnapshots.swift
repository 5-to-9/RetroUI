import Testing
import SwiftUI
import RetroComponents

@MainActor
@Suite("Alerts & sheets")
struct SheetsSnapshots {
    // Panels snapshot at their fixed max width: auto sizing collapses them to a
    // narrow sliver (the multiline text wraps at ~zero proposal width).
    @Test
    func `alert panel renders with two standard buttons`() {
        assertRetroSnapshot(
            RetroAlertPanel(
                title: "Turn On Location Services",
                message: "Allow RetroUI to determine your location.",
                buttons: [
                    .init(title: "Settings") {},
                    .init(title: "Cancel") {},
                ]
            )
            .frame(width: 286)
            .padding(16)
        )
    }

    @Test
    func `alert panel renders with a destructive button`() {
        assertRetroSnapshot(
            RetroAlertPanel(
                title: "Delete Photo?",
                message: "This cannot be undone.",
                buttons: [
                    .init(title: "Delete", style: .destructive) {},
                    .init(title: "Cancel") {},
                ]
            )
            .frame(width: 286)
            .padding(16)
        )
    }

    @Test
    func `action sheet panel renders with destructive and cancel`() {
        assertRetroSnapshot(
            RetroActionSheetPanel(
                actions: [
                    .init(title: "Delete Draft", style: .destructive) {},
                    .init(title: "Save Draft", style: .normal) {},
                ],
                cancelTitle: "Cancel"
            )
            .frame(width: 286)
            .padding(16)
        )
    }
}
