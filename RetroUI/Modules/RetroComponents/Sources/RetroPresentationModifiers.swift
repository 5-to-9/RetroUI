import SwiftUI
import RetroTheme
import RetroEffects

/// The retro panel surface presented by a ``RetroPresentationCoordinator``.
enum RetroPresentedPanel: Hashable {
    case alert
    case actionSheet
}

/// Coordinates retro panel presentations within one view hierarchy.
///
/// The outermost retro presentation modifier creates a coordinator and
/// propagates it to inner modifiers through the environment, so each screen
/// owns independent presentation state. Presenting any panel dismisses the
/// panel already up in the same hierarchy (matching system-modal behavior),
/// including a second panel of the same kind.
@MainActor
final class RetroPresentationCoordinator: ObservableObject {
    struct Presentation: Equatable {
        let panel: RetroPresentedPanel
        let token: UUID
    }

    @Published private(set) var active: Presentation?

    init() {}

    func present(_ panel: RetroPresentedPanel, token: UUID) {
        active = Presentation(panel: panel, token: token)
    }

    func dismiss(token: UUID) {
        if active?.token == token {
            active = nil
        }
    }
}

extension EnvironmentValues {
    @Entry var retroPresentationCoordinator: RetroPresentationCoordinator?
}

/// A host that gives every retro panel inside it a shared presentation
/// coordinator, so ``retroAlert(isPresented:buttons:)`` and
/// ``retroActionSheet(isPresented:actions:cancelTitle:onCancel:)`` attached to
/// siblings — not just a modifier chain — still show at most one panel.
///
/// ```swift
/// RetroPresentationHost {
///     myScreen
///         .retroAlert(isPresented: $showAlert, buttons: [...])
///         .retroActionSheet(isPresented: $showSheet, actions: [...])
/// }
/// ```
///
/// Modifiers attached to a common ancestor (for example the screen root)
/// already share a coordinator without a host; the host makes that contract
/// explicit and is required when panels live on separate branches.
public struct RetroPresentationHost<Content: View>: View {
    @State private var coordinator = RetroPresentationCoordinator()
    @ViewBuilder public var content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        content.environment(\.retroPresentationCoordinator, coordinator)
    }
}

/// Presents a ``RetroAlertPanel`` over a dimmed backdrop.
///
/// ```swift
/// Text("Body")
///     .retroAlert(
///         title: "Turn On Location Services",
///         message: "Allow RetroUI to determine your location.",
///         isPresented: $showAlert,
///         buttons: [
///             .init(title: "Settings") {},
///             .init(title: "Cancel") {},
///         ]
///     )
/// ```
public struct RetroAlertModifier: ViewModifier {
    @Environment(\.retroTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.retroPresentationCoordinator) private var inheritedCoordinator

    @State private var token = UUID()
    @State private var ownedCoordinator = RetroPresentationCoordinator()
    @State private var activeSnapshot: RetroPresentationCoordinator.Presentation?

    public var title: String?
    public var message: String?
    @Binding public var isPresented: Bool
    public var buttons: [RetroAlertPanel.Button]

    public init(
        title: String? = nil,
        message: String? = nil,
        isPresented: Binding<Bool>,
        buttons: [RetroAlertPanel.Button] = []
    ) {
        self.title = title
        self.message = message
        self._isPresented = isPresented
        self.buttons = buttons
    }

    public func body(content: Content) -> some View {
        let coordinator = inheritedCoordinator ?? ownedCoordinator
        return content
            .environment(\.retroPresentationCoordinator, coordinator)
            .onAppear {
                activeSnapshot = coordinator.active
                if isPresented {
                    coordinator.present(.alert, token: token)
                }
            }
            .overlay {
                if isPresented && (activeSnapshot?.token == token || activeSnapshot == nil) {
                    presentation
                        .transition(.opacity.combined(with: .scale(scale: 0.94)))
                        .zIndex(1)
                }
            }
            .onChange(of: isPresented) { _, newValue in
                if newValue {
                    coordinator.present(.alert, token: token)
                } else {
                    coordinator.dismiss(token: token)
                }
            }
            .onReceive(coordinator.$active) { newActive in
                activeSnapshot = newActive
                if isPresented, let newActive, newActive.token != token {
                    isPresented = false
                }
            }
            .animation(
                .retro(.easeOut(duration: theme.motion.standardDuration), reduceMotion: reduceMotion),
                value: isPresented
            )
    }

    private var presentation: some View {
        ZStack {
            Color.clear
                .background(theme.colors.background.overlay)
                .ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture { isPresented = false }

            RetroAlertPanel(
                title: title,
                message: message,
                buttons: wrappedButtons
            )
            .padding(.horizontal, theme.metrics.spacing.screenHorizontal)
        }
        .accessibilityAddTraits(.isModal)
    }

    private var wrappedButtons: [RetroAlertPanel.Button] {
        buttons.map { button in
            RetroAlertPanel.Button(id: button.id, title: button.title, style: button.style) {
                button.action()
                isPresented = false
            }
        }
    }
}

