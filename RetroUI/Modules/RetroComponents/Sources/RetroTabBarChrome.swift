import SwiftUI
import RetroTheme
import RetroEffects

/// The dark glossy tab-bar chrome gradient, usable as a `ShapeStyle` for the
/// native toolbar background.
public struct RetroTabBarGradient: ShapeStyle {
    public init() {}

    public func resolve(in environment: EnvironmentValues) -> some ShapeStyle {
        environment.retroTheme.tabBarGradient
    }
}

/// The full dark glossy tab-bar material with a top highlight.
///
/// Apply it with `retroTabBarBackground()`; the native `TabView` keeps modern
/// selection plumbing while wearing the classic material.
public struct RetroTabBarChrome: View {
    @Environment(\.retroTheme) private var theme

    public init() {}

    public var body: some View {
        ZStack {
            theme.tabBarGradient

            VStack {
                Rectangle()
                    .fill(theme.colors.tabBar.top.opacity(0.5))
                    .frame(height: theme.metrics.border.hairline)
                Spacer()
            }
        }
        .retroNoise(opacity: 0.04)
    }
}

public extension View {
    /// Fills the native tab bar with the Retina Classic dark chrome.
    ///
    /// Uses `UITabBarAppearance` because `toolbarBackground(_:for: .tabBar)`
    /// does not paint on iOS 26 when the Liquid Glass opt-out is active.
    func retroTabBarBackground() -> some View {
        background(RetroTabBarAppearanceConfigurator())
    }
}

/// Applies the Retina Classic dark chrome to a SwiftUI `TabView`'s tab bar via
/// `UITabBarAppearance`.
public struct RetroTabBarAppearanceConfigurator: UIViewControllerRepresentable {
    @Environment(\.retroTheme) private var theme

    public init() {}

    public func makeUIViewController(context: Context) -> UIViewController {
        let controller = UIViewController()
        controller.view.backgroundColor = .clear
        controller.view.isUserInteractionEnabled = false
        return controller
    }

    public func updateUIViewController(_ controller: UIViewController, context: Context) {
        guard let tabBar = controller.tabBarController?.tabBar else { return }
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundEffect = nil
        appearance.backgroundImage = Self.gradientImage(theme: theme)
        appearance.shadowImage = nil
        appearance.shadowColor = UIColor(theme.colors.tabBar.top)
        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
    }

    private static func gradientImage(theme: RetroTheme) -> UIImage {
        let height = theme.metrics.size.tabBarVisualHeight
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 1, height: height))
        return renderer.image { rendererContext in
            let colors = [
                theme.colors.tabBar.top,
                theme.colors.tabBar.mid,
                theme.colors.tabBar.bottom,
            ].map { UIColor($0).cgColor } as CFArray
            let gradient = CGGradient(
                colorsSpace: CGColorSpaceCreateDeviceRGB(),
                colors: colors,
                locations: [0, 0.18, 1]
            )!
            rendererContext.cgContext.drawLinearGradient(
                gradient,
                start: CGPoint(x: 0, y: 0),
                end: CGPoint(x: 0, y: height),
                options: []
            )
        }
    }
}

#Preview {
    TabView {
        Text("First")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .retroLinenBackground()
            .tabItem { Label("First", systemImage: "star") }
        Text("Second")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .retroLinenBackground()
            .tabItem { Label("Second", systemImage: "gear") }
    }
    .retroTabBarBackground()
    .retroTheme(.retinaClassic)
}
