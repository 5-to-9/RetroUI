import SwiftUI
import RetroTheme
import RetroEffects

/// The circular brushed-metal thumb of a Retina Classic slider, generated
/// procedurally from the theme's texture seed.
public struct RetroSliderThumb: View {
    @Environment(\.retroTheme) private var theme
    @Environment(\.displayScale) private var displayScale

    public var size: CGFloat

    public init(size: CGFloat = 28) {
        self.size = size
    }

    public var body: some View {
        Image(uiImage: RetroBrushedMetal.disc(seed: theme.texture.seed, pixels: 96))
            .resizable()
            .interpolation(.none)
            .frame(width: size, height: size)
            .retroReflection(.turnedMetal)
            .clipShape(Circle())
            .overlay {
                Circle()
                    .strokeBorder(Color.black.opacity(0.45), lineWidth: 1 / displayScale)
            }
            .retroShadow(theme.shadows.sliderThumb)
            .accessibilityHidden(true)
    }
}

#Preview {
    VStack(spacing: 24) {
        RetroSliderThumb(size: 28)
        RetroSliderThumb(size: 44)
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
