import SwiftUI
import RetroTheme

/// The Retina Classic canvas: a subtle blue-grey gradient overlaid with fine
/// diagonal pinstripes and deterministic noise. This sits behind grouped cards
/// and content.
public struct RetroLinenBackground: View {
    @Environment(\.retroTheme) private var theme

    public init() {}

    public var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    theme.colors.background.linenLight,
                    theme.colors.background.canvas,
                    theme.colors.background.linenDark,
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            Canvas { context, size in
                let stripeColor = theme.colors.background.linenDark.opacity(theme.texture.linenOpacity)
                let spacing = theme.texture.linenTileWidth + theme.texture.linenTileHeight
                var x: CGFloat = -size.height
                while x < size.width {
                    var path = Path()
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x + size.height, y: size.height))
                    context.stroke(path, with: .color(stripeColor), lineWidth: theme.metrics.border.hairline)
                    x += spacing
                }
            }
        }
        .retroNoise()
        .ignoresSafeArea()
    }
}

public extension View {
    /// Fills the background with the Retina Classic linen canvas.
    func retroLinenBackground() -> some View {
        background(RetroLinenBackground())
    }
}

#Preview {
    Rectangle()
        .frame(width: 320, height: 480)
        .retroLinenBackground()
        .retroTheme(.retinaClassic)
}
