import SwiftUI
import RetroTheme
import RetroStyles
import RetroComponents

/// Buttons gallery: glossy, bordered bar, destructive, back arrow, add, and
/// disabled variants.
struct ButtonsGallery: View {
    @Environment(\.retroTheme) private var theme

    var body: some View {
        GalleryScreen("Buttons") {
            VStack(spacing: theme.metrics.spacing.groupGap) {
                RetroGroupedSection(title: "Primary") {
                    VStack(alignment: .leading, spacing: theme.metrics.spacing.md) {
                        Button {
                        } label: {
                            Text("Save")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.retro)

                        HStack(spacing: theme.metrics.spacing.md) {
                            Button("Back") {}
                                .buttonStyle(.retroBack)
                            Button("Cancel") {}
                                .buttonStyle(.retroBar)
                            Button {
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                            .buttonStyle(.retroBarDestructive)
                            Spacer(minLength: 0)
                        }
                    }
                    .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "States") {
                    HStack(spacing: theme.metrics.spacing.md) {
                        Button("Disabled") {}
                            .buttonStyle(.retro)
                            .disabled(true)
                        Button {
                        } label: {
                            Image(systemName: "plus")
                        }
                        .buttonStyle(.retroAdd)
                        .accessibilityLabel("Add")
                        Spacer(minLength: 0)
                    }
                    .padding(theme.metrics.spacing.md)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        ButtonsGallery()
    }
    .retroTheme(.retinaClassic)
}
