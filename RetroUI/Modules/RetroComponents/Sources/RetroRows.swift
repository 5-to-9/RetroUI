import SwiftUI
import RetroTheme

/// A result builder for the rows of a ``RetroRows`` list. Supports individual
/// rows, arrays of rows, and `if`/`else` branching.
@resultBuilder
public enum RetroRowsBuilder {
    public static func buildBlock(_ rows: [RetroListRow]...) -> [RetroListRow] {
        rows.flatMap { $0 }
    }

    public static func buildExpression(_ row: RetroListRow) -> [RetroListRow] {
        [row]
    }

    public static func buildExpression(_ rows: [RetroListRow]) -> [RetroListRow] {
        rows
    }

    public static func buildOptional(_ rows: [RetroListRow]?) -> [RetroListRow] {
        rows ?? []
    }

    public static func buildEither(first rows: [RetroListRow]) -> [RetroListRow] {
        rows
    }

    public static func buildEither(second rows: [RetroListRow]) -> [RetroListRow] {
        rows
    }
}

/// A set of grouped-card rows with automatic separators.
///
/// `RetroRows` inserts a ``RetroSeparator`` between rows so callers do not
/// hand-place them. The default separator inset follows the library's standard:
/// `rowHorizontal` for rows with an icon well, `0` for rows without. Pass
/// ``separatorInset`` to override.
///
/// For long, data-driven lists pass `lazy: true` to render through a
/// `LazyVStack`, which defers layout and rendering of rows until they scroll
/// into view. Row values are still built eagerly from the data when the list
/// is created, so keep the row configuration closure cheap for very large
/// collections.
///
/// ```swift
/// RetroGroupedSection(title: "Profile") {
///     RetroRows {
///         RetroListRow(title: "Name", value: "Jane Appleseed")
///         RetroListRow(title: "Notifications", accessory: .disclosure)
///     }
/// }
/// ```
///
/// For data-driven lists, provide stable identity from your model:
///
/// ```swift
/// RetroGroupedSection(title: "Channels") {
///     RetroRows(channels, lazy: true, id: \.id) { channel in
///         RetroListRow(title: channel.name, accessory: .disclosure)
///     }
/// }
/// ```
public struct RetroRows: View {
    @Environment(\.retroTheme) private var theme

    public var separatorInset: CGFloat?
    public var lazy: Bool
    private let elements: [RowElement]

    /// Builds rows from literal `RetroListRow`s. Identity is positional, which
    /// is correct for a static row list that never mutates.
    public init(
        separatorInset: CGFloat? = nil,
        lazy: Bool = false,
        @RetroRowsBuilder rows: () -> [RetroListRow]
    ) {
        self.separatorInset = separatorInset
        self.lazy = lazy
        self.elements = rows().enumerated().map { offset, row in
            RowElement(id: AnyHashable(offset), row: row)
        }
    }

    /// Builds rows from a data collection, using the caller's stable identity
    /// so inserts, deletes, and reorders diff correctly.
    public init<Data: RandomAccessCollection, ID: Hashable>(
        _ data: Data,
        separatorInset: CGFloat? = nil,
        lazy: Bool = false,
        id: KeyPath<Data.Element, ID>,
        row: @escaping (Data.Element) -> RetroListRow
    ) {
        self.separatorInset = separatorInset
        self.lazy = lazy
        self.elements = data.map { element in
            RowElement(id: AnyHashable(element[keyPath: id]), row: row(element))
        }
    }

    public var body: some View {
        Group {
            if lazy {
                LazyVStack(spacing: 0) { rowViews }
            } else {
                VStack(spacing: 0) { rowViews }
            }
        }
    }

    @ViewBuilder
    private var rowViews: some View {
        ForEach(Array(elements.enumerated()), id: \.element.id) { index, element in
            element.row
            if index < elements.count - 1 {
                RetroSeparator(inset: resolvedInset(for: element.row))
            }
        }
    }

    private func resolvedInset(for row: RetroListRow) -> CGFloat {
        separatorInset ?? (row.systemImage == nil ? 0 : theme.metrics.spacing.rowHorizontal)
    }
}

/// A row paired with its identity for `ForEach`.
private struct RowElement: Identifiable {
    let id: AnyHashable
    let row: RetroListRow
}

#Preview {
    ScrollView {
        VStack(spacing: 18) {
            RetroGroupedSection(title: "Auto separators") {
                RetroRows {
                    RetroListRow(title: "No icon", value: "inset 0")
                    RetroListRow(title: "With icon", systemImage: "gear", iconColor: .gray, accessory: .disclosure)
                    RetroListRow(title: "Another icon row", systemImage: "bell.fill", iconColor: .red, accessory: .disclosure)
                }
            }
            RetroGroupedSection(title: "Overridden inset") {
                RetroRows(separatorInset: 24) {
                    RetroListRow(title: "Inset 24", systemImage: "music.note", iconColor: .green, accessory: .disclosure)
                    RetroListRow(title: "Inset 24 too", systemImage: "heart.fill", iconColor: .red)
                }
            }
            RetroGroupedSection(title: "Data-driven (lazy)") {
                RetroRows(0..<6, lazy: true, id: \.self) { index in
                    RetroListRow(title: "Row \(index)", value: index.isMultiple(of: 2) ? "even" : "odd", accessory: .disclosure)
                }
            }
        }
        .padding(.horizontal, 10)
    }
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
