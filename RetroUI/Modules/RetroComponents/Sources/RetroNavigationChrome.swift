import SwiftUI
import RetroTheme
import RetroEffects
import RetroStyles

/// The blue-grey navigation chrome gradient, usable as a `ShapeStyle` for the
/// native toolbar background.
public struct RetroNavigationGradient: ShapeStyle {
    public init() {}

    public func resolve(in environment: EnvironmentValues) -> some ShapeStyle {
        environment.retroTheme.navigationGradient
    }
}

/// The full navigation chrome material: the four-stop gradient, a dark bottom
/// stroke, and a restrained gloss. Draw it yourself, or apply the gradient to
/// the native bar with `retroNavigationBarBackground()` so safe areas, back
/// gestures, and toolbar plumbing stay modern.
public struct RetroNavigationChrome: View {
    @Environment(\.retroTheme) private var theme

    public init() {}

    public var body: some View {
        ZStack {
            theme.navigationGradient
                .retroReflection(.gloss)
                GeometryReader { proxy in
                    Rectangle()
                        .fill(.white.opacity(0.12))
                        .frame(height: proxy.size.height * 0.18)
                }
                .allowsHitTesting(false)

            VStack {
                Spacer()
                Rectangle()
                    .fill(theme.colors.chrome.navigationStroke)
                    .frame(height: theme.metrics.border.standard)
            }
        }
    }
}

/// The navigation bar title: white semibold Helvetica Neue with a restrained
/// 1pt dark emboss shadow, per the Retina Classic spec.
public struct RetroNavigationTitle: View {
    @Environment(\.retroTheme) private var theme

    public var title: String

    public init(_ title: String) {
        self.title = title
    }

    public var body: some View {
        Text(title)
            .font(theme.typography.font(.navigationTitle))
            .foregroundStyle(theme.colors.text.inverse)
            .shadow(color: theme.colors.text.navigationShadow, radius: 0, x: 0, y: -1)
            .lineLimit(1)
            .accessibilityAddTraits(.isHeader)
    }
}

/// Installs the retro navigation chrome (inline title + back button) onto a
/// pushed screen. The arrow back button pops via `dismiss`; the system back
/// button is hidden so the classic shape is the only one shown.
public struct RetroNavigationBarModifier: ViewModifier {
    @Environment(\.dismiss) private var dismiss

    public var title: String
    public var showsBackButton: Bool

    private var customTitle: AnyView?

    init(title: String, showsBackButton: Bool, customTitle: AnyView?) {
        self.init(title: title, showsBackButton: showsBackButton)
        self.customTitle = customTitle
    }

    public init(title: String, showsBackButton: Bool) {
        self.title = title
        self.showsBackButton = showsBackButton
    }

    public func body(content: Content) -> some View {
        content
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    if let customTitle { customTitle } else { RetroNavigationTitle(title) }
                }
                if showsBackButton {
                    ToolbarItem(placement: .topBarLeading) {
                        Button("Back") {
                            dismiss()
                        }
                        .buttonStyle(.retroBack)
                    }
                }
            }
            .retroNavigationBarBackground()
            .navigationBarBackButtonHidden(showsBackButton)
    }
}

public extension View {
    /// Fills the native navigation bar with the Retina Classic blue chrome.
    /// Visibility is forced: without `.visible`, the background does not paint
    /// on iOS 26 (default `.automatic` leaves it transparent).
    func retroNavigationBarBackground() -> some View {
        toolbarBackground(RetroNavigationGradient(), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
    }

    /// Sets an inline, white, embossed navigation title over blue chrome.
    /// Pass `showsBackButton: true` on a pushed screen to add the classic
    /// arrow back button and hide the system one.
    func retroNavigationBar(_ title: String, showsBackButton: Bool = false) -> some View {
        modifier(RetroNavigationBarModifier(title: title, showsBackButton: showsBackButton))
    }
}

#Preview {
    NavigationStack {
        Text("Content")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .retroLinenBackground()
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Back") {}
                        .buttonStyle(.retroBack)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                    } label: {
                        Image(systemName: "plus")
                    }
                    .buttonStyle(.retroAdd)
                    .accessibilityLabel("Add")
                }
            }
            .retroNavigationBar("Settings")
    }
    .retroTheme(.retinaClassic)
}
