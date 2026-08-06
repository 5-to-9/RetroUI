import SwiftUI
import RetroTheme
import RetroEffects

/// A small glossy rounded-square container for row icons, matching the classic
/// "icon well" treatment: a vertical gradient (lighter top, deeper bottom), a
/// restrained specular sheen across the top, and a beveled outline.
public struct RetroIconWell: View {
    @Environment(\.retroTheme) private var theme

    public var color: Color
    public var systemImage: String
    public var glyphColor: Color

    public init(color: Color, systemImage: String, glyphColor: Color = .white) {
        self.color = color
        self.systemImage = systemImage
        self.glyphColor = glyphColor
    }

    public var body: some View {
        RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [
                        color.mix(with: .black, by: 0.88),
                        color.mix(with: .black, by: 0.12),
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .frame(width: theme.metrics.size.iconWell, height: theme.metrics.size.iconWell)
            .overlay {
                // Classic hard-edged gloss: a metallic light-gray band starting
                // at the top edge whose lower boundary bows downward (convex),
                // reaching ~55% at the center and ~45% at the sides, then
                // falling off to the darker icon face. Semi-transparent so the
                // underlying icon color reads through.
                RetroIconGlossBand()
                    .fill(
                        LinearGradient(
                            stops: [
                                .init(color: theme.colors.metal.glossTop.opacity(0.35), location: 0),
                                .init(color: theme.colors.metal.glossTop.opacity(0.15), location: 0.30),
                                .init(color: theme.colors.metal.glossBottom.opacity(0.06), location: 0.55),
                                .init(color: theme.colors.metal.glossBottom.opacity(0.06), location: 1),
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .allowsHitTesting(false)
            }
            .overlay {
                // A faint polished line at the very top edge before the cap
                // rolls into the icon face.
                LinearGradient(
                    stops: [
                        .init(color: .white.opacity(0.40), location: 0),
                        .init(color: .white.opacity(0.10), location: 0.04),
                        .init(color: .clear, location: 0.08),
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .allowsHitTesting(false)
            }
            .overlay {
                RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous)
                    .strokeBorder(theme.colors.metal.bezel, lineWidth: theme.metrics.border.standard)
            }
            .overlay {
                Image(systemName: systemImage)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(glyphColor)
            }
            .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous))
            .compositingGroup()
    }
}

/// The old Settings glyph tiles use a definite metallic cap rather than a
/// translucent oval reflection. Its lower edge is shallow at the sides and
/// dips farther down through the centre.
private struct RetroIconGlossBand: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY + rect.height * 0.36))
        path.addQuadCurve(
            to: CGPoint(x: rect.minX, y: rect.minY + rect.height * 0.36),
            control: CGPoint(x: rect.midX, y: rect.minY + rect.height * 0.75)
        )
        path.closeSubpath()
        return path
    }
}

#Preview {
    HStack(spacing: 12) {
        RetroIconWell(color: .blue, systemImage: "phone.fill")
        RetroIconWell(color: .green, systemImage: "music.note")
        RetroIconWell(color: .red, systemImage: "heart.fill")
        RetroIconWell(color: .orange, systemImage: "sun.max.fill")
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
