import SwiftUI
import RetroTheme
import RetroEffects

/// The Retina Classic segmented control: a metal track with equal-width
/// segments; the selected segment wears the blue glossy well.
///
/// SwiftUI does not allow conforming to `PickerStyle` from library code, so
/// this is a custom control with a selection binding.
public struct RetroSegmentedControl<Selection: Hashable>: View {
    @Environment(\.retroTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.displayScale) private var displayScale

    @Binding private var selection: Selection
    private let segments: [Segment<Selection>]

    public init(selection: Binding<Selection>, options: [(title: String, value: Selection)]) {
        _selection = selection
        segments = options.enumerated().map { index, option in
            Segment(id: index, title: option.title, value: option.value)
        }
    }

    public var body: some View {
        HStack(spacing: 0) {
            ForEach(segments) { segment in
                segmentView(segment)
            }
        }
        .background {
            RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous)
                .fill(metalTrack)
        }
        .overlay {
            RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous)
                .strokeBorder(theme.colors.border.controlDark.opacity(0.7), lineWidth: theme.metrics.border.standard)
        }
        .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous))
        .padding(.horizontal, theme.metrics.border.standard)
    }

    private func segmentView(_ segment: Segment<Selection>) -> some View {
        let isSelected = segment.value == selection
        return ZStack {
            if isSelected {
                selectedWell
            }
            Text(segment.title)
                .font(theme.typography.font(.buttonLabel))
                .foregroundStyle(isSelected ? theme.colors.text.inverse : theme.colors.text.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .padding(.horizontal, theme.metrics.spacing.sm)
        }
        .frame(maxWidth: .infinity)
        .frame(height: theme.metrics.size.segmentedControlHeight)
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(.retro(.easeInOut(duration: theme.motion.standardDuration), reduceMotion: reduceMotion)) {
                selection = segment.value
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : [.isButton])
        .overlay(alignment: .trailing) {
            if segment.id != segments.count - 1 {
                Rectangle()
                    .fill(theme.colors.border.separator)
                    .frame(width: 1 / displayScale)
                    .padding(.vertical, theme.metrics.spacing.xs)
            }
        }
    }

    private var selectedWell: some View {
        RoundedRectangle(cornerRadius: theme.metrics.radius.xs, style: .continuous)
            .fill(theme.segmentSelectedGradient)
            .padding(.vertical, theme.metrics.border.standard)
            .padding(.horizontal, theme.metrics.border.standard)
            .retroGloss(heightFraction: 0.35, opacity: 0.12)
            .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.xs, style: .continuous))
    }

    private var metalTrack: LinearGradient {
        theme.segmentTrackGradient
    }
}

private struct Segment<Selection: Hashable>: Identifiable {
    let id: Int
    let title: String
    let value: Selection
}

#Preview {
    @Previewable @State var selected = "Day"

    VStack(spacing: 20) {
        RetroSegmentedControl(selection: $selected, options: [
            ("Day", "Day"),
            ("Week", "Week"),
            ("Month", "Month"),
        ])
        RetroSegmentedControl(selection: $selected, options: [
            ("Map", "Map"),
            ("List", "List"),
        ])
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
