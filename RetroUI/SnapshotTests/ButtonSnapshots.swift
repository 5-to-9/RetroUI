import Testing
import SwiftUI
import RetroStyles

@MainActor
@Suite("Buttons")
struct ButtonSnapshots {
    // Buttons get a fixed width: their labels use `Font.custom(_:relativeTo:)`,
    // which measures ~zero in the `sizeThatFits(in: .zero)` snapshot pass, so
    // auto sizing would collapse them to empty pills.
    @Test
    func `glossy button renders including disabled`() {
        assertRetroSnapshot(
            VStack(spacing: 12) {
                Button("Save") {}
                    .buttonStyle(.retro)
                Button("Disabled") {}
                    .buttonStyle(.retro)
                    .disabled(true)
            }
            .frame(width: 200)
            .padding(16)
        )
    }

    @Test
    func `bar back and add buttons render together`() {
        assertRetroSnapshot(
            HStack(spacing: 12) {
                Button("Back") {}
                    .buttonStyle(.retroBack)
                Button("Cancel") {}
                    .buttonStyle(.retroBar)
                Button {
                } label: {
                    Image(systemName: "plus")
                }
                .buttonStyle(.retroAdd)
                .accessibilityLabel("Add")
            }
            .frame(width: 320)
            .padding(16)
        )
    }

    @Test
    func `destructive bar button renders`() {
        assertRetroSnapshot(
            Button {
            } label: {
                Label("Delete", systemImage: "trash")
            }
            .buttonStyle(.retroBarDestructive)
            .frame(width: 180)
            .padding(16)
        )
    }
}

extension ButtonSnapshots {
    @Test
    func `back gloss stays inside the arrow`() {
        assertRetroSnapshot(
            Button("Back") {}
                .buttonStyle(.retroBack)
                .padding(12)
                .frame(width: 132)
                .background(Color(white: 0.18))
        )
    }
}
