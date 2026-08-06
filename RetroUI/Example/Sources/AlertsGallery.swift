import SwiftUI
import RetroTheme
import RetroStyles
import RetroComponents

/// Alerts, action sheets, forms, and the system-style button.
struct AlertsGallery: View {
    @Environment(\.retroTheme) private var theme

    @State private var name = "Jane Appleseed"
    @State private var email = ""
    @State private var showPresentedAlert = false
    @State private var showPresentedSheet = false

    var body: some View {
        RetroPresentationHost {
            RetroScreen("Alerts & Sheets") {
                VStack(spacing: theme.metrics.spacing.groupGap) {
                    RetroGroupedSection(title: "Presented") {
                        VStack(spacing: theme.metrics.spacing.md) {
                            Button("Present Alert") {
                                showPresentedAlert = true
                            }
                            .buttonStyle(.retro)
                            .accessibilityIdentifier("retro.presentAlert")

                            Button("Present Action Sheet") {
                                showPresentedSheet = true
                            }
                            .buttonStyle(.retroRoundedRect)
                            .accessibilityIdentifier("retro.presentSheet")
                        }
                        .padding(theme.metrics.spacing.md)
                    }

                    RetroGroupedSection(title: "Forms") {
                        VStack(alignment: .leading, spacing: theme.metrics.spacing.lg) {
                            RetroTextField(text: $name, prompt: "Name")
                            RetroTextField(text: $email, prompt: "Email")
                            HStack(spacing: theme.metrics.spacing.md) {
                                Button("Button") {}
                                    .buttonStyle(.retroRoundedRect)
                                Button("Save") {}
                                    .buttonStyle(.retro)
                                Spacer(minLength: 0)
                            }
                        }
                        .padding(theme.metrics.spacing.md)
                    }
                }
            }
            .retroAlert(
                title: "Turn On Location Services",
                message: "Allow RetroUI to determine your location.",
                isPresented: $showPresentedAlert,
                buttons: [
                    .init(title: "Settings") {},
                    .init(title: "Cancel") {},
                ]
            )
            .retroActionSheet(
                isPresented: $showPresentedSheet,
                actions: [
                    .init(title: "Delete Draft", style: .destructive) {},
                    .init(title: "Save Draft", style: .normal) {},
                ],
                cancelTitle: "Cancel"
            )
        }
    }
}

#Preview {
    NavigationStack {
        AlertsGallery()
    }
    .retroTheme(.retinaClassic)
}
