import SwiftUI
import RetroTheme
import RetroEffects

/// A single segment of a ``RetroSegmentedControl``.
///
/// Pass stable `id` values (or hoist the segment list to a constant) so the
/// control keeps segment identity across parent re-renders.
public struct RetroSegment<Value: Hashable>: Identifiable {
    public let id: UUID
    public let title: String
    public let value: Value
    public let accessibilityLabel: String?

    public init(id: UUID = UUID(), title: String, value: Value, accessibilityLabel: String? = nil) {
        self.id = id
        self.title = title
        self.value = value
        self.accessibilityLabel = accessibilityLabel
    }
}

/// The Retina Classic segmented control: a metal track with equal-width
/// segments; the selected segment wears the dark charcoal well.
///
/// SwiftUI does not allow conforming to `PickerStyle` from library code, so
/// this is a custom control with a selection binding instead of a `Picker`.
///
/// ```swift
/// RetroSegmentedControl(selection: $selected, options: [
///     ("Day", "Day"),
///     ("Week", "Week"),
///     ("Month", "Month"),
/// ])
/// ```
public struct RetroSegmentedControl<Selection: Hashable>: View {
    @Environment(\.retroTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.displayScale) private var displayScale

    @Binding private var selection: Selection
    private let elements: [Element]

    /// A segment paired with its render identity. The tuple initializer keys
    /// by position (stable for a fixed option list); the explicit-segments
    /// initializer keys by the caller-supplied ``RetroSegment`` id.
    private struct Element: Identifiable {
        let id: AnyHashable
        let segment: RetroSegment<Selection>
        let isLast: Bool
    }

    /// Creates a control from labeled `(title, value)` pairs. Segment identity
    /// is positional, matching a fixed option list.
    public init(selection: Binding<Selection>, options: [(title: String, value: Selection)]) {
        _selection = selection
        let optionCount = options.count
        elements = options.enumerated().map { index, option in
            Element(
                id: AnyHashable(index),
                segment: RetroSegment(title: option.title, value: option.value),
                isLast: index == optionCount - 1
            )
        }
    }

    /// Creates a control from ``RetroSegment`` values, honoring each segment's
    /// supplied identity.
    public init(selection: Binding<Selection>, segments: [RetroSegment<Selection>]) {
        _selection = selection
        let segmentCount = segments.count
        elements = segments.enumerated().map { index, segment in
            Element(
                id: AnyHashable(segment.id),
                segment: segment,
                isLast: index == segmentCount - 1
            )
        }
    }

    public var body: some View {
        if theme.usesPinstripes {
            pinstripeSegments
        } else {
            standardSegments
        }
    }

    private var pinstripeSegments: some View {
        let shape = RoundedRectangle(cornerRadius: theme.metrics.radius.md)
        return HStack(spacing: 0) {
            ForEach(elements) { element in
                let segment = element.segment
                let selected = selection == segment.value
                Button {
                    selection = segment.value
                } label: {
                    Text(segment.title)
                        .font(theme.segmentFont)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(selected ? theme.colors.text.inverse : theme.colors.text.primary)
                        .padding(.vertical, theme.metrics.spacing.xs)
                        .frame(minWidth: theme.metrics.size.minimumHitTarget, maxWidth: .infinity,
                               minHeight: theme.metrics.size.minimumHitTarget)
                        .background(theme.beveledSegment(selected: selected))
                        .overlay(alignment: .trailing) {
                            if !element.isLast {
                                theme.segmentEdge.frame(width: theme.metrics.border.standard)
                            }
                        }
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(segment.accessibilityLabel ?? segment.title)
                .accessibilityAddTraits(selected ? [.isSelected] : [])
            }
        }
        .overlay {
            // Keep the original opaque backing and leave the text band clear.
            HStack(spacing: 0) {
                ForEach(elements) { element in
                    Color.clear.retroReflection(selection == element.segment.value ? .gloss : .brushedMetal)
                }
            }
            .mask(LinearGradient(stops: [
                .init(color: .white, location: 0.18), .init(color: .clear, location: 0.36),
                .init(color: .clear, location: 0.64), .init(color: .white, location: 0.82)
            ], startPoint: .top, endPoint: .bottom))
            .accessibilityHidden(true)
            .allowsHitTesting(false)
        }
        .clipShape(shape)
        .overlay(shape.strokeBorder(theme.segmentEdge, lineWidth: theme.metrics.border.standard))
    }

    private var standardSegments: some View {
        HStack(spacing: 0) {
            ForEach(elements) { element in
                segmentView(element)
            }
        }
        .background {
            RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous)
                .fill(metalTrack)
                .retroReflection(.brushedMetal)
        }
        .overlay {
            RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous)
                .strokeBorder(theme.colors.border.controlDark.opacity(0.7), lineWidth: theme.metrics.border.standard)
        }
        .clipShape(RoundedRectangle(cornerRadius: theme.metrics.radius.sm, style: .continuous))
        .padding(.horizontal, theme.metrics.border.standard)
    }

    private func segmentView(_ element: Element) -> some View {
        let isSelected = element.segment.value == selection
        return Button {
            withAnimation(.retro(.easeInOut(duration: theme.motion.standardDuration), reduceMotion: reduceMotion)) {
                selection = element.segment.value
            }
        } label: {
            ZStack {
                if isSelected {
                    selectedWell
                }
                Text(element.segment.title)
                    .font(theme.typography.font(.buttonLabel))
                    .foregroundStyle(isSelected ? theme.colors.text.inverse : theme.colors.text.primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .padding(.horizontal, theme.metrics.spacing.sm)
            }
            .frame(maxWidth: .infinity)
            .frame(height: theme.metrics.size.segmentedControlHeight)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(element.segment.accessibilityLabel ?? element.segment.title)
        .accessibilityAddTraits(isSelected ? [.isSelected] : [])
        .overlay(alignment: .trailing) {
            if !element.isLast {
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
