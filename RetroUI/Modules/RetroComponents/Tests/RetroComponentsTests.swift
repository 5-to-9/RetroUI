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
}
