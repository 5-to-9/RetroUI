import XCTest
@testable import RetroComponents
import SwiftUI

final class RetroComponentsTests: XCTestCase {
    func testRowAccessoryEquatable() {
        XCTAssertEqual(RetroListRow.RetroListRowAccessory.disclosure, .disclosure)
        XCTAssertNotEqual(RetroListRow.RetroListRowAccessory.disclosure, .checkmark)
    }

    func testGroupedCardConstructible() {
        let card = RetroGroupedCard { Text("Hello") }
        XCTAssertNotNil(card)
    }

    func testSegmentedControlConstructible() {
        var selection = "a"
        let control = RetroSegmentedControl(
            selection: Binding(get: { selection }, set: { selection = $0 }),
            options: [("A", "a"), ("B", "b")]
        )
        XCTAssertNotNil(control)
    }
}
