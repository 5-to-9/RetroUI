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
    func retroTabBarBackground() -> some View {
        toolbarBackground(RetroTabBarGradient(), for: .tabBar)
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
