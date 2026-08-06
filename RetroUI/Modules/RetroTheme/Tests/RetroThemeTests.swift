import XCTest
@testable import RetroTheme

final class RetroThemeTests: XCTestCase {
    func testRetinaClassicThemeProvidesTokens() {
        let theme = RetroTheme.retinaClassic
        XCTAssertEqual(theme.metrics.size.minimumHitTarget, 44)
        XCTAssertEqual(theme.metrics.size.navigationBarVisualHeight, 44)
        XCTAssertEqual(theme.metrics.spacing.rowHorizontal, 12)
        XCTAssertEqual(theme.metrics.radius.groupedCard, 10)
        XCTAssertNotNil(theme.colors.chrome.navigationTop)
        XCTAssertNotNil(theme.colors.background.groupedCard)
    }

    func testTypographyReturnsScaledFonts() {
        let typography = RetroTypography.retinaClassic
        XCTAssertNotNil(typography.font(.navigationTitle))
        XCTAssertNotNil(typography.font(.buttonLabel, relativeTo: .subheadline))
    }

    func testThemeIsEquatable() {
        XCTAssertEqual(RetroTheme.retinaClassic, RetroTheme.retinaClassic)
    }
}
