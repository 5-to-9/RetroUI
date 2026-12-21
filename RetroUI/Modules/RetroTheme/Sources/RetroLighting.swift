import SwiftUI

/// Approximation of a softbox reflected by different surface finishes.
/// Roughness is specified separately along and across the machining grain.
public enum RetroFinish: Sendable, CaseIterable {
    case brushedMetal, turnedMetal, gloss, glass

    public var roughness: CGSize {
        switch self {
        case .brushedMetal: CGSize(width: 0.45, height: 0.18)
        case .turnedMetal: CGSize(width: 0.3, height: 0.3)
        case .gloss: CGSize(width: 0.27, height: 0.16)
        case .glass: CGSize(width: 0.46, height: 0.10)
        }
    }

    public var reflectance: Double {
        switch self {
        case .brushedMetal, .turnedMetal: 0.88
        case .gloss, .glass: 0.04
        }
    }

    public var peakOpacity: Double {
        switch self {
        case .brushedMetal: 0.34
        case .turnedMetal: 0.48
        case .gloss: 0.22
        case .glass: 0.10
        }
    }

    public var lightOrigin: CGPoint {
        switch self {
        case .brushedMetal: CGPoint(x: 0.37, y: 0.32)
        case .turnedMetal: CGPoint(x: 0.36, y: 0.32)
        case .gloss: CGPoint(x: 0.42, y: 0.24)
        case .glass: CGPoint(x: 0.40, y: 0.21)
        }
    }

    public var travel: CGFloat { self == .turnedMetal ? 0.28 : 0.55 }
}
