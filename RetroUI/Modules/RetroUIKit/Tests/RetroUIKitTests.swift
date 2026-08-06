import Testing
import SwiftUI
@testable import RetroUIKit

@Suite("RetroUIKit")
struct RetroUIKitTests {
    @Test
    func `switch control wraps a binding`() {
        var isOn = true
        let control = RetroSwitchControl(isOn: Binding(get: { isOn }, set: { isOn = $0 }))
        _ = control
        #expect(isOn)
    }

    @Test
    func `slider control wraps a binding`() {
        var value: Double = 0.5
        let control = RetroSliderControl(value: Binding(get: { value }, set: { value = $0 }), in: 0...10)
        _ = control
        #expect(value == 0.5)
    }
}
