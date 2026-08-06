import SwiftUI
import RetroTheme

/// A small glossy rounded-square container for row icons, matching the classic
/// "icon well" treatment.
public struct RetroIconWell: View {
    @Environment(\.retroTheme) private var theme

    public var color: Color
    public var systemImage: String

    public init(color: Color, systemImage: String) {
        self.color = color
        self.systemImage = systemImage
    }

    public var body: some View {
        RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [color, color.opacity(0.72)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .frame(width: theme.metrics.size.iconWell, height: theme.metrics.size.iconWell)
            .overlay {
                RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous)
                    .strokeBorder(theme.colors.border.controlDark.opacity(0.45), lineWidth: theme.metrics.border.hairline)
            }
            .overlay {
                Image(systemName: systemImage)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white)
            }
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
