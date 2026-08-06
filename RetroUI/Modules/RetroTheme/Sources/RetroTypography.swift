import SwiftUI

/// Semantic text roles for the Retina Classic theme.
///
/// Every role maps to the system-installed `Helvetica Neue` family by name and
/// always scales relative to a platform text style, so Dynamic Type is
/// preserved. Values mirror `Tokens/retina-classic-starter-tokens.json` under
/// `typography.*`.
public enum RetroFontRole: Sendable, Hashable {
    case navigationTitle
    case rowTitle
    case rowValue
    case sectionHeader
    case buttonLabel
    case caption
}

/// Typography for the Retina Classic theme.
public struct RetroTypography: Sendable, Equatable {
    public static let retinaClassic = RetroTypography()

    public init() {}

    /// Returns the font for a semantic role, scaled relative to a text style.
    public func font(_ role: RetroFontRole, relativeTo textStyle: Font.TextStyle) -> Font {
        let spec = Self.spec(for: role)
        return Font.custom(spec.name, size: spec.size, relativeTo: textStyle)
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
        }
    }
}
