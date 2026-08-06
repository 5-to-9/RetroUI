import SwiftUI
import RetroTheme
import RetroStyles
import RetroComponents
import RetroUIKit

/// Controls gallery: toggles, segmented control, sliders, search field, and the
/// UIKit wrappers.
struct ControlsGallery: View {
    @Environment(\.retroTheme) private var theme

    @State private var notifications = true
    @State private var airplaneMode = false
    @State private var brightness = 0.6
    @State private var volume = 0.3
    @State private var selected = "Day"
    @State private var mapSelection = "Map"
    @State private var query = ""
    @State private var uiVolume = 0.5

    private static let mapSegments = [
        RetroSegment(title: "Map", value: "Map"),
        RetroSegment(title: "List", value: "List"),
    ]

    var body: some View {
        RetroScreen("Controls") {
            VStack(spacing: theme.metrics.spacing.groupGap) {
                RetroGroupedSection(title: "Toggles") {
                    VStack(spacing: theme.metrics.spacing.xl) {
                        Toggle("Notifications", isOn: $notifications)
                            .toggleStyle(.retro)
                        Toggle("Airplane Mode", isOn: $airplaneMode)
                            .toggleStyle(.retro)
                    }
                    .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "Segmented") {
                    VStack(spacing: theme.metrics.spacing.md) {
                        RetroSegmentedControl(selection: $selected, options: [
                            ("Day", "Day"),
                            ("Week", "Week"),
                            ("Month", "Month"),
                        ])
                        RetroSegmentedControl(selection: $mapSelection, segments: Self.mapSegments)
                    }
                    .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "Sliders") {
                    VStack(spacing: theme.metrics.spacing.xl) {
                        RetroSlider(value: $brightness)
                            .accessibilityIdentifier("retro.brightness")
                        RetroSlider(
                            value: $volume,
                            in: 0...10,
                            leadingIcon: "sun.min",
                            trailingIcon: "sun.max"
                        )
                        .accessibilityIdentifier("retro.volume")
                    }
                    .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "Progress") {
                    VStack(spacing: theme.metrics.spacing.xl) {
                        RetroProgressView(value: 0.25)
                        RetroProgressView(value: 0.65)
                        RetroProgressView(value: 1.0)
                    }
                    .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "Search") {
                    RetroSearchField(text: $query, prompt: "Stations, routes")
                        .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "UIKit Wrappers") {
                    HStack(spacing: theme.metrics.spacing.md) {
                        Label("Native", systemImage: "apps.iphone")
                            .font(theme.typography.font(.caption))
                            .foregroundStyle(theme.colors.text.secondary)
                        Spacer(minLength: 0)
                        RetroSwitchControl(isOn: $notifications)
                        RetroSliderControl(value: $uiVolume, in: 0...1)
                            .frame(width: 140)
                    }
                    .padding(theme.metrics.spacing.md)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        ControlsGallery()
    }
    .retroTheme(.retinaClassic)
}
