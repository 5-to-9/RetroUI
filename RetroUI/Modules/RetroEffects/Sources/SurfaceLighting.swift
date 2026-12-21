import SwiftUI
import RetroTheme

/// The host owns motion sampling. A nil source or nil tilt leaves all material
/// rendering unchanged. Only the reflection overlay observes frame updates.
@Observable
@MainActor
public final class RetroLightSource {
    public var tilt: CGPoint?

    public init(tilt: CGPoint? = nil) {
        self.tilt = tilt
    }
}

private struct LightKey: EnvironmentKey {
    static let defaultValue: RetroLightSource? = nil
}

private extension EnvironmentValues {
    var lightSource: RetroLightSource? {
        get { self[LightKey.self] }
        set { self[LightKey.self] = newValue }
    }
}

public extension View {
    /// Supply screen-space deflection in -1...1, positive right and down.
    func retroLightSource(_ source: RetroLightSource?) -> some View {
        environment(\.lightSource, source)
    }

    /// Clip only the reflection, preserving existing edges and shadows.
    func retroReflection<S: Shape>(_ finish: RetroFinish, in shape: S) -> some View {
        overlay {
            Reflection(finish: finish)
                .clipShape(shape)
                .allowsHitTesting(false)
                .accessibilityHidden(true)
        }
    }

    /// Place before clipping the surface. Does not affect layout or touch.
    func retroReflection(_ finish: RetroFinish) -> some View {
        overlay { Reflection(finish: finish).allowsHitTesting(false).accessibilityHidden(true) }
    }
}

struct RetroHighlight {
    let center: UnitPoint
    let peak: Double
    let rotation: Angle
    let slope: CGFloat

    init(_ finish: RetroFinish, tilt: CGPoint) {
        func bounded(_ value: CGFloat) -> CGFloat { value.isFinite ? min(1, max(-1, value)) : 0 }
        let x = bounded(tilt.x)
        let y = bounded(tilt.y)
        // Opposed light and dark sectors follow the azimuth of the softbox
        // on a radial brush. Bound the angle to avoid flips near normal incidence.
        rotation = .degrees(-38 + 72 * x - 48 * y)
        slope = 0.14 + 0.18 * y
        center = UnitPoint(x: finish.lightOrigin.x + x * finish.travel,
                           y: finish.lightOrigin.y + y * (finish == .gloss ? 0.15 : finish.travel))
        // Schlick Fresnel with a display-space cap to protect text contrast.
        let cosine = sqrt(max(0, 1 - min(1, x*x + y*y)))
        let f0 = finish.reflectance
        let fresnel = f0 + (1 - f0) * pow(1 - cosine, 5)
        let cap: Double = switch finish {
        case .glass: 0.18
        case .gloss: 0.43
        default: 1
        }
        peak = min(cap, finish.peakOpacity * sqrt(fresnel.squareRoot()))
    }

    // A reflected window has bright edges AND a shaded side. A single
    // additive highlight disappears against light silver and flat white.
    static let metal = Gradient(stops: [
        .init(color: .clear, location: 0),
        .init(color: .black.opacity(0.39), location: 0.24),
        .init(color: .clear, location: 0.41),
        .init(color: .white.opacity(0.85), location: 0.49),
        .init(color: .white, location: 0.53),
        .init(color: .clear, location: 0.66),
        .init(color: .black.opacity(0.28), location: 0.78),
        .init(color: .clear, location: 1)
    ])
    static let window = Gradient(stops: [
        .init(color: .clear, location: 0),
        .init(color: .white.opacity(0.12), location: 0.36),
        .init(color: .white.opacity(0.58), location: 0.38),
        .init(color: .white.opacity(0.28), location: 0.54),
        .init(color: .clear, location: 0.55),
        .init(color: .clear, location: 0.57),
        .init(color: .white, location: 0.58),
        .init(color: .clear, location: 0.60),
        .init(color: .clear, location: 1)
    ])
    static let lathe = Gradient(colors: [
        .white, .white.opacity(0.75), .gray, .black.opacity(0.51), .gray, .white.opacity(0.7),
        .white, .white.opacity(0.75), .gray, .black.opacity(0.51), .gray, .white.opacity(0.7), .white
    ])
    static let glint = Gradient(stops: [
        .init(color: .clear, location: 0),
        .init(color: .white.opacity(0.48), location: 0.32),
        .init(color: .white, location: 0.47),
        .init(color: .white.opacity(0.94), location: 0.54),
        .init(color: .black.opacity(0.42), location: 0.58),
        .init(color: .clear, location: 1)
    ])
}

private struct Reflection: View {
    let finish: RetroFinish
    @Environment(\.colorScheme) private var scheme
    @Environment(\.lightSource) private var source
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        if !reduceMotion, let tilt = source?.tilt {
            let light = RetroHighlight(finish, tilt: tilt)
            surface(light)
                // Dark metal carries white legends; preserve their contrast.
                .opacity(light.peak * (scheme == .dark && finish == .brushedMetal ? 0.36 : 1))
                .clipped()
        }
    }

    @ViewBuilder
    private func surface(_ light: RetroHighlight) -> some View {
        let x = light.center.x
        let y = light.center.y
        switch finish {
        case .turnedMetal:
            AngularGradient(gradient: RetroHighlight.lathe, center: .center, angle: light.rotation)
                .overlay {
                    RadialGradient(gradient: Gradient(colors: [.white, .clear]), center: light.center,
                                   startRadius: 0, endRadius: 12)
                }
        case .brushedMetal, .glass:
            // Work in points so the streak doesn't flatten on wide plates.
            GeometryReader { proxy in
                let size = proxy.size
                let skew = finish == .glass ? light.slope + 0.24 : light.slope
                let span = finish.roughness.width
                let shift = skew * span * size.width / max(size.height, 1)
                let origin = x + (y - 0.4) * 0.27
                LinearGradient(gradient: finish == .glass ? RetroHighlight.window : RetroHighlight.metal,
                               startPoint: UnitPoint(x: origin - span, y: 0.5 - shift),
                               endPoint: UnitPoint(x: origin + span, y: 0.5 + shift))
            }
        case .gloss:
            // Confine the hard specular edge to the curved top of the key.
            LinearGradient(gradient: RetroHighlight.glint,
                           startPoint: UnitPoint(x: 0.5, y: y - finish.roughness.height),
                           endPoint: UnitPoint(x: 0.5, y: y + finish.roughness.height))
                .mask {
                    LinearGradient(colors: [.clear, .white, .white, .clear],
                                   startPoint: UnitPoint(x: x - 0.48, y: 0.5),
                                   endPoint: UnitPoint(x: x + 0.48, y: 0.5))
                }
        }
    }
}

#Preview {
    VStack {
        ForEach(RetroFinish.allCases, id: \.self) { finish in
            Color.gray.retroReflection(finish)
        }
    }
    .retroLightSource(RetroLightSource(tilt: .zero))
}
