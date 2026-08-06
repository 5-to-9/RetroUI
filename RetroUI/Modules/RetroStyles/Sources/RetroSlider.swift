import SwiftUI
import RetroTheme
import RetroEffects

/// The Retina Classic slider: a recessed track, blue fill, and a metal thumb.
///
/// SwiftUI's `SliderStyle` exposes its value as read-only, so this is a custom
/// view with a `@Binding` instead of a style — the drag gesture owns the value
/// and editing callbacks, keeping native semantics.
public struct RetroSlider: View {
    @Environment(\.retroTheme) private var theme

    @Binding private var value: Double
    private let bounds: ClosedRange<Double>
    private let onEditingChanged: (Bool) -> Void

    @State private var isEditing = false

    public init(
        value: Binding<Double>,
        in bounds: ClosedRange<Double> = 0...1,
        onEditingChanged: @escaping (Bool) -> Void = { _ in }
    ) {
        _value = value
        self.bounds = bounds
        self.onEditingChanged = onEditingChanged
    }

    public var body: some View {
        GeometryReader { proxy in
            let thumbSize = theme.metrics.size.sliderThumb
            let usable = max(proxy.size.width - thumbSize, 0)
            let fraction = fractionValue

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(trackGradient)
                    .frame(height: theme.metrics.size.sliderTrackHeight)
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

                Circle()
                    .fill(thumbGradient)
                    .frame(width: thumbSize, height: thumbSize)
                    .overlay {
                        Circle()
                            .strokeBorder(theme.colors.border.controlDark.opacity(0.6), lineWidth: theme.metrics.border.hairline)
                    }
                    .shadow(color: .black.opacity(0.3), radius: 1.5, y: 1)
                    .offset(x: usable * fraction)
            }
            .frame(maxHeight: .infinity)
            .contentShape(Rectangle())
            .gesture(dragGesture(usableWidth: usable))
        }
        .frame(minHeight: theme.metrics.size.sliderThumb)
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

    private var thumbGradient: LinearGradient {
        theme.metalThumbGradient
    }
}

#Preview {
    @Previewable @State var brightness = 0.6
    @Previewable @State var volume = 0.25

    VStack(spacing: 24) {
        RetroSlider(value: $brightness)
        RetroSlider(value: $volume, in: 0...10)
    }
    .padding(20)
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
