import SwiftUI
import RetroTheme
import RetroEffects

/// The Retina Classic progress bar: a thin recessed pill track with a glossy
/// white fill and dark outline.
public struct RetroProgressView: View {
    @Environment(\.retroTheme) private var theme
    @Environment(\.displayScale) private var displayScale

    public var value: Double

    public init(value: Double) {
        self.value = value
    }

    public var body: some View {
        GeometryReader { proxy in
            let progress = min(max(value, 0), 1)
            let trackHeight = theme.metrics.size.progressTrackHeight

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(theme.metalTrackGradient)
                    .frame(height: trackHeight)
                    .overlay {
                        Capsule()
                            .strokeBorder(theme.colors.border.controlDark.opacity(0.5), lineWidth: 1 / displayScale)
                    }
                    .overlay(alignment: .top) {
                        Capsule()
                            .strokeBorder(theme.colors.border.groupedInner.opacity(0.6), lineWidth: 1 / displayScale)
                            .padding(1 / displayScale)
                    }

                Capsule()
                    .fill(theme.progressFillGradient)
                    .frame(width: max(proxy.size.width * progress, 0), height: trackHeight)
                    .overlay {
                        Capsule()
                            .strokeBorder(theme.colors.border.controlDark.opacity(0.55), lineWidth: theme.metrics.border.hairline)
                    }
                    .retroGloss(heightFraction: 0.4, opacity: 0.25)
            }
            .frame(maxHeight: .infinity)
        }
        .frame(height: theme.metrics.size.progressTrackHeight)
        .accessibilityLabel("Progress")
        .accessibilityValue(Text(verbatim: "\(Int(min(max(value, 0), 1) * 100)) percent"))
    }
}

#Preview {
    VStack(spacing: 24) {
        RetroProgressView(value: 0.0)
        RetroProgressView(value: 0.4)
        RetroProgressView(value: 1.0)
    }
    .frame(width: 260)
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
