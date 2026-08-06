import SwiftUI

/// Semantic text roles for the Retina Classic theme.
///
/// Body and label roles map to the system-installed `Helvetica Neue` family by
/// name and always scale relative to a platform text style, so Dynamic Type is
/// preserved. Glyph and control roles are fixed-size system fonts, because
/// icon glyphs and tiny control captions are intentionally exempt from text
/// scaling. Values mirror `Tokens/retina-classic-starter-tokens.json` under
/// `typography.*`.
public enum RetroFontRole: Sendable, Hashable {
    case navigationTitle
    case rowTitle
    case rowValue
    case sectionHeader
    case buttonLabel
    case caption

    /// Icon glyph inside a 29pt well, checkmark accessory: SF 14 semibold.
    case glyph
    /// Secondary icon, e.g. the search magnifier: SF 14 regular.
    case glyphSecondary
    /// Small end-of-control icon, e.g. slider speaker icons: SF 12 regular.
    case glyphSmall
    /// Oversized control glyph, e.g. the circular "+" add button: SF 18 semibold.
    case controlGlyph
    /// Tiny fixed label inside a control, e.g. the switch ON/OFF caption: SF 10 bold.
    case controlCaption
    /// Badge label: Helvetica Neue Bold 12.
    case badge
}

/// Typography for the Retina Classic theme.
public struct RetroTypography: Sendable, Equatable {
    public static let retinaClassic = RetroTypography()

    public init() {}

    /// Returns the font for a semantic role, scaled relative to a text style.
    ///
    /// Glyph, control, and badge roles ignore `textStyle` and return their
    /// fixed size — they are intentionally exempt from text scaling.
    public func font(_ role: RetroFontRole, relativeTo textStyle: Font.TextStyle) -> Font {
        switch role {
        case .glyph:
            return .system(size: 14, weight: .semibold)
        case .glyphSecondary:
            return .system(size: 14, weight: .regular)
        case .glyphSmall:
            return .system(size: 12, weight: .regular)
        case .controlGlyph:
            return .system(size: 18, weight: .semibold)
        case .controlCaption:
            return .system(size: 10, weight: .bold)
        case .badge:
            return .custom("HelveticaNeue-Bold", size: 12)
        case .navigationTitle, .rowTitle, .rowValue, .sectionHeader, .buttonLabel, .caption:
            let spec = Self.spec(for: role)
            return Font.custom(spec.name, size: spec.size, relativeTo: textStyle)
        }
    }

    /// Returns the font for a semantic role using the role's default text style.
    public func font(_ role: RetroFontRole) -> Font {
        font(role, relativeTo: Self.defaultTextStyle(for: role))
    }

    private struct Spec {
        let name: String
        let size: CGFloat
    }

    private static func spec(for role: RetroFontRole) -> Spec {
        switch role {
        case .navigationTitle:
            return Spec(name: "HelveticaNeue-Bold", size: 20)
        case .rowTitle:
            return Spec(name: "HelveticaNeue-Bold", size: 17)
        case .rowValue:
            return Spec(name: "HelveticaNeue", size: 16)
        case .sectionHeader:
            return Spec(name: "HelveticaNeue-Medium", size: 13)
        case .buttonLabel:
            return Spec(name: "HelveticaNeue-Medium", size: 15)
        case .caption:
            return Spec(name: "HelveticaNeue", size: 12)
        case .glyph, .glyphSecondary, .glyphSmall, .controlGlyph, .controlCaption, .badge:
            preconditionFailure("Glyph roles have no Helvetica spec")
        }
    }

    private static func defaultTextStyle(for role: RetroFontRole) -> Font.TextStyle {
        switch role {
        case .navigationTitle: return .headline
        case .rowTitle: return .body
        case .rowValue: return .body
        case .sectionHeader: return .footnote
        case .buttonLabel: return .subheadline
        case .caption: return .caption
        case .glyph, .glyphSecondary, .glyphSmall, .controlGlyph, .controlCaption, .badge:
            return .body
        }
    }
}
