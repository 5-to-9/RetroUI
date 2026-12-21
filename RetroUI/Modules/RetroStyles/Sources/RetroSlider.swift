import SwiftUI
import RetroTheme
import RetroEffects

/// The Retina Classic slider: a thin recessed pill track, blue fill, optional
/// end icons, and a circular brushed-metal thumb.
///
/// SwiftUI's `SliderStyle` exposes its value as read-only, so this is a custom
/// view with a `@Binding` instead of a style — the drag gesture owns the value
/// and editing callbacks, keeping native semantics.
public struct RetroSlider: View {
    @Environment(\.retroTheme) private var theme

    @Binding private var value: Double
    private let bounds: ClosedRange<Double>
    private let onEditingChanged: (Bool) -> Void
    private let leadingIcon: String?
    private let trailingIcon: String?
    private let accessibilityLabel: String?

    @State private var isEditing = false

    public init(
        value: Binding<Double>,
        in bounds: ClosedRange<Double> = 0...1,
        onEditingChanged: @escaping (Bool) -> Void = { _ in },
        leadingIcon: String? = nil,
        trailingIcon: String? = nil,
        accessibilityLabel: String? = nil
    ) {
        _value = value
        self.bounds = bounds
        self.onEditingChanged = onEditingChanged
        self.leadingIcon = leadingIcon
        self.trailingIcon = trailingIcon
        self.accessibilityLabel = accessibilityLabel
    }

    public var body: some View {
        HStack(spacing: theme.metrics.spacing.sm) {
            if let leadingIcon {
                Image(systemName: leadingIcon)
                    .font(theme.typography.font(.glyphSmall))
                    .foregroundStyle(theme.colors.text.secondary)
                    .accessibilityHidden(true)
            }

            GeometryReader { proxy in
                let thumbSize = theme.metrics.size.sliderThumb
                let usable = max(proxy.size.width - thumbSize, 0)
                let fraction = fractionValue

                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(trackGradient)
                        .frame(height: theme.metrics.size.sliderTrackHeight)
                        .retroReflection(.brushedMetal, in: Capsule())
                        .retroInnerShadow(
                            radius: 2,
                            y: 1,
                            cornerRadius: theme.metrics.size.sliderTrackHeight / 2
                        )

                    Capsule()
                        .fill(fillGradient)
                        .frame(
                            width: max(usable * fraction + thumbSize / 2, 0),
                            height: theme.metrics.size.sliderTrackHeight
                        )

                    RetroSliderThumb(size: thumbSize)
                        .offset(x: usable * fraction)
                }
                .frame(maxHeight: .infinity)
                .contentShape(Rectangle())
                .gesture(dragGesture(usableWidth: usable))
            }
            .frame(minHeight: theme.metrics.size.sliderThumb)

            if let trailingIcon {
                Image(systemName: trailingIcon)
                    .font(theme.typography.font(.glyphSmall))
                    .foregroundStyle(theme.colors.text.secondary)
                    .accessibilityHidden(true)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityValue(Text(verbatim: String(format: "%.1f", value)))
        .accessibilityAdjustableAction { direction in
            let step = (bounds.upperBound - bounds.lowerBound) / 10
            switch direction {
            case .increment:
                value = min(value + step, bounds.upperBound)
            case .decrement:
                value = max(value - step, bounds.lowerBound)
            @unknown default:
                break
            }
        }
        .accessibilityLabelIfProvided(accessibilityLabel)
    }

    private var fractionValue: Double {
        (value - bounds.lowerBound) / max(bounds.upperBound - bounds.lowerBound, .leastNonzeroMagnitude)
    }

    private func dragGesture(usableWidth: CGFloat) -> some Gesture {
        DragGesture(minimumDistance: 0)
            .onChanged { gesture in
                if !isEditing {
                    isEditing = true
                    onEditingChanged(true)
                }
                let fraction = usableWidth > 0 ? min(max(gesture.location.x / usableWidth, 0), 1) : 0
                value = bounds.lowerBound + fraction * (bounds.upperBound - bounds.lowerBound)
            }
            .onEnded { _ in
                isEditing = false
                onEditingChanged(false)
            }
    }

    private var trackGradient: LinearGradient {
        theme.metalTrackGradient
    }

    private var fillGradient: LinearGradient {
        theme.blueButtonGradient
    }
}

private extension View {
    /// Sets an accessibility label only when one is provided, so a library
    /// default never announces untranslated text. VoiceOver users get a clear
    /// label when callers pass one.
    @ViewBuilder
    func accessibilityLabelIfProvided(_ label: String?) -> some View {
        if let label {
            accessibilityLabel(label)
        } else {
            self
        }
    }
}

#Preview {
    @Previewable @State var brightness = 0.6
    @Previewable @State var volume = 0.25

    VStack(spacing: 24) {
        RetroSlider(value: $brightness)
        RetroSlider(
            value: $volume,
            in: 0...10,
            leadingIcon: "sun.min",
            trailingIcon: "sun.max"
        )
    }
    .padding(20)
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
