import Testing
@testable import RetroTheme

@Suite("RetroTheme")
struct RetroThemeTests {
    @Test
    func `exposes the Retina Classic calibration tokens`() {
        let theme = RetroTheme.retinaClassic
        #expect(theme.metrics.size.minimumHitTarget == 44)
        #expect(theme.metrics.size.navigationBarVisualHeight == 44)
        #expect(theme.metrics.spacing.rowHorizontal == 12)
        #expect(theme.metrics.radius.groupedCard == 10)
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
