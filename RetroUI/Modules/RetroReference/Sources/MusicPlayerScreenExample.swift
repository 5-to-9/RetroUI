import SwiftUI
import RetroTheme
import RetroEffects
import RetroStyles
import RetroComponents

/// A full-screen reproduction of the iOS 6 Music player reference
/// (`References/MartinNobel/ios6-music-player.png`): black chrome, square
/// artwork, flat segmented transport, a scrubbing progress bar, and a volume
/// slider with a large radial-brushed-metal knob.
public struct MusicPlayerScreenExample: View {
    @Environment(\.retroTheme) private var theme
    @Environment(\.dismiss) private var dismiss

    @State private var progress = 0.42
    @State private var volume = 0.5

    public init() {}

    public var body: some View {
        VStack(spacing: 0) {
            header
            scrubberArea
            artwork
            transportStrip
            volumeStrip
        }
        .background(Color.black)
        .ignoresSafeArea()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .toolbar(.hidden, for: .navigationBar)
    }

    private var header: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "arrow.left")
                    .font(.system(size: 24, weight: .medium))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 32)
                    .background(chromeFill)
                    .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 6, style: .continuous)
                            .strokeBorder(Color.white.opacity(0.2), lineWidth: 0.5)
                    }
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Back")
            Spacer()
            VStack(spacing: 2) {
                Text("The Script")
                    .font(theme.typography.font(.caption))
                    .foregroundStyle(.white.opacity(0.7))
                Text("Breakeven")
                    .font(.custom("HelveticaNeue", size: 20))
                    .foregroundStyle(.white)
                Text("The Script")
                    .font(theme.typography.font(.caption))
                    .foregroundStyle(.white.opacity(0.7))
            }
            Spacer()
            Button {
            } label: {
                Image(systemName: "list.bullet")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 30)
                    .background(chromeFill)
                    .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 6, style: .continuous)
                            .strokeBorder(Color.white.opacity(0.2), lineWidth: 0.5)
                    }
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, theme.metrics.spacing.lg)
        .padding(.vertical, theme.metrics.spacing.sm)
        .background(
            LinearGradient(
                colors: [Color(white: 0.10), Color.black],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }

    private var chromeFill: LinearGradient {
        LinearGradient(colors: [Color(white: 0.28), Color(white: 0.12)], startPoint: .top, endPoint: .bottom)
    }

    private var scrubberArea: some View {
        VStack(spacing: theme.metrics.spacing.sm) {
            Text("2 of 4")
                .font(theme.typography.font(.caption))
                .foregroundStyle(.white.opacity(0.8))
            ReferenceDarkSlider(value: $progress, thumbSize: 16)
                .accessibilityIdentifier("reference.scrubber")
            HStack {
                Text("0:00")
                    .font(theme.typography.font(.caption))
                    .foregroundStyle(.white.opacity(0.6))
                Spacer()
                Text("-4:22")
                    .font(theme.typography.font(.caption))
                    .foregroundStyle(.white.opacity(0.6))
            }
            HStack {
                Image(systemName: "arrow.triangle.2.circlepath")
                    .font(.system(size: 13))
                    .foregroundStyle(.white.opacity(0.6))
                Spacer()
                Image(systemName: "shuffle")
                    .font(.system(size: 13))
                    .foregroundStyle(.white.opacity(0.6))
            }
        }
        .padding(.horizontal, theme.metrics.spacing.lg)
        .padding(.vertical, theme.metrics.spacing.sm)
        .frame(height: 92)
        .background(Color.black)
    }

    private var artwork: some View {
        RoundedRectangle(cornerRadius: 0, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [Color(hex: "#2C3E50"), Color(hex: "#8E44AD")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay {
                Image(systemName: "music.note")
                    .font(.system(size: 120, weight: .light))
                    .foregroundStyle(.white.opacity(0.55))
            }
            .aspectRatio(1, contentMode: .fit)
            .padding(.horizontal, theme.metrics.spacing.xxs)
            .accessibilityLabel("Album artwork placeholder")
    }

    private var transportStrip: some View {
        HStack(spacing: 0) {
            transportButton("backward.fill")
            Rectangle()
                .fill(Color.white.opacity(0.12))
                .frame(width: 0.5)
            transportButton("pause.fill")
            Rectangle()
                .fill(Color.white.opacity(0.12))
                .frame(width: 0.5)
            transportButton("forward.fill")
        }
        .frame(height: 46)
        .background(Color(white: 0.07))
    }

    private func transportButton(_ systemImage: String) -> some View {
        Button {
        } label: {
            Image(systemName: systemImage)
                .font(.system(size: 30, weight: .regular))
                .foregroundStyle(.white.opacity(0.9))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .buttonStyle(.plain)
    }

    private var volumeStrip: some View {
        HStack(spacing: theme.metrics.spacing.lg) {
            ReferenceDarkSlider(value: $volume, thumbSize: 24, showsFill: true)
                .accessibilityIdentifier("reference.volumeSlider")
            Image(systemName: "airplayaudio")
                .font(.system(size: 28))
                .foregroundStyle(.white.opacity(0.8))
        }
        .padding(.horizontal, theme.metrics.spacing.lg)
        .padding(.vertical, theme.metrics.spacing.sm)
        .frame(height: 56)
        .background(
            LinearGradient(
                colors: [Color(white: 0.12), Color(white: 0.05)],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }
}

/// A dark-chrome slider (scrubber or volume) with a brushed-metal thumb,
/// matching the music-player reference. Lives in the reference module because
/// it is a screen-specific material, not a general library control.
struct ReferenceDarkSlider: View {
    @Binding var value: Double
    var thumbSize: CGFloat
    var showsFill: Bool

    init(value: Binding<Double>, thumbSize: CGFloat, showsFill: Bool = false) {
        _value = value
        self.thumbSize = thumbSize
        self.showsFill = showsFill
    }

    var body: some View {
        let fraction = min(max(value, 0), 1)
        GeometryReader { proxy in
            let usable = max(proxy.size.width - thumbSize, 0)

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color(white: 0.28))
                    .frame(height: 8)
                    .overlay {
                        Capsule()
                            .strokeBorder(Color.white.opacity(0.25), lineWidth: 0.5)
                    }

                if showsFill {
                    Capsule()
                        .fill(
                            LinearGradient(colors: [Color(white: 0.85), Color(white: 0.6)], startPoint: .top, endPoint: .bottom)
                        )
                        .frame(width: max(usable * fraction + thumbSize / 2, 0), height: 8)
                }

                RetroSliderThumb(size: thumbSize)
                    .offset(x: usable * fraction)
            }
            .frame(maxHeight: .infinity)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { gesture in
                        let f = usable > 0 ? min(max(gesture.location.x / usable, 0), 1) : 0
                        value = f
                    }
            )
        }
        .frame(height: thumbSize)
        .accessibilityElement(children: .ignore)
        .accessibilityValue(Text(verbatim: "\(Int(fraction * 100)) percent"))
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: value = min(value + 0.1, 1)
            case .decrement: value = max(value - 0.1, 0)
            @unknown default: break
            }
        }
    }
}

#Preview {
    MusicPlayerScreenExample()
        .retroTheme(.retinaClassic)
}
