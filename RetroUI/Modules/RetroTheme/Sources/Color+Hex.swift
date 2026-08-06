import SwiftUI
import UIKit

/// `sRGB` hex helper used to load starter calibration colors from
/// `Tokens/retina-classic-starter-tokens.json`.
public extension Color {
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var value: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&value)

        let r, g, b, a: UInt64
        switch cleaned.count {
        case 8:
            // Tokens use RRGGBBAA (e.g. "#FFFFFFCC" = white at 80%).
            (r, g, b, a) = (value >> 24, value >> 16 & 0xFF, value >> 8 & 0xFF, value & 0xFF)
        default:
            (a, r, g, b) = (0xFF, value >> 16, value >> 8 & 0xFF, value & 0xFF)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }

    /// A color that resolves to a light or dark `sRGB` hex value depending on
    /// the current trait collection, so one theme adapts to the appearance
    /// automatically (SwiftUI previews, system dark mode, etc.).
    static func adaptive(light: String, dark: String) -> Color {
        Color(uiColor: UIColor { traits in
            let hex = traits.userInterfaceStyle == .dark ? dark : light
            return UIColor(Color(hex: hex))
        })
    }
}
