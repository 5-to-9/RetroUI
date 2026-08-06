import SwiftUI
import UIKit
import RetroTheme
import RetroEffects

/// A `UISwitch` wrapped for precise native switch behavior, tinted from the
/// theme. Useful where the classic gloss and touch tracking of the real switch
/// matter more than a SwiftUI re-draw.
public struct RetroSwitchControl: UIViewRepresentable {
    @Environment(\.retroTheme) private var theme

    @Binding public var isOn: Bool
    public var onTintColor: Color?
    public var tintColor: Color?

    public init(isOn: Binding<Bool>, onTintColor: Color? = nil, tintColor: Color? = nil) {
        _isOn = isOn
        self.onTintColor = onTintColor
        self.tintColor = tintColor
    }

    public func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    public func makeUIView(context: Context) -> UISwitch {
        let uiSwitch = UISwitch()
        uiSwitch.accessibilityIdentifier = "retro.uiSwitch"
        uiSwitch.addTarget(context.coordinator, action: #selector(Coordinator.valueChanged(_:)), for: .valueChanged)
        return uiSwitch
    }

    public func updateUIView(_ uiSwitch: UISwitch, context: Context) {
        uiSwitch.isOn = isOn
        uiSwitch.onTintColor = UIColor(onTintColor ?? theme.colors.toggle.onStopTop)
        uiSwitch.tintColor = UIColor(tintColor ?? theme.colors.background.canvas)
    }

    public final class Coordinator: NSObject {
        var parent: RetroSwitchControl

        init(_ parent: RetroSwitchControl) {
            self.parent = parent
        }

        @objc func valueChanged(_ sender: UISwitch) {
            parent.isOn = sender.isOn
        }
    }
}

#Preview {
    @Previewable @State var isOn = true

    RetroSwitchControl(isOn: $isOn)
        .padding()
        .retroLinenBackground()
        .retroTheme(.retinaClassic)
}
