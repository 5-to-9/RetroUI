import SnapshotTesting
import SwiftUI
import UIKit
import RetroTheme

/// Renders a SwiftUI component with the default Retina Classic theme and
/// snapshots it against the stored reference (PNG in `__Snapshots__/`), in BOTH
/// light and dark appearances so both are covered automatically.
///
/// Sizing is automatic (`sizeThatFits`) by default so discrete components snap
/// at their natural size. Pass `width`/`height` only when a component must
/// render in an explicit container — cards, full-bleed chrome bars, canvas
/// backgrounds, and accessibility-size composites.
///
/// First run auto-records missing snapshots (test fails with a "recorded"
/// message); subsequent runs assert pixel equality. Pass `record: .all` to
/// force re-recording.
@MainActor
func assertRetroSnapshot<Content: View>(
    _ view: Content,
    width: CGFloat? = nil,
    height: CGFloat? = nil,
    sizeCategory: UIContentSizeCategory? = nil,
    named name: String? = nil,
    record: SnapshotTestingConfiguration.Record? = nil,
    fileID: StaticString = #fileID,
    file filePath: StaticString = #filePath,
    testName: String = #function,
    line: UInt = #line
) {
    let category = sizeCategory ?? .large
    let layout: SwiftUISnapshotLayout
    if let width, let height {
        layout = .fixed(width: width, height: height)
    } else {
        layout = .sizeThatFits
    }

    let base = view.retroTheme(.retinaClassic)
    let lightTraits = UITraitCollection(traitsFrom: [
        UITraitCollection(preferredContentSizeCategory: category),
        UITraitCollection(userInterfaceStyle: .light),
    ])
    let darkTraits = UITraitCollection(traitsFrom: [
        UITraitCollection(preferredContentSizeCategory: category),
        UITraitCollection(userInterfaceStyle: .dark),
    ])

    assertSnapshots(
        of: base,
        as: [
            "light": .image(layout: layout, traits: lightTraits),
            "dark": .image(layout: layout, traits: darkTraits),
        ],
        record: record,
        fileID: fileID,
        file: filePath,
        testName: testName,
        line: line
    )
}
