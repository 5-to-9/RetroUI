import SwiftUI
import RetroTheme
import RetroEffects
import RetroStyles

/// The Retina Classic screen scaffold: a scrolling linen canvas under the blue
/// navigation chrome, with a titled bar and an arrow back button for pushed
/// screens. Covers the boilerplate every screen would otherwise repeat:
/// scroll container, hidden scroll background, linen canvas, chrome, title,
/// and back button.
///
/// ```swift
/// RetroScreen("Profile") {
///     RetroGroupedSection(title: "Profile") {
///         RetroRows {
///             RetroListRow(title: "Name", value: "Jane Appleseed")
///             RetroListRow(title: "Notifications", accessory: .disclosure)
///         }
///     }
/// }
/// ```
public struct RetroScreen<Content: View>: View {
    @Environment(\.retroTheme) private var theme

    @Environment(\.dismiss) private var dismiss
    private var trailing: AnyView?
    private var principal: AnyView?
    private var header: AnyView?
    public var title: String
    public var showsBackButton: Bool
    @ViewBuilder public var content: Content

    public init(
        _ title: String,
        showsBackButton: Bool = true,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.showsBackButton = showsBackButton
        self.content = content()
    }

    /// A scrolling, edge-to-edge header below the navigation bar. Only the
    /// body receives the standard screen insets. Erase just the optional
    /// header so existing RetroScreen<Content> declarations stay compatible.
    public init<Header: View>(
        _ title: String,
        showsBackButton: Bool = true,
        @ViewBuilder header: () -> Header,
        @ViewBuilder content: () -> Content
    ) {
        self.init(title, showsBackButton: showsBackButton, content: content)
        self.header = AnyView(header().frame(maxWidth: .infinity))
    }

    private var insetContent: some View {
        content
            .padding(.horizontal, theme.metrics.spacing.screenHorizontal)
            .padding(.top, theme.metrics.spacing.sm)
            .padding(.bottom, theme.metrics.spacing.xxl)
    }

    /// Custom title and trailing action; pinstripe screens draw these outside
    /// the system toolbar so newer OS releases cannot add glass surrounds.
    public func barItems<Title: View, Trailing: View>(
        @ViewBuilder title: () -> Title,
        @ViewBuilder trailing: () -> Trailing
    ) -> Self {
        var copy = self
        copy.principal = AnyView(title())
        copy.trailing = AnyView(trailing())
        return copy
    }

    public var body: some View {
        if theme.usesPinstripes {
            scrollBody
                .background {
                    theme.colors.background.canvas
                        .overlay {
                            Canvas { context, size in
                                for x in stride(from: CGFloat.zero, to: size.width, by: theme.metrics.spacing.sm) {
                                    let stripe = CGRect(x: x, y: 0, width: theme.metrics.border.emphasized, height: size.height)
                                    context.fill(Path(stripe), with: .color(theme.pinstripeInk))
                                }
                            }
                        }
                        .ignoresSafeArea()
                }
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
                .toolbar(.hidden, for: .navigationBar)
                .safeAreaInset(edge: .top, spacing: 0) { paintedBar }
                .accessibilityElement(children: .contain)
        } else {
            scrollBody
                .retroLinenBackground()
                .modifier(RetroNavigationBarModifier(title: title, showsBackButton: showsBackButton, customTitle: principal))
                .toolbar {
                    if let trailing { ToolbarItem(placement: .topBarTrailing) { trailing } }
                }
        }
    }

    private var paintedBar: some View {
        ZStack {
            Group {
                if let principal { principal }
                else { RetroNavigationTitle(title) }
            }
            .padding(.horizontal, theme.metrics.size.toggleWidth + theme.metrics.spacing.sm)
            .accessibilityAddTraits(.isHeader)
            HStack {
                if showsBackButton {
                    Button("Back") { dismiss() }
                        .buttonStyle(.retroBack)
                        .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
                }
                Spacer(minLength: 0)
                trailing
            }
            .padding(.horizontal, max(theme.metrics.spacing.sm,
                                     theme.metrics.spacing.screenHorizontal - theme.metrics.spacing.xs))
        }
        .frame(minHeight: theme.metrics.size.navigationBarVisualHeight)
        .background {
            RetroNavigationChrome()
                .overlay(alignment: .top) {
                    theme.colors.chrome.navigationInnerHighlight.frame(height: theme.metrics.border.standard)
                }
                .background(theme.statusFill.ignoresSafeArea(edges: .top))
                .ignoresSafeArea(edges: .horizontal)
        }
    }

    private var scrollBody: some View {
        ScrollView {
            if let header {
                VStack(spacing: 0) {
                    header
                    insetContent
                }
            } else {
                insetContent
            }
        }
        .scrollContentBackground(.hidden)
    }
}

#Preview {
    NavigationStack {
        RetroScreen("Profile") {
            Text("Account").frame(maxWidth: .infinity).background(.thinMaterial)
        } content: {
            RetroGroupedSection(title: "Profile") {
                RetroRows {
                    RetroListRow(title: "Name", value: "Jane Appleseed")
                    RetroListRow(title: "Email", value: "jane@example.com", accessory: .disclosure)
                    RetroListRow(title: "Notifications", systemImage: "bell.fill", iconColor: .red, accessory: .disclosure)
                }
            }
        }
    }
    .retroTheme(.pinstripeClassic)
}