/// Presents a ``RetroActionSheetPanel`` at the bottom over a dimmed backdrop.
///
/// ```swift
/// Text("Body")
///     .retroActionSheet(
///         isPresented: $showSheet,
///         actions: [
///             .init(title: "Delete Draft", style: .destructive) {},
///             .init(title: "Save Draft", style: .normal) {},
///         ]
///     )
/// ```
public struct RetroActionSheetModifier: ViewModifier {
    @Environment(\.retroTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.retroPresentationCoordinator) private var inheritedCoordinator

    @State private var token = UUID()
    @State private var ownedCoordinator = RetroPresentationCoordinator()
    @State private var activeSnapshot: RetroPresentationCoordinator.Presentation?

    @Binding public var isPresented: Bool
    public var actions: [RetroActionSheetPanel.Action]
    public var cancelTitle: String
    public var onCancel: (() -> Void)?

    public init(
        isPresented: Binding<Bool>,
        actions: [RetroActionSheetPanel.Action],
        cancelTitle: String = "Cancel",
        onCancel: (() -> Void)? = nil
    ) {
        self._isPresented = isPresented
        self.actions = actions
        self.cancelTitle = cancelTitle
        self.onCancel = onCancel
    }

    public func body(content: Content) -> some View {
        let coordinator = inheritedCoordinator ?? ownedCoordinator
        return content
            .environment(\.retroPresentationCoordinator, coordinator)
            .onAppear {
                activeSnapshot = coordinator.active
                if isPresented {
                    coordinator.present(.actionSheet, token: token)
                }
            }
            .overlay {
                if isPresented && (activeSnapshot?.token == token || activeSnapshot == nil) {
                    presentation
                        .transition(.opacity)
                        .zIndex(1)
                }
            }
            .onChange(of: isPresented) { _, newValue in
                if newValue {
                    coordinator.present(.actionSheet, token: token)
                } else {
                    coordinator.dismiss(token: token)
                }
            }
            .onReceive(coordinator.$active) { newActive in
                activeSnapshot = newActive
                if isPresented, let newActive, newActive.token != token {
                    isPresented = false
                }
            }
            .animation(
                .retro(.easeOut(duration: theme.motion.standardDuration), reduceMotion: reduceMotion),
                value: isPresented
            )
    }

    private var presentation: some View {
        ZStack {
            Color.clear
                .background(theme.colors.background.overlay)
                .ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture { isPresented = false }

            VStack {
                Spacer()
                RetroActionSheetPanel(
                    actions: wrappedActions,
                    cancelTitle: cancelTitle,
                    cancelAction: {
                        onCancel?()
                        isPresented = false
                    }
                )
                .transition(.move(edge: .bottom))
                .padding(.horizontal, theme.metrics.spacing.screenHorizontal)
                .padding(.bottom, theme.metrics.spacing.sm)
            }
        }
        .accessibilityAddTraits(.isModal)
    }

    private var wrappedActions: [RetroActionSheetPanel.Action] {
        actions.map { action in
            RetroActionSheetPanel.Action(id: action.id, title: action.title, style: action.style) {
                action.action()
                isPresented = false
            }
        }
    }
}

public extension View {
    /// Presents a Retina Classic alert over a dimmed backdrop. Tapping the
    /// backdrop or any button dismisses it. At most one retro panel is shown
    /// per screen; presenting another panel dismisses this one first.
    func retroAlert(
        title: String? = nil,
        message: String? = nil,
        isPresented: Binding<Bool>,
        buttons: [RetroAlertPanel.Button] = []
    ) -> some View {
        modifier(RetroAlertModifier(
            title: title,
            message: message,
            isPresented: isPresented,
            buttons: buttons
        ))
    }

    /// Presents a Retina Classic action sheet at the bottom over a dimmed
    /// backdrop. Tapping the backdrop, any action, or the cancel button
    /// dismisses it. At most one retro panel is shown per screen; presenting
    /// another panel dismisses this one first.
    func retroActionSheet(
        isPresented: Binding<Bool>,
        actions: [RetroActionSheetPanel.Action],
        cancelTitle: String = "Cancel",
        onCancel: (() -> Void)? = nil
    ) -> some View {
        modifier(RetroActionSheetModifier(
            isPresented: isPresented,
            actions: actions,
            cancelTitle: cancelTitle,
            onCancel: onCancel
        ))
    }
}

#Preview {
    @Previewable @State var showAlert = true
    @Previewable @State var showSheet = false

    RetroPresentationHost {
        VStack(spacing: 16) {
            Button("Show Alert") { showAlert = true }
                .buttonStyle(.retro)
            Button("Show Sheet") { showSheet = true }
                .buttonStyle(.retroRoundedRect)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .retroLinenBackground()
        .retroAlert(
            title: "Turn On Location Services",
            message: "Allow RetroUI to determine your location.",
            isPresented: $showAlert,
            buttons: [
                .init(title: "Settings") {},
                .init(title: "Cancel") {},
            ]
        )
        .retroActionSheet(
            isPresented: $showSheet,
            actions: [
                .init(title: "Delete Draft", style: .destructive) {},
                .init(title: "Save Draft", style: .normal) {},
            ]
        )
    }
    .retroTheme(.retinaClassic)
}
