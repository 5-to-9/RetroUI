import XCTest

/// Functional UI tests for the RetroUIExample catalog. Each test drives a real
/// control through the accessibility layer and asserts the bound state changes.
final class RetroUIExampleUITests: XCTestCase {
    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    override func tearDownWithError() throws {
        app = nil
    }

    // MARK: - Helpers

    /// Scrolls the catalog until `element` is on screen and hittable.
    /// Waits for the catalog to render before scrolling so early swipes don't
    /// happen on an empty scroll view.
    private func scrollTo(_ element: XCUIElement, maxSwipes: Int = 10) {
        XCTAssertTrue(app.staticTexts["Controls"].waitForExistence(timeout: 10), "Catalog should render")
        for _ in 0..<maxSwipes {
            if element.exists && element.isHittable {
                return
            }
            app.swipeUp()
        }
        XCTAssertTrue(element.exists, "Element should exist after scrolling")
    }

    /// A toggle row is exposed as a switch (or, in the worst case, a button)
    /// whose label contains the row title.
    private func toggleRow(containing label: String) -> XCUIElement {
        let predicate = NSPredicate(format: "label CONTAINS %@", label)
        let asSwitch = app.switches.matching(predicate).firstMatch
        return asSwitch.exists ? asSwitch : app.buttons.matching(predicate).firstMatch
    }

    // MARK: - Catalog loads

    func testCatalogLoads() {
        XCTAssertTrue(app.navigationBars.firstMatch.waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["RetroUI"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["Grouped Rows"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["Controls"].exists)
    }

    // MARK: - SwiftUI controls

    func testRetroToggleFlipsValue() {
        let toggle = toggleRow(containing: "Airplane Mode")
        scrollTo(toggle)
        if !toggle.exists {
            print("=== DEBUG HIERARCHY ===")
            print(app.debugDescription)
        }
        let before = toggle.value as? String
        toggle.tap()
        let after = toggle.value as? String
        XCTAssertNotEqual(before, after, "Tapping the toggle row should flip its On/Off value")
    }

    func testSegmentedControlMovesSelection() {
        let day = app.buttons["Day"]
        let week = app.buttons["Week"]
        scrollTo(day)
        XCTAssertTrue(day.isSelected, "Day starts selected")
        week.tap()
        XCTAssertTrue(week.isSelected, "Week should be selected after tapping it")
        XCTAssertFalse(day.isSelected, "Day should be deselected after tapping Week")
    }

    func testRetroSliderRespondsToDrag() {
        let slider = app.descendants(matching: .any)["retro.brightness"]
        scrollTo(slider)
        let before = slider.value as? String
        let start = slider.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.5))
        let end = slider.coordinate(withNormalizedOffset: CGVector(dx: 0.8, dy: 0.5))
        start.press(forDuration: 0.1, thenDragTo: end)
        let after = slider.value as? String
        XCTAssertNotEqual(before, after, "Dragging the slider should change its value")
    }

    func testSearchFieldAcceptsText() {
        let field = app.textFields.firstMatch
        scrollTo(field)
        XCTAssertTrue(field.isHittable)
        field.tap()
        if !field.waitForExistence(timeout: 2) {
            field.tap()
        }
        field.typeText("union")
        XCTAssertEqual(field.value as? String, "union")
    }

    // MARK: - UIKit wrappers

    func testUIKitSwitchWorks() {
        let uiSwitch = app.switches["retro.uiSwitch"]
        scrollTo(uiSwitch)
        let before = uiSwitch.value as? String
        uiSwitch.tap()
        let after = uiSwitch.value as? String
        XCTAssertNotEqual(before, after, "Tapping the UISwitch should flip its value")
    }

    func testUIKitSliderAdjusts() {
        let slider = app.sliders["retro.uiSlider"]
        scrollTo(slider)
        let before = slider.value as? String
        slider.adjust(toNormalizedSliderPosition: 0.75)
        let after = slider.value as? String
        XCTAssertNotEqual(before, after, "Adjusting the UISlider should change its value")
    }

    // MARK: - Visual evidence

    /// Captures catalog screenshots across sections and control states into the
    /// xcresult for the matched screenshot-review workflow.
    func testCaptureCatalogScreenshots() {
        let top = app.staticTexts["Grouped Rows"]
        XCTAssertTrue(top.waitForExistence(timeout: 10))
        attachScreenshot("01-grouped-rows")

        app.swipeUp()
        let controls = app.staticTexts["Controls"]
        scrollTo(controls)
        attachScreenshot("02-buttons-section")

        app.swipeUp()
        let toggle = toggleRow(containing: "Airplane Mode")
        scrollTo(toggle)
        attachScreenshot("03-controls-default")

        toggle.tap()
        attachScreenshot("04-toggle-on")

        let week = app.buttons["Week"]
        if week.exists && week.isHittable {
            week.tap()
            attachScreenshot("05-segmented-week")
        }

        app.swipeUp()
        let uiSwitch = app.switches["retro.uiSwitch"]
        scrollTo(uiSwitch)
        attachScreenshot("06-uikit-wrappers")
    }

    private func attachScreenshot(_ name: String) {
        let attachment = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
