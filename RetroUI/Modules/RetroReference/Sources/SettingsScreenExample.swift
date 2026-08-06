import SwiftUI
import RetroTheme
import RetroEffects
import RetroStyles
import RetroComponents

/// A full-screen reproduction of the iOS 6 Settings reference
/// (`References/MartinNobel/ios6-settings.png`): grouped cards of rows with
/// glossy icon wells, values, and a working Airplane Mode switch.
public struct SettingsScreenExample: View {
    @Environment(\.retroTheme) private var theme
    @Environment(\.dismiss) private var dismiss

    @State private var airplaneMode = false

    public init() {}

    public var body: some View {
        ScrollView {
            VStack(spacing: theme.metrics.spacing.groupGap) {
                airplaneSection
                notificationsSection
                generalSection
                iCloudSection
            }
            .padding(.horizontal, theme.metrics.spacing.screenHorizontal)
            .padding(.vertical, theme.metrics.spacing.md)
        }
        .scrollContentBackground(.hidden)
        .retroLinenBackground()
        .retroNavigationBar("Settings")
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Back") {
                    dismiss()
                }
                .buttonStyle(.retroBack)
            }
        }
    }

    private var airplaneSection: some View {
        RetroGroupedSection {
            HStack(spacing: theme.metrics.spacing.iconToLabel) {
                RetroIconWell(color: .init(hex: "#3A3A3A"), systemImage: "airplane", glyphColor: .orange)
                Text("Airplane Mode")
                    .font(theme.typography.font(.rowTitle))
                    .foregroundStyle(theme.colors.text.primary)
                Spacer(minLength: 0)
                Toggle("", isOn: $airplaneMode)
                    .toggleStyle(.retro)
                    .labelsHidden()
                    .accessibilityIdentifier("reference.airplaneToggle")
            }
            .padding(.horizontal, theme.metrics.spacing.rowHorizontal)
            .frame(minHeight: theme.metrics.size.groupedRowMinimumHeight)

            RetroSeparator(inset: 0)
            RetroListRow(title: "Wi-Fi", value: "Nobel WiFi", systemImage: "wifi", iconColor: .init(hex: "#7B828C"), accessory: .disclosure)
            RetroSeparator(inset: 0)
            RetroListRow(title: "Bluetooth", value: "On", systemImage: "bluetooth", iconColor: .init(hex: "#7B828C"), accessory: .disclosure)
        }
    }

    private var notificationsSection: some View {
        RetroGroupedSection {
            RetroListRow(title: "Do Not Disturb", systemImage: "moon.fill", iconColor: .init(hex: "#3E3E9C"), accessory: .disclosure)
            RetroSeparator(inset: 0)
            RetroListRow(title: "Notifications", systemImage: "bell.fill", iconColor: .init(hex: "#2A2A2A"), glyphColor: .red, accessory: .disclosure)
        }
    }

    private var generalSection: some View {
        RetroGroupedSection {
            RetroListRow(title: "General", badge: "1", systemImage: "gear", iconColor: .init(hex: "#8A8F98"), accessory: .disclosure)
            RetroSeparator(inset: 0)
            RetroListRow(title: "Sounds", systemImage: "speaker.wave.2.fill", iconColor: .init(hex: "#31518C"), accessory: .disclosure)
            RetroSeparator(inset: 0)
            RetroListRow(title: "Brightness & Wallpaper", systemImage: "photo.fill", iconColor: .init(hex: "#C97A4A"), accessory: .disclosure)
            RetroSeparator(inset: 0)
            RetroListRow(title: "Privacy", systemImage: "hand.raised.fill", iconColor: .init(hex: "#1E1E1E"), accessory: .disclosure)
        }
    }

    private var iCloudSection: some View {
        RetroGroupedSection {
            RetroListRow(title: "iCloud", value: "Not signed in", systemImage: "cloud.fill", iconColor: .init(hex: "#5B8DD6"), accessory: .disclosure)
        }
    }
}

#Preview {
    SettingsScreenExample()
        .retroTheme(.retinaClassic)
}
