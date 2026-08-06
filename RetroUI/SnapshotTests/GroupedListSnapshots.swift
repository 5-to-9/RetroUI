import Testing
import SwiftUI
import RetroEffects
import RetroComponents

@MainActor
@Suite("Grouped list")
struct GroupedListSnapshots {
    @Test
    func `grouped card with rows renders`() {
        // Cards are meant to span the content width, so snapshot at a fixed,
        // screen-like width rather than the rows' intrinsic size.
        assertRetroSnapshot(
            RetroGroupedSection(title: "Profile") {
                RetroListRow(title: "Name", value: "Jane Appleseed")
                RetroSeparator(inset: 12)
                RetroListRow(title: "Email", value: "jane@example.com", accessory: .disclosure)
                RetroSeparator(inset: 12)
                RetroListRow(title: "General", systemImage: "gear", iconColor: .gray, accessory: .disclosure)
            }
            .padding(16),
            width: 320,
            height: 230
        )
    }

    @Test
    func `selected row renders`() {
        assertRetroSnapshot(
            RetroGroupedCard {
                RetroListRow(title: "Allow Cellular Data", accessory: .checkmark, isSelected: true)
            }
            .padding(16),
            width: 320,
            height: 120
        )
    }

    @Test
    func `icon wells render`() {
        assertRetroSnapshot(
            HStack(spacing: 12) {
                RetroIconWell(color: .blue, systemImage: "phone.fill")
                RetroIconWell(color: .red, systemImage: "heart.fill")
                RetroIconWell(color: .green, systemImage: "music.note")
            }
            .padding(16)
        )
    }

    @Test
    func `linen background renders`() {
        assertRetroSnapshot(
            RetroLinenBackground()
                .frame(width: 320, height: 200),
            width: 320,
            height: 200
        )
    }
}
