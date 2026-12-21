import SwiftUI
import RetroTheme
import RetroComponents

/// Scaffolds & layout gallery: `RetroScreen` chrome, auto-separated rows,
/// overridden separator insets, and the data-driven lazy variant.
struct ScaffoldsGallery: View {
    @State private var selection = 0
    @Environment(\.retroTheme) private var theme

    var body: some View {
        RetroScreen("Scaffolds") {
            Text("Full-width scrolling header")
                .padding(theme.metrics.spacing.md)
                .frame(maxWidth: .infinity)
                .background(.thinMaterial)
        } content: {
            VStack(spacing: theme.metrics.spacing.groupGap) {
                RetroSegmentedControl(selection: $selection, options: [("All", 0), ("Favorites", 1)])
                RetroGroupedSection(title: "Auto Separators") {
                    RetroRows {
                        RetroListRow(title: "No icon", value: "inset 0")
                        RetroListRow(title: "With icon", systemImage: "gear", iconColor: .gray, accessory: .disclosure)
                        RetroListRow(title: "Another icon row", systemImage: "bell.fill", iconColor: .red, accessory: .disclosure)
                    }
                }

                RetroGroupedSection(title: "Overridden Inset") {
                    RetroRows(separatorInset: theme.metrics.spacing.lg + 8) {
                        RetroListRow(title: "Inset 24", systemImage: "music.note", iconColor: .green, accessory: .disclosure)
                        RetroListRow(title: "Inset 24 too", systemImage: "heart.fill", iconColor: .red)
                    }
                }

                RetroGroupedSection(title: "Data-driven (lazy)") {
                    RetroRows(0..<20, lazy: true, id: \.self) { index in
                        RetroListRow(
                            title: "Row \(index)",
                            value: index.isMultiple(of: 2) ? "even" : "odd",
                            accessory: .disclosure
                        )
                    }
                }
            }
        }
        .retroTheme(.pinstripeClassic)
    }
}

#Preview {
    NavigationStack {
        ScaffoldsGallery()
    }
    .retroTheme(.retinaClassic)
}
