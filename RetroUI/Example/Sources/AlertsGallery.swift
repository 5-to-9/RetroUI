import SwiftUI
import RetroTheme
import RetroStyles
import RetroComponents

/// Alerts, action sheets, forms, and the system-style button.
struct AlertsGallery: View {
    @Environment(\.retroTheme) private var theme

    @State private var name = "Jane Appleseed"
    @State private var email = ""

    var body: some View {
        GalleryScreen("Alerts & Sheets") {
            VStack(spacing: theme.metrics.spacing.groupGap) {
                RetroGroupedSection(title: "Forms") {
                    VStack(alignment: .leading, spacing: theme.metrics.spacing.lg) {
                        RetroTextField(text: $name, prompt: "Name")
                        RetroTextField(text: $email, prompt: "Email")
                        HStack(spacing: theme.metrics.spacing.md) {
                            Button("Button") {}
                                .buttonStyle(.retroPlain)
                            Button("Save") {}
                                .buttonStyle(.retro)
                            Spacer(minLength: 0)
                        }
                    }
                    .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "Alert") {
                    RetroAlertPanel(
                        title: "Turn On Location Services",
                        message: "Allow RetroUI to determine your location.",
                        buttons: [
                            .init(title: "Settings") {},
                            .init(title: "Cancel") {},
                        ]
                    )
                    .frame(maxWidth: .infinity)
                    .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "Action Sheet") {
                    RetroActionSheetPanel(
                        actions: [
                            .init(title: "Delete Draft", style: .destructive) {},
                            .init(title: "Save Draft", style: .normal) {},
                        ],
                        cancelTitle: "Cancel"
                    )
                    .frame(maxWidth: .infinity)
                    .padding(theme.metrics.spacing.md)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        AlertsGallery()
    }
    .retroTheme(.retinaClassic)
}
