import Testing
import SwiftUI
import RetroStyles
import RetroComponents

@MainActor
@Suite("Text & buttons")
struct TextAndButtonsSnapshots {
    @Test
    func `plain rounded rect button renders`() {
        assertRetroSnapshot(
            Button("Button") {}
                .buttonStyle(.retroRoundedRect)
                .frame(width: 200)
                .padding(16)
        )
    }

    @Test
    func `text field renders with content`() {
        assertRetroSnapshot(
            RetroTextField(text: .constant("Jane Appleseed"), prompt: "Name")
                .frame(width: 260)
                .padding(16)
        )
    }

    @Test
    func `brushed metal slider thumb renders at both sizes`() {
        assertRetroSnapshot(
            HStack(spacing: 16) {
                RetroSliderThumb(size: 28)
                RetroSliderThumb(size: 44)
            }
            .padding(16)
        )
    }

    @Test
    func `slider with brushed thumb and end icons renders`() {
        assertRetroSnapshot(
            RetroSlider(
                value: .constant(0.6),
                leadingIcon: "sun.min",
                trailingIcon: "sun.max"
            )
            .frame(width: 280)
            .padding(16)
        )
    }
}
