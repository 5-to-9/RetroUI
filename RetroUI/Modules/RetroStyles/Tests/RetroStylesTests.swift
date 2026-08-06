import Testing
import SwiftUI
@testable import RetroStyles

@Suite("RetroStyles")
struct RetroStylesTests {
    @Test
    func `retro button style is constructible`() {
        #expect(String(describing: type(of: RetroButtonStyle())) == "RetroButtonStyle")
    }

    @Test
    func `bar button style exposes a destructive variant`() {
        #expect(!RetroBarButtonStyle().destructive)
        #expect(RetroBarButtonStyle(destructive: true).destructive)
    }

    @Test
    func `slider is constructible with an explicit range`() {
        var value: Double = 5
        let slider = RetroSlider(value: Binding(get: { value }, set: { value = $0 }), in: 0...10)
        _ = slider
        #expect(value == 5)
    }
}
