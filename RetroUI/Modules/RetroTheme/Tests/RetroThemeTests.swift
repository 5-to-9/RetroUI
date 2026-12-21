import Testing
import SwiftUI
import UIKit
@testable import RetroTheme

@Suite("RetroTheme")
struct RetroThemeTests {
    @Test
    func `safe width bounds content without mutating the base theme`() {
        let base = RetroTheme.pinstripeClassic
        let tablet = base.fittingScreen(width: 1360, maximumContentWidth: 1120, minimumGutter: 24)
        #expect(tablet.metrics.spacing.screenHorizontal == 120)
        #expect(base.fittingScreen(width: 820, maximumContentWidth: 1120, minimumGutter: 24).metrics.spacing.screenHorizontal == 24)
        #expect(base.fittingScreen(width: 390, maximumContentWidth: 1120) == base)
    }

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
    func `glyph roles resolve to fixed size system fonts`() {
        let typography = RetroTypography.retinaClassic
        #expect(typography.font(.glyph) == typography.font(.glyph, relativeTo: .caption), "Glyph roles ignore the text style")
        #expect(typography.font(.glyph) != typography.font(.glyphSmall))
        #expect(typography.font(.badge) != typography.font(.glyph))
    }

    @Test
    func `theme exposes shadow recipes`() {
        let theme = RetroTheme.retinaClassic
        #expect(theme.shadows.groupedCard.blur == 2)
        #expect(theme.shadows.groupedCard.opacity == 0.15)
        #expect(theme.shadows.floatingPanel.blur == 8)
        #expect(theme.shadows.sliderThumb.y == 1.5)
        #expect(theme.shadows.toggleThumb.blur == 1)
    }

    @Test
    func `theme equality compares all subsystems`() {
        #expect(RetroTheme.retinaClassic == RetroTheme.retinaClassic)
    }
}
