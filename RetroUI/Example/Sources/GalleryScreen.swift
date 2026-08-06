import SwiftUI
import RetroTheme
import RetroStyles

/// Shared shell for a pushed catalog gallery: linen canvas, retro navigation
/// chrome with the titled bar, and a functional arrow back button that pops the
/// stack via `dismiss`.
struct GalleryScreen<Content: View>: View {
    @Environment(\.retroTheme) private var theme
    @Environment(\.dismiss) private var dismiss

    let title: String
    @ViewBuilder let content: Content

    init(_ title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        ScrollView {
            content
                .padding(.horizontal, theme.metrics.spacing.screenHorizontal)
                .padding(.top, theme.metrics.spacing.sm)
                .padding(.bottom, theme.metrics.spacing.xxl)
        }
        .scrollContentBackground(.hidden)
        .retroLinenBackground()
        .retroNavigationBar(title)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Back") {
                    dismiss()
                }
                .buttonStyle(.retroBack)
            }
        }
    }
}
