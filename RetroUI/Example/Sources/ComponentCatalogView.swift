import SwiftUI
import RetroTheme
import RetroEffects
import RetroStyles
import RetroComponents
import RetroUIKit

/// Live catalog of every Retina Classic component. This is the development and
/// testing host for the example app; each component also carries its own
/// `#Preview` in the library for the Xcode canvas.
public struct ComponentCatalogView: View {
    @Environment(\.retroTheme) private var theme

    @State private var notifications = true
    @State private var airplaneMode = false
    @State private var brightness = 0.6
    @State private var volume = 0.3
    @State private var selected = "Day"
    @State private var query = ""
    @State private var uiVolume = 0.5

    public init() {}

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: theme.metrics.spacing.groupGap) {
                    rowsSection
                    buttonsSection
                    controlsSection
                    searchSection
                }
                .padding(.horizontal, theme.metrics.spacing.screenHorizontal)
                .padding(.top, theme.metrics.spacing.sm)
                .padding(.bottom, theme.metrics.spacing.xxl)
            }
            .scrollContentBackground(.hidden)
            .retroLinenBackground()
            .retroNavigationBar("RetroUI")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Back") {}
                        .buttonStyle(.retroBack)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                    } label: {
                        Image(systemName: "plus")
                    }
                    .buttonStyle(.retroAdd)
                    .accessibilityLabel("Add")
                }
            }
        }
    }

    private var rowsSection: some View {
        RetroGroupedSection(title: "Grouped Rows") {
            RetroListRow(title: "General", systemImage: "gear", iconColor: .gray, accessory: .disclosure)
            RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
            RetroListRow(
                title: "Notifications",
                value: notifications ? "On" : "Off",
                systemImage: "bell.fill",
                iconColor: .red,
                accessory: .disclosure
            )
            RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
            RetroListRow(title: "Sound Effects", subtitle: "Polite chirps", accessory: .disclosure)
            RetroSeparator(inset: theme.metrics.spacing.rowHorizontal)
            RetroListRow(title: "Allow Cellular Data", accessory: .checkmark, isSelected: true)
        }
    }

    private var buttonsSection: some View {
        RetroGroupedSection(title: "Buttons") {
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
                }
            }
            .padding(theme.metrics.spacing.md)
        }
    }

    private var controlsSection: some View {
        RetroGroupedSection(title: "Controls") {
            VStack(spacing: theme.metrics.spacing.xl) {
                Toggle("Notifications", isOn: $notifications)
                    .toggleStyle(.retro)
                Toggle("Airplane Mode", isOn: $airplaneMode)
                    .toggleStyle(.retro)

                RetroSegmentedControl(selection: $selected, options: [
                    ("Day", "Day"),
                    ("Week", "Week"),
                    ("Month", "Month"),
                ])

                RetroSlider(value: $brightness)
                    .accessibilityIdentifier("retro.brightness")
                RetroSlider(value: $volume, in: 0...10)
                    .accessibilityIdentifier("retro.volume")

                HStack(spacing: theme.metrics.spacing.md) {
                    Label("UIKit", systemImage: "apps.iphone")
                        .font(theme.typography.font(.caption))
                        .foregroundStyle(theme.colors.text.secondary)
                    Spacer(minLength: 0)
                    RetroSwitchControl(isOn: $notifications)
                    RetroSliderControl(value: $uiVolume, in: 0...1)
                        .frame(width: 140)
                }
            }
            .padding(theme.metrics.spacing.md)
        }
    }

    private var searchSection: some View {
        RetroGroupedSection(title: "Search") {
            RetroSearchField(text: $query, prompt: "Stations, routes")
                .padding(theme.metrics.spacing.md)
        }
    }
}

#Preview {
    ComponentCatalogView()
        .retroTheme(.retinaClassic)
}
