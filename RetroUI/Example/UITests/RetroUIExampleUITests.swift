import XCTest

/// Functional UI tests for the RetroUIExample catalog. Each test drives a real
/// control through the accessibility layer and asserts the bound state changes.
/// Tests that exercise controls first navigate into the matching gallery.
///
/// Note: UI test bundles cannot use Swift Testing — Xcode's build system aliases
/// the Testing module to `_Testing_Unavailable` for `.uiTests` targets — so these
/// use XCTest while unit and snapshot tests use Swift Testing.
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

    func testPinstripeSelectionAndBack() {
        openGallery("Scaffolds & Layout")
        let favorite = app.buttons["Favorites"]
        XCTAssertTrue(favorite.waitForExistence(timeout: 5))
        favorite.tap()
        XCTAssertTrue(favorite.isSelected)
        XCTAssertFalse(app.buttons["All"].isSelected)
        popToRoot()
    }

    // MARK: - Helpers

    /// Scrolls until `element` is on screen and hittable, waiting for the
    /// catalog to render first so early swipes don't hit an empty scroll view.
    /// Waits for a pushed gallery's Back button rather than the nav bar, since
    /// the Music Player reference hides the system navigation bar.
    private func scrollTo(_ element: XCUIElement, maxSwipes: Int = 10) {
        XCTAssertTrue(app.buttons["Back"].firstMatch.waitForExistence(timeout: 10), "App should render")
        for _ in 0..<maxSwipes {
            if element.exists && element.isHittable {
                return
            }
            app.swipeUp()
        }
        XCTAssertTrue(element.exists, "Element should exist after scrolling")
    }

    /// Pushes the gallery for a category by tapping its row on the root list.
    /// The gallery is considered open once its custom Back button appears.
    private func openGallery(_ title: String) {
        let row = app.staticTexts[title]
        XCTAssertTrue(row.waitForExistence(timeout: 10), "Category row \(title) should exist")
        row.tap()
        XCTAssertTrue(app.buttons["Back"].waitForExistence(timeout: 5), "Gallery \(title) should push with a Back button")
    }

    /// Returns to the catalog root by tapping the gallery Back button.
    private func popToRoot() {
        let back = app.buttons["Back"].firstMatch
        XCTAssertTrue(back.exists, "A gallery Back button should be visible")
        back.tap()
        XCTAssertTrue(app.staticTexts["Bars & Chrome"].waitForExistence(timeout: 5), "Should return to the catalog root")
    }

    /// A toggle row is exposed as a switch (or, in the worst case, a button)
    /// whose label contains the row title.
    private func toggleRow(containing label: String) -> XCUIElement {
        let predicate = NSPredicate(format: "label CONTAINS %@", label)
        let asSwitch = app.switches.matching(predicate).firstMatch
        return asSwitch.exists ? asSwitch : app.buttons.matching(predicate).firstMatch
    }

    // MARK: - Navigation

    func testCatalogLoads() {
        XCTAssertTrue(app.navigationBars.firstMatch.waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["RetroUI"].waitForExistence(timeout: 5))
        for row in ["Bars & Chrome", "Scaffolds & Layout", "Grouped Rows", "Buttons", "Controls", "Alerts & Sheets", "Media", "Settings (Reference)", "Music Player (Reference)"] {
            XCTAssertTrue(app.staticTexts[row].exists, "Missing category \(row)")
        }
    }

    func testGalleryPushesAndBackPops() {
        openGallery("Grouped Rows")
        XCTAssertTrue(app.staticTexts["Profile"].waitForExistence(timeout: 5), "Rows gallery content should render")
        popToRoot()
    }

    func testEachGalleryOpens() {
        for gallery in ["Bars & Chrome", "Scaffolds & Layout", "Grouped Rows", "Buttons", "Controls", "Alerts & Sheets", "Media", "Settings (Reference)", "Music Player (Reference)"] {
            openGallery(gallery)
            XCTAssertTrue(app.buttons["Back"].firstMatch.exists, "Back button should exist in \(gallery)")
            popToRoot()
        }
    }

    // MARK: - SwiftUI controls

    func testRetroToggleFlipsValue() {
        openGallery("Controls")
        let toggle = toggleRow(containing: "Airplane Mode")
        scrollTo(toggle)
        let before = toggle.value as? String
        toggle.tap()
        let after = toggle.value as? String
        XCTAssertNotEqual(before, after, "Tapping the toggle row should flip its On/Off value")
    }

    func testSegmentedControlMovesSelection() {
        openGallery("Controls")
        let day = app.buttons["Day"]
        let week = app.buttons["Week"]
        scrollTo(day)
        XCTAssertTrue(day.isSelected, "Day starts selected")
        week.tap()
        XCTAssertTrue(week.isSelected, "Week should be selected after tapping it")
        XCTAssertFalse(day.isSelected, "Day should be deselected after tapping Week")
    }

    func testRetroSliderRespondsToDrag() {
        openGallery("Controls")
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
        openGallery("Controls")
        let field = app.textFields.firstMatch
        scrollTo(field)
        XCTAssertTrue(field.isHittable)
        field.tap()
        field.typeText("union")
        XCTAssertEqual(field.value as? String, "union")
    }

    // MARK: - UIKit wrappers

    func testUIKitSwitchWorks() {
        openGallery("Controls")
        let uiSwitch = app.switches["retro.uiSwitch"]
        scrollTo(uiSwitch)
        let before = uiSwitch.value as? String
        uiSwitch.tap()
        let after = uiSwitch.value as? String
        XCTAssertNotEqual(before, after, "Tapping the UISwitch should flip its value")
    }

    func testUIKitSliderAdjusts() {
        openGallery("Controls")
        let slider = app.sliders["retro.uiSlider"]
        scrollTo(slider)
        let before = slider.value as? String
        slider.adjust(toNormalizedSliderPosition: 0.75)
        let after = slider.value as? String
        XCTAssertNotEqual(before, after, "Adjusting the UISlider should change its value")
    }

    // MARK: - New galleries

    func testBrushedMetalSliderRespondsToDrag() {
        openGallery("Media")
        let slider = app.descendants(matching: .any)["retro.volumeSlider"]
        scrollTo(slider)
        let before = slider.value as? String
        let start = slider.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.5))
        let end = slider.coordinate(withNormalizedOffset: CGVector(dx: 0.8, dy: 0.5))
        start.press(forDuration: 0.1, thenDragTo: end)
        let after = slider.value as? String
        XCTAssertNotEqual(before, after, "Dragging the brushed-metal slider should change its value")
    }

    func testRetroActionSheetPresentsAndCancels() {
        openGallery("Alerts & Sheets")
        let present = app.buttons["retro.presentSheet"]
        scrollTo(present)
        present.tap()
        let delete = app.buttons["Delete Draft"]
        XCTAssertTrue(delete.waitForExistence(timeout: 5), "Action sheet should present with its actions")
        let cancel = app.buttons["Cancel"]
        XCTAssertTrue(cancel.exists, "Cancel button should exist on the presented sheet")
        cancel.tap()
        XCTAssertFalse(delete.exists, "Action sheet should dismiss after Cancel")
    }

    func testRetroActionSheetActionDismisses() {
        openGallery("Alerts & Sheets")
        let present = app.buttons["retro.presentSheet"]
        scrollTo(present)
        present.tap()
        let save = app.buttons["Save Draft"]
        XCTAssertTrue(save.waitForExistence(timeout: 5), "Action sheet should present with its actions")
        save.tap()
        XCTAssertFalse(app.buttons["Save Draft"].exists, "Action sheet should dismiss after a non-cancel action")
    }

    func testRetroAlertPresentsAndDismisses() {
        openGallery("Alerts & Sheets")
        let present = app.buttons["retro.presentAlert"]
        scrollTo(present)
        present.tap()
        XCTAssertTrue(app.staticTexts["Turn On Location Services"].waitForExistence(timeout: 5), "Alert should present")
        app.buttons["Cancel"].tap()
        XCTAssertFalse(app.staticTexts["Turn On Location Services"].exists, "Alert should dismiss after Cancel")
    }

    func testRetroPresentationsWorkSequentially() {
        openGallery("Alerts & Sheets")
        let presentAlert = app.buttons["retro.presentAlert"]
        let presentSheet = app.buttons["retro.presentSheet"]
        scrollTo(presentAlert)

        presentAlert.tap()
        XCTAssertTrue(app.staticTexts["Turn On Location Services"].waitForExistence(timeout: 5), "Alert should present")
        app.buttons["Cancel"].tap()
        XCTAssertFalse(app.staticTexts["Turn On Location Services"].exists, "Alert should dismiss after Cancel")

        presentSheet.tap()
        XCTAssertTrue(app.buttons["Save Draft"].waitForExistence(timeout: 5), "Sheet should present after the alert")
        app.buttons["Cancel"].tap()
        XCTAssertFalse(app.buttons["Save Draft"].exists, "Sheet should dismiss after Cancel")
    }

    func testTextFieldAcceptsText() {
        openGallery("Alerts & Sheets")
        let email = app.textFields.element(boundBy: 1)
        scrollTo(email)
        email.tap()
        email.typeText("jane@example.com")
        XCTAssertEqual(email.value as? String, "jane@example.com")
    }

    // MARK: - Reference screens

    func testReferenceSettingsToggleFlips() {
        openGallery("Settings (Reference)")
        let toggle = app.switches.firstMatch
        scrollTo(toggle)
        let before = toggle.value as? String
        toggle.tap()
        let after = toggle.value as? String
        XCTAssertNotEqual(before, after, "Airplane Mode switch should flip")
    }

    func testReferenceVolumeSliderAdjusts() {
        openGallery("Music Player (Reference)")
        let slider = app.descendants(matching: .any)["reference.volumeSlider"]
        scrollTo(slider)
        let before = slider.value as? String
        let start = slider.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.5))
        let end = slider.coordinate(withNormalizedOffset: CGVector(dx: 0.8, dy: 0.5))
        start.press(forDuration: 0.1, thenDragTo: end)
        let after = slider.value as? String
        XCTAssertNotEqual(before, after, "Music volume slider should change its value")
    }

    // MARK: - Visual evidence

    /// Captures catalog screenshots across galleries and control states into
    /// the xcresult for the matched screenshot-review workflow.
    func testCaptureCatalogScreenshots() {
        attachScreenshot("00-catalog-root")

        openGallery("Grouped Rows")
        attachScreenshot("01-grouped-rows")
        popToRoot()

        openGallery("Buttons")
        attachScreenshot("02-buttons")
        popToRoot()

        openGallery("Controls")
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
        let uiSwitch = app.switches["retro.uiSwitch"]
        scrollTo(uiSwitch)
        attachScreenshot("06-uikit-wrappers")
        popToRoot()

        openGallery("Bars & Chrome")
        attachScreenshot("07-bars-chrome")
        popToRoot()

        openGallery("Alerts & Sheets")
        attachScreenshot("08-alerts-and-sheets")
        popToRoot()

        openGallery("Media")
        attachScreenshot("09-media-composition")
        popToRoot()

        openGallery("Settings (Reference)")
        attachScreenshot("10-settings-reference")
        popToRoot()

        openGallery("Music Player (Reference)")
        attachScreenshot("11-music-player-reference")
    }

    private func attachScreenshot(_ name: String) {
        let attachment = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
