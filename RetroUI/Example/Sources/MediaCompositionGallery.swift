import SwiftUI
import RetroTheme
import RetroEffects
import RetroStyles
import RetroComponents

/// A media-player-style composition built entirely from library components:
/// a brushed-metal volume slider, a progress scrubber, and transport buttons.
/// Demonstrates that the iOS 6 music-player reference is fully composable.
struct MediaCompositionGallery: View {
    @Environment(\.retroTheme) private var theme

    @State private var volume = 0.4
    @State private var progress = 0.65

    var body: some View {
        RetroScreen("Media") {
            VStack(spacing: theme.metrics.spacing.groupGap) {
                RetroGroupedSection(title: "Volume") {
                    RetroSlider(
                        value: $volume,
                        leadingIcon: "speaker.fill",
                        trailingIcon: "speaker.wave.3.fill"
                    )
                    .accessibilityIdentifier("retro.volumeSlider")
                    .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "Scrubber") {
                    RetroProgressView(value: progress)
                        .accessibilityIdentifier("retro.scrubber")
                        .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "Transport") {
                    HStack(spacing: theme.metrics.spacing.lg) {
                        Button {
                        } label: {
                            Image(systemName: "backward.fill")
                        }
                        .buttonStyle(.retroRoundedRect)
                        Button {
                        } label: {
                            Image(systemName: "play.fill")
                        }
                        .buttonStyle(.retro)
                        Button {
                        } label: {
                            Image(systemName: "forward.fill")
                        }
                        .buttonStyle(.retroRoundedRect)
                        Spacer(minLength: 0)
                    }
                    .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "Material reflections") {
                    HStack {
                        ForEach([-0.5, 0.0, 0.5], id: \.self) { x in
                            VStack {
                                RetroSliderThumb(size: 44)
                                Color.gray.retroReflection(.brushedMetal)
                                    .frame(height: theme.metrics.size.groupedRowMinimumHeight)
                            }
                            .retroLightSource(RetroLightSource(tilt: CGPoint(x: x, y: 0)))
                        }
                    }
                    .padding(theme.metrics.spacing.md)
                }

                RetroGroupedSection(title: "Brushed Metal") {
                    VStack(spacing: theme.metrics.spacing.xl) {
                        HStack(spacing: theme.metrics.spacing.xl) {
                            RetroSliderThumb(size: 28)
                            RetroSliderThumb(size: 44)
                            Spacer(minLength: 0)
                        }
                    }
                    .padding(theme.metrics.spacing.md)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        MediaCompositionGallery()
    }
    .retroTheme(.retinaClassic)
}
