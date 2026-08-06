import Testing
import SwiftUI
import RetroStyles
import RetroComponents

@MainActor
@Suite("Controls")
struct ControlSnapshots {
    @Test
    func `toggle renders in its on state`() {
        assertRetroSnapshot(
            Toggle("Airplane Mode", isOn: .constant(true))
                .toggleStyle(.retro)
                .padding(16)
        )
    }

    @Test
    func `toggle renders in its off state`() {
        assertRetroSnapshot(
            Toggle("Airplane Mode", isOn: .constant(false))
                .toggleStyle(.retro)
                .padding(16)
        )
    }

    @Test
    func `slider renders at a mid value`() {
        assertRetroSnapshot(
            RetroSlider(value: .constant(0.6))
                .frame(width: 280)
                .padding(16)
        )
    }

    @Test
    func `segmented control renders with a selection`() {
        // Segments expand to fill, so give the control a realistic fixed width
        // rather than its collapsed intrinsic size.
        assertRetroSnapshot(
            RetroSegmentedControl(selection: .constant("Week"), options: [
                ("Day", "Day"),
                ("Week", "Week"),
                ("Month", "Month"),
            ])
            .frame(width: 280)
            .padding(16)
        )
    }

    @Test
    func `search field renders`() {
        assertRetroSnapshot(
            RetroSearchField(text: .constant("Union Station"), prompt: "Stations, routes")
                .frame(width: 280)
                .padding(16)
        )
    }

    @Test
    func `progress view renders at a partial fill`() {
        assertRetroSnapshot(
            RetroProgressView(value: 0.6)
                .frame(width: 260)
                .padding(16)
        )
    }

    @Test
    func `progress view renders empty and full`() {
        assertRetroSnapshot(
            VStack(spacing: 16) {
                RetroProgressView(value: 0.0)
                RetroProgressView(value: 1.0)
            }
            .frame(width: 260)
            .padding(16)
        )
    }

    @Test
    func `controls scale to accessibility text sizes`() {
        // Labels grow at accessibility sizes, so the container needs a fixed,
        // generous width rather than the standard-size intrinsic width.
        assertRetroSnapshot(
            VStack(spacing: 12) {
                Toggle("Notifications", isOn: .constant(true)).toggleStyle(.retro)
                Toggle("Airplane Mode", isOn: .constant(false)).toggleStyle(.retro)
            }
            .padding(16),
            width: 400,
            height: 320,
            sizeCategory: .accessibilityExtraExtraExtraLarge
        )
    }
}
