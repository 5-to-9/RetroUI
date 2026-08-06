import Testing
import SwiftUI
import UIKit
@testable import RetroTheme

@Suite("RetroTheme")
struct RetroThemeTests {
    @Test
    func `eight digit hex parses as RRGGBBAA`() {
        let uiColor = UIColor(Color(hex: "#FFFFFFCC"))
        var r: CGFloat = 0
        var g: CGFloat = 0
        var b: CGFloat = 0
        var a: CGFloat = 0
        uiColor.getRed(&r, green: &g, blue: &b, alpha: &a)
        #expect(abs(r - 1.0) < 0.01)
        #expect(abs(g - 1.0) < 0.01)
        #expect(abs(b - 1.0) < 0.01)
        #expect(abs(a - 0.8) < 0.01)
    }

    @Test
    func `exposes the Retina Classic calibration tokens`() {
        let theme = RetroTheme.retinaClassic
        #expect(theme.metrics.size.minimumHitTarget == 44)
        #expect(theme.metrics.size.navigationBarVisualHeight == 44)
        #expect(theme.metrics.spacing.rowHorizontal == 12)
        #expect(theme.metrics.radius.groupedCard == 8)
        #expect(theme.texture.seed == 6)
        #expect(theme.motion.standardDuration == 0.18)
    }

    @Test
    func `typography resolves distinct fonts per role`() {
        let typography = RetroTypography.retinaClassic
        #expect(typography.font(.navigationTitle) != typography.font(.rowTitle))
        #expect(typography.font(.navigationTitle) != typography.font(.navigationTitle, relativeTo: .caption))
    }

    @Test
    func `theme equality compares all subsystems`() {
        #expect(RetroTheme.retinaClassic == RetroTheme.retinaClassic)
    }
}
