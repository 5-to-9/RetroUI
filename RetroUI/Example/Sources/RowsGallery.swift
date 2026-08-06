import SwiftUI
import RetroTheme
import RetroComponents

/// Grouped Rows gallery: cards, separators, list rows, icon wells, and
/// disclosure/checkmark accessories.
struct RowsGallery: View {
    @Environment(\.retroTheme) private var theme
    @State private var isSelected = false

    var body: some View {
        GalleryScreen("Grouped Rows") {
            VStack(spacing: theme.metrics.spacing.groupGap) {
                RetroGroupedSection(title: "Profile") {
                    RetroListRow(title: "Name", value: "Jane Appleseed")
                    RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
                    RetroListRow(title: "Email", value: "jane@example.com", accessory: .disclosure)
                    RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
                    RetroListRow(title: "Phone", value: "+1 (416) 555-0132")
                }

                RetroGroupedSection(title: "With Icon Wells") {
                    RetroListRow(title: "General", systemImage: "gear", iconColor: .gray, accessory: .disclosure)
                    RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
                    RetroListRow(
                        title: "Notifications",
                        value: "On",
                        systemImage: "bell.fill",
                        iconColor: .red,
                        accessory: .disclosure
                    )
                    RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
                    RetroListRow(title: "Music", systemImage: "music.note", iconColor: .green, accessory: .disclosure)
                }

                RetroGroupedSection(title: "Selection") {
                    RetroListRow(
                        title: "Allow Cellular Data",
                        accessory: .checkmark,
                        isSelected: isSelected
                    ) {
                        isSelected.toggle()
                    }
                    RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
                    RetroListRow(title: "Row with action", subtitle: "Tapping flips the checkmark", accessory: .disclosure) {
                        isSelected.toggle()
                    }
                }

                RetroGroupedSection(title: "Icon Wells") {
                    HStack(spacing: theme.metrics.spacing.md) {
                        RetroIconWell(color: .blue, systemImage: "phone.fill")
                        RetroIconWell(color: .green, systemImage: "music.note")
                        RetroIconWell(color: .red, systemImage: "heart.fill")
                        RetroIconWell(color: .orange, systemImage: "sun.max.fill")
                    }
                    .padding(theme.metrics.spacing.md)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        RowsGallery()
    }
    .retroTheme(.retinaClassic)
}
