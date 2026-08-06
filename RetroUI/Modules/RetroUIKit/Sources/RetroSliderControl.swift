import SwiftUI
import UIKit
import RetroTheme
import RetroEffects

/// A `UISlider` wrapped with theme tinting, for the native thumb and continuous
/// value tracking that a hand-rolled SwiftUI slider has to reinvent.
public struct RetroSliderControl: UIViewRepresentable {
    @Environment(\.retroTheme) private var theme

    @Binding public var value: Double
    public var bounds: ClosedRange<Double>
    public var onEditingChanged: (Bool) -> Void

    public init(
        value: Binding<Double>,
        in bounds: ClosedRange<Double> = 0...1,
        onEditingChanged: @escaping (Bool) -> Void = { _ in }
    ) {
        _value = value
        self.bounds = bounds
        self.onEditingChanged = onEditingChanged
    }

    public func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    public func makeUIView(context: Context) -> UISlider {
        let slider = UISlider()
        slider.accessibilityIdentifier = "retro.uiSlider"
        slider.addTarget(context.coordinator, action: #selector(Coordinator.valueChanged(_:)), for: .valueChanged)
        slider.addTarget(context.coordinator, action: #selector(Coordinator.editingStarted(_:)), for: .touchDown)
        slider.addTarget(context.coordinator, action: #selector(Coordinator.editingEnded(_:)), for: [.touchUpInside, .touchUpOutside, .touchCancel])
        return slider
    }

    public func updateUIView(_ slider: UISlider, context: Context) {
        slider.minimumValue = Float(bounds.lowerBound)
        slider.maximumValue = Float(bounds.upperBound)
        slider.value = Float(value)
        slider.minimumTrackTintColor = UIColor(theme.colors.accent.blueBottom)
        slider.maximumTrackTintColor = UIColor(theme.colors.text.tertiary)
        slider.thumbTintColor = UIColor(theme.colors.background.groupedCard)
    }

    public final class Coordinator: NSObject {
        var parent: RetroSliderControl

        init(_ parent: RetroSliderControl) {
            self.parent = parent
        }

        @objc func valueChanged(_ sender: UISlider) {
            parent.value = Double(sender.value)
        }

        @objc func editingStarted(_ sender: UISlider) {
            parent.onEditingChanged(true)
        }

        @objc func editingEnded(_ sender: UISlider) {
            parent.onEditingChanged(false)
        }
    }
}

#Preview {
    @Previewable @State var volume = 0.4

    RetroSliderControl(value: $volume, in: 0...1)
        .frame(width: 240)
        .padding()
        .retroLinenBackground()
        .retroTheme(.retinaClassic)
}
