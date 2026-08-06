import SwiftUI
import RetroTheme

/// The iOS 6 disclosure chevron: a square-ended ">" with a ~90° included angle
/// and short arms, recreated as an original vector (the SF Symbol chevron is
/// rounder, thinner, and longer-armed).
public struct RetroDisclosureIndicator: View {
    @Environment(\.retroTheme) private var theme

    public init() {}

    public var body: some View {
        RetroChevronShape()
            .stroke(
                theme.colors.text.tertiary,
                style: StrokeStyle(lineWidth: 3, lineCap: .square, lineJoin: .miter)
            )
            .frame(width: 11, height: 13)
            .accessibilityHidden(true)
    }
}

private struct RetroChevronShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let stroke: CGFloat = 3
        let half = stroke / 2
        let apexX = rect.maxX - half
        let arm = min(rect.width - stroke, (rect.height - stroke) / 2) * 0.9
        let baseX = apexX - arm
        let midY = rect.midY
        path.move(to: CGPoint(x: baseX, y: midY - arm))
        path.addLine(to: CGPoint(x: apexX, y: midY))
        path.addLine(to: CGPoint(x: baseX, y: midY + arm))
        return path
    }
}

#Preview {
    HStack(spacing: 16) {
        Text("General")
        RetroDisclosureIndicator()
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
