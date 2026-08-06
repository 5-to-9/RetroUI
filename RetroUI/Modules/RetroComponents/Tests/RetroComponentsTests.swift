import Testing
import SwiftUI
@testable import RetroComponents

@Suite("RetroComponents")
struct RetroComponentsTests {
    @Test
    func `row accessories are equatable`() {
        #expect(RetroListRow.RetroListRowAccessory.disclosure == .disclosure)
        #expect(RetroListRow.RetroListRowAccessory.disclosure != .checkmark)
    }

    @Test
    func `grouped card is constructible`() {
        let card = RetroGroupedCard { Text("Hello") }
        _ = card
    }

    @Test
    func `segmented control is constructible`() {
        var selection = "a"
        let control = RetroSegmentedControl(
            selection: Binding(get: { selection }, set: { selection = $0 }),
            options: [("A", "a"), ("B", "b")]
        )
        _ = control
        #expect(selection == "a")
    }

    @Test
    func `segmented control accepts explicit segments`() {
        var selection = "a"
        let control = RetroSegmentedControl(
            selection: Binding(get: { selection }, set: { selection = $0 }),
            segments: [
                RetroSegment(title: "Alpha", value: "a"),
                RetroSegment(title: "Beta", value: "b"),
            ]
        )
        _ = control
        #expect(RetroSegment(title: "X", value: "x").title == "X")
        #expect(selection == "a")
    }

    @Test
    func `rows builder collects rows`() {
        @RetroRowsBuilder var rows: [RetroListRow] {
            RetroListRow(title: "One")
            RetroListRow(title: "Two")
            RetroListRow(title: "Three")
        }
        #expect(rows.count == 3)
        #expect(rows[0].title == "One")
        #expect(rows[2].title == "Three")
    }

    @Test
    func `rows builder supports conditionals`() {
        let includeExtra = true
        @RetroRowsBuilder var rows: [RetroListRow] {
            RetroListRow(title: "Base")
            if includeExtra {
                RetroListRow(title: "Extra")
            }
        }
        #expect(rows.count == 2)
    }

    @Test
    func `screen scaffold is constructible`() {
        let screen = RetroScreen("Profile") {
            Text("Content")
        }
        _ = screen
        #expect(screen.title == "Profile")
        #expect(screen.showsBackButton == true)
    }

    @Test
    func `navigation bar modifier is constructible with a back button`() {
        let content = Text("Body").retroNavigationBar("Settings", showsBackButton: true)
        _ = content
    }

    @Test
    func `alert modifier is constructible`() {
        var presented = true
        let content = Text("Body").retroAlert(
            title: "Title",
            message: "Message",
            isPresented: Binding(get: { presented }, set: { presented = $0 }),
            buttons: [.init(title: "OK") {}]
        )
        _ = content
        #expect(presented == true)
    }

    @Test
    func `action sheet modifier is constructible`() {
        var presented = true
        let content = Text("Body").retroActionSheet(
            isPresented: Binding(get: { presented }, set: { presented = $0 }),
            actions: [.init(title: "Delete", style: .destructive) {}],
            cancelTitle: "Cancel"
        )
        _ = content
        #expect(presented == true)
    }

    @Test
    @MainActor
    func `presentation coordinator keeps a single active panel`() {
        let coordinator = RetroPresentationCoordinator()
        let first = UUID()
        let second = UUID()

        coordinator.present(.actionSheet, token: first)
        coordinator.present(.alert, token: second)

        #expect(coordinator.active?.token == second)
        #expect(coordinator.active?.panel == .alert)

        coordinator.dismiss(token: first)
        #expect(coordinator.active?.token == second, "Dismissing a stale token must not clear the active panel")

        coordinator.dismiss(token: second)
        #expect(coordinator.active == nil)
    }
}
