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

    /// Place before clipping the surface. Does not affect layout or touch.
    func retroReflection(_ finish: RetroFinish) -> some View {
        overlay { Reflection(finish: finish).allowsHitTesting(false).accessibilityHidden(true) }
    }
}

struct RetroHighlight {
    let center: UnitPoint
    let peak: Double

    init(_ finish: RetroFinish, tilt: CGPoint) {
        func bounded(_ value: CGFloat) -> CGFloat { value.isFinite ? min(1, max(-1, value)) : 0 }
        let x = bounded(tilt.x)
        let y = bounded(tilt.y)
        center = UnitPoint(x: finish.lightOrigin.x + x * finish.travel,
                           y: finish.lightOrigin.y + y * finish.travel)
        // Schlick Fresnel with a display-space cap to protect text contrast.
        let cosine = sqrt(max(0, 1 - min(1, x*x + y*y)))
        let f0 = finish.reflectance
        let fresnel = f0 + (1 - f0) * pow(1 - cosine, 5)
        peak = finish.peakOpacity * sqrt(fresnel.squareRoot())
    }

    // Peak-normalized GGX slope profile, evaluated once rather than per pixel.
    static let gradient = Gradient(stops: (0...32).map { index in
        let t = Double(index) / 32
        let intensity = 1 / pow(1 + 16 * t * t, 2)
        return .init(color: .white.opacity(index == 32 ? 0 : intensity), location: t)
    })
}

private struct Reflection: View {
    let finish: RetroFinish
    @Environment(\.lightSource) private var source
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        if !reduceMotion, let tilt = source?.tilt {
            let highlight = RetroHighlight(finish, tilt: tilt)
            GeometryReader { proxy in
                let size = proxy.size
                EllipticalGradient(gradient: RetroHighlight.gradient, center: .center, endRadiusFraction: 0.5)
                    .frame(width: size.width * finish.roughness.width * 8,
                           height: size.height * finish.roughness.height * 8)
                    .position(x: size.width * highlight.center.x, y: size.height * highlight.center.y)
                    .opacity(highlight.peak)
            }
            .clipped()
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
