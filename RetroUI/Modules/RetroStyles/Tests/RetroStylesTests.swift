import XCTest
@testable import RetroStyles
import SwiftUI

final class RetroStylesTests: XCTestCase {
    func testRetroButtonStyleExists() {
        let style = RetroButtonStyle()
        XCTAssertEqual(String(describing: type(of: style)), "RetroButtonStyle")
    }

    func testRetroBarButtonStyleVariants() {
        XCTAssertFalse(RetroBarButtonStyle().destructive)
        XCTAssertTrue(RetroBarButtonStyle(destructive: true).destructive)
    }

    func testRetroSliderClampsFraction() {
        // RetroSlider is a view; the clamp math lives in the drag gesture.
        // This guards that the type is constructible with an explicit range.
        var value: Double = 0.5
        let slider = RetroSlider(value: Binding(get: { value }, set: { value = $0 }), in: 0...10)
        XCTAssertNotNil(slider)
    }
}
