import Testing
import SwiftUI
import RetroStyles

@MainActor
@Suite("Buttons")
struct ButtonSnapshots {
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
            .padding(16)
        )
    }
}
