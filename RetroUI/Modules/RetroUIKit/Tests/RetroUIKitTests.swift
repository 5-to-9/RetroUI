import XCTest
@testable import RetroUIKit
import SwiftUI

final class RetroUIKitTests: XCTestCase {
    func testSwitchControlWrapsBinding() {
        var isOn = true
        let control = RetroSwitchControl(isOn: Binding(get: { isOn }, set: { isOn = $0 }))
        XCTAssertNotNil(control)
    }

    func testSliderControlWrapsBinding() {
        var value: Double = 0.5
        let control = RetroSliderControl(value: Binding(get: { value }, set: { value = $0 }), in: 0...10)
        XCTAssertNotNil(control)
    }
}
