import SwiftUI

/// Semantic metrics for the Retina Classic theme.
///
/// Values mirror `Tokens/retina-classic-starter-tokens.json` under
/// `spacing.*`, `radius.*`, `border.*`, and `size.*`.
public struct RetroMetrics: Sendable, Equatable {
    public var spacing: Spacing
    public var radius: Radius
    public var border: Border
    public var size: Size

    public static let retinaClassic = RetroMetrics(
        spacing: .retinaClassic,
        radius: .retinaClassic,
        border: .retinaClassic,
        size: .retinaClassic
    )

    public init(spacing: Spacing, radius: Radius, border: Border, size: Size) {
        self.spacing = spacing
        self.radius = radius
        self.border = border
        self.size = size
    }
}

public extension RetroMetrics {
    struct Spacing: Sendable, Equatable {
        public var hairline: CGFloat
        public var xxs: CGFloat
        public var xs: CGFloat
        public var sm: CGFloat
        public var md: CGFloat
        public var lg: CGFloat
        public var xl: CGFloat
        public var xxl: CGFloat
        /// Extra indentation relative to the card, not the window.
        public var sectionTitleInset: CGFloat?
        public var screenHorizontal: CGFloat
        public var groupGap: CGFloat
        public var rowHorizontal: CGFloat
        public var rowVertical: CGFloat
        public var iconToLabel: CGFloat

        public static let retinaClassic = Spacing(
            hairline: 0.5,
            xxs: 2,
            xs: 4,
            sm: 8,
            md: 12,
            lg: 16,
            xl: 20,
            xxl: 24,
            screenHorizontal: 10,
            groupGap: 18,
            rowHorizontal: 12,
            rowVertical: 9,
            iconToLabel: 10
        )

        public init(
            hairline: CGFloat, xxs: CGFloat, xs: CGFloat, sm: CGFloat, md: CGFloat, lg: CGFloat, xl: CGFloat,
            xxl: CGFloat, screenHorizontal: CGFloat, groupGap: CGFloat, rowHorizontal: CGFloat,
            rowVertical: CGFloat, iconToLabel: CGFloat
        ) {
            self.hairline = hairline
            self.xxs = xxs
            self.xs = xs
            self.sm = sm
            self.md = md
            self.lg = lg
            self.xl = xl
            self.xxl = xxl
            self.screenHorizontal = screenHorizontal
            self.groupGap = groupGap
            self.rowHorizontal = rowHorizontal
            self.rowVertical = rowVertical
            self.iconToLabel = iconToLabel
        }
    }

    struct Radius: Sendable, Equatable {
        public var xs: CGFloat
        public var sm: CGFloat
        public var md: CGFloat
        public var groupedCard: CGFloat
        public var button: CGFloat
        public var barButton: CGFloat
        public var searchField: CGFloat
        public var alert: CGFloat
        public var pill: CGFloat

        public static let retinaClassic = Radius(
            xs: 3,
            sm: 5,
            md: 8,
            groupedCard: 8,
            button: 6,
            barButton: 5,
            searchField: 8,
            alert: 10,
            pill: 999
        )

        public init(
            xs: CGFloat, sm: CGFloat, md: CGFloat, groupedCard: CGFloat, button: CGFloat, barButton: CGFloat,
            searchField: CGFloat, alert: CGFloat, pill: CGFloat
        ) {
            self.xs = xs
            self.sm = sm
            self.md = md
            self.groupedCard = groupedCard
            self.button = button
            self.barButton = barButton
            self.searchField = searchField
            self.alert = alert
            self.pill = pill
        }
    }

    struct Border: Sendable, Equatable {
        public var hairline: CGFloat
        public var standard: CGFloat
        public var emphasized: CGFloat
        public var focus: CGFloat

        public static let retinaClassic = Border(
            hairline: 0.5,
            standard: 1,
            emphasized: 1.5,
            focus: 2
        )

        public init(hairline: CGFloat, standard: CGFloat, emphasized: CGFloat, focus: CGFloat) {
            self.hairline = hairline
            self.standard = standard
            self.emphasized = emphasized
            self.focus = focus
        }
    }

    struct Size: Sendable, Equatable {
        public var minimumHitTarget: CGFloat
        public var navigationBarVisualHeight: CGFloat
        public var toolbarVisualHeight: CGFloat
        public var tabBarVisualHeight: CGFloat
        public var groupedRowMinimumHeight: CGFloat
        public var buttonMinimumHeight: CGFloat
        public var barButtonMinimumHeight: CGFloat
        public var iconWell: CGFloat
        public var disclosureWidth: CGFloat
        public var toggleWidth: CGFloat
        public var toggleHeight: CGFloat
        public var sliderTrackHeight: CGFloat
        public var sliderThumb: CGFloat
        public var progressTrackHeight: CGFloat
        public var searchFieldHeight: CGFloat
        public var segmentedControlHeight: CGFloat
        public var alertMaximumWidth: CGFloat

        public static let retinaClassic = Size(
            minimumHitTarget: 44,
            navigationBarVisualHeight: 44,
            toolbarVisualHeight: 44,
            tabBarVisualHeight: 49,
            groupedRowMinimumHeight: 44,
            buttonMinimumHeight: 32,
            barButtonMinimumHeight: 30,
            iconWell: 29,
            disclosureWidth: 8,
            toggleWidth: 79,
            toggleHeight: 27,
            sliderTrackHeight: 9,
            sliderThumb: 28,
            progressTrackHeight: 9,
            searchFieldHeight: 32,
            segmentedControlHeight: 29,
            alertMaximumWidth: 286
        )

        public init(
            minimumHitTarget: CGFloat, navigationBarVisualHeight: CGFloat, toolbarVisualHeight: CGFloat,
            tabBarVisualHeight: CGFloat, groupedRowMinimumHeight: CGFloat, buttonMinimumHeight: CGFloat,
            barButtonMinimumHeight: CGFloat, iconWell: CGFloat, disclosureWidth: CGFloat, toggleWidth: CGFloat,
            toggleHeight: CGFloat,             sliderTrackHeight: CGFloat, sliderThumb: CGFloat, progressTrackHeight: CGFloat,
            searchFieldHeight: CGFloat, segmentedControlHeight: CGFloat, alertMaximumWidth: CGFloat
        ) {
            self.minimumHitTarget = minimumHitTarget
            self.navigationBarVisualHeight = navigationBarVisualHeight
            self.toolbarVisualHeight = toolbarVisualHeight
            self.tabBarVisualHeight = tabBarVisualHeight
            self.groupedRowMinimumHeight = groupedRowMinimumHeight
            self.buttonMinimumHeight = buttonMinimumHeight
            self.barButtonMinimumHeight = barButtonMinimumHeight
            self.iconWell = iconWell
            self.disclosureWidth = disclosureWidth
            self.toggleWidth = toggleWidth
            self.toggleHeight = toggleHeight
            self.sliderTrackHeight = sliderTrackHeight
            self.sliderThumb = sliderThumb
            self.progressTrackHeight = progressTrackHeight
            self.searchFieldHeight = searchFieldHeight
            self.segmentedControlHeight = segmentedControlHeight
            self.alertMaximumWidth = alertMaximumWidth
        }
    }
}
