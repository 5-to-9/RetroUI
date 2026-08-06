import SwiftUI

/// Semantic colors for the Retina Classic theme.
///
/// Values mirror `Tokens/retina-classic-starter-tokens.json` under `color.*`.
/// Treat them as starter calibration points; adjust central values here, never
/// in individual views.
public struct RetroColors: Sendable, Equatable {
    public var chrome: Chrome
    public var background: Background
    public var text: Text
    public var border: Border
    public var accent: Accent
    public var tabBar: TabBar
    public var metal: Metal
    public var form: Form
    public var toggle: Toggle

    public static let retinaClassic = RetroColors(
        chrome: .retinaClassic,
        background: .retinaClassic,
        text: .retinaClassic,
        border: .retinaClassic,
        accent: .retinaClassic,
        tabBar: .retinaClassic,
        metal: .retinaClassic,
        form: .retinaClassic,
        toggle: .retinaClassic
    )

    public init(
        chrome: Chrome, background: Background, text: Text, border: Border, accent: Accent, tabBar: TabBar,
        metal: Metal, form: Form, toggle: Toggle
    ) {
        self.chrome = chrome
        self.background = background
        self.text = text
        self.border = border
        self.accent = accent
        self.tabBar = tabBar
        self.metal = metal
        self.form = form
        self.toggle = toggle
    }
}

public extension RetroColors {
    struct Chrome: Sendable, Equatable {
        public var navigationTop: Color
        public var navigationUpperMid: Color
        public var navigationLowerMid: Color
        public var navigationBottom: Color
        public var navigationStroke: Color
        public var navigationInnerHighlight: Color
        public var toolbarTop: Color
        public var toolbarBottom: Color
        public var toolbarStroke: Color

        public static let retinaClassic = Chrome(
            navigationTop: .init(hex: "#A9BDD2"),
            navigationUpperMid: .init(hex: "#819DBB"),
            navigationLowerMid: .init(hex: "#58799C"),
            navigationBottom: .init(hex: "#3F6286"),
            navigationStroke: .init(hex: "#263F5B"),
            navigationInnerHighlight: .init(hex: "#DCE7F1"),
            toolbarTop: .init(hex: "#78879A"),
            toolbarBottom: .init(hex: "#2F3946"),
            toolbarStroke: .init(hex: "#1A2028")
        )

        public init(
            navigationTop: Color, navigationUpperMid: Color, navigationLowerMid: Color, navigationBottom: Color,
            navigationStroke: Color, navigationInnerHighlight: Color, toolbarTop: Color, toolbarBottom: Color,
            toolbarStroke: Color
        ) {
            self.navigationTop = navigationTop
            self.navigationUpperMid = navigationUpperMid
            self.navigationLowerMid = navigationLowerMid
            self.navigationBottom = navigationBottom
            self.navigationStroke = navigationStroke
            self.navigationInnerHighlight = navigationInnerHighlight
            self.toolbarTop = toolbarTop
            self.toolbarBottom = toolbarBottom
            self.toolbarStroke = toolbarStroke
        }
    }

    struct Background: Sendable, Equatable {
        public var canvas: Color
        public var linenLight: Color
        public var linenDark: Color
        public var groupedCard: Color
        public var groupedCardPressed: Color
        public var groupedCardSelected: Color
        public var overlay: Color

        public static let retinaClassic = Background(
            canvas: .init(hex: "#D5D9DF"),
            linenLight: .init(hex: "#E0E3E8"),
            linenDark: .init(hex: "#CDD2D9"),
            groupedCard: .init(hex: "#FFFFFF"),
            groupedCardPressed: .init(hex: "#D8E5F2"),
            groupedCardSelected: .init(hex: "#C8DAEC"),
            overlay: .init(hex: "#00000099")
        )

        public init(
            canvas: Color, linenLight: Color, linenDark: Color, groupedCard: Color, groupedCardPressed: Color,
            groupedCardSelected: Color, overlay: Color
        ) {
            self.canvas = canvas
            self.linenLight = linenLight
            self.linenDark = linenDark
            self.groupedCard = groupedCard
            self.groupedCardPressed = groupedCardPressed
            self.groupedCardSelected = groupedCardSelected
            self.overlay = overlay
        }
    }

    struct Text: Sendable, Equatable {
        public var primary: Color
        public var secondary: Color
        public var tertiary: Color
        public var inverse: Color
        public var navigationShadow: Color
        public var link: Color
        public var destructive: Color
        public var disabled: Color

        public static let retinaClassic = Text(
            primary: .init(hex: "#1C1C1E"),
            secondary: .init(hex: "#555B63"),
            tertiary: .init(hex: "#737A84"),
            inverse: .init(hex: "#FFFFFF"),
            navigationShadow: .init(hex: "#243D57"),
            link: .init(hex: "#315E91"),
            destructive: .init(hex: "#A51F1F"),
            disabled: .init(hex: "#7B8189")
        )

        public init(
            primary: Color, secondary: Color, tertiary: Color, inverse: Color, navigationShadow: Color,
            link: Color, destructive: Color, disabled: Color
        ) {
            self.primary = primary
            self.secondary = secondary
            self.tertiary = tertiary
            self.inverse = inverse
            self.navigationShadow = navigationShadow
            self.link = link
            self.destructive = destructive
            self.disabled = disabled
        }
    }

    struct Border: Sendable, Equatable {
        public var groupedOuter: Color
        public var groupedInner: Color
        public var separator: Color
        public var controlDark: Color
        public var controlLight: Color
        public var focus: Color

        public static let retinaClassic = Border(
            groupedOuter: .init(hex: "#AEB3BA"),
            groupedInner: .init(hex: "#FFFFFFCC"),
            separator: .init(hex: "#C7CBD0"),
            controlDark: .init(hex: "#3C4652"),
            controlLight: .init(hex: "#FFFFFFB3"),
            focus: .init(hex: "#F4C84B")
        )

        public init(
            groupedOuter: Color, groupedInner: Color, separator: Color, controlDark: Color, controlLight: Color,
            focus: Color
        ) {
            self.groupedOuter = groupedOuter
            self.groupedInner = groupedInner
            self.separator = separator
            self.controlDark = controlDark
            self.controlLight = controlLight
            self.focus = focus
        }
    }

    struct Accent: Sendable, Equatable {
        public var blueTop: Color
        public var blueMid: Color
        public var blueBottom: Color
        public var blueHighlight: Color
        public var bluePressedTop: Color
        public var bluePressedBottom: Color
        public var redTop: Color
        public var redBottom: Color
        public var redStroke: Color

        public static let retinaClassic = Accent(
            blueTop: .init(hex: "#8DB5DD"),
            blueMid: .init(hex: "#5A86B2"),
            blueBottom: .init(hex: "#3D6E9E"),
            blueHighlight: .init(hex: "#B8CFE5"),
            bluePressedTop: .init(hex: "#3A648E"),
            bluePressedBottom: .init(hex: "#6F96BC"),
            redTop: .init(hex: "#D86B69"),
            redBottom: .init(hex: "#9B2929"),
            redStroke: .init(hex: "#702020")
        )

        public init(
            blueTop: Color, blueMid: Color, blueBottom: Color, blueHighlight: Color, bluePressedTop: Color,
            bluePressedBottom: Color, redTop: Color, redBottom: Color, redStroke: Color
        ) {
            self.blueTop = blueTop
            self.blueMid = blueMid
            self.blueBottom = blueBottom
            self.blueHighlight = blueHighlight
            self.bluePressedTop = bluePressedTop
            self.bluePressedBottom = bluePressedBottom
            self.redTop = redTop
            self.redBottom = redBottom
            self.redStroke = redStroke
        }
    }

    /// The Retina Classic switch palette, calibrated against `switch-ios6.png`
    /// and the switch in `ios6-settings.png`.
    struct Toggle: Sendable, Equatable {
        public var onStopTop: Color
        public var onStopUpperMid: Color
        public var onStopLowerMid: Color
        public var onStopBottom: Color
        public var onStroke: Color
        public var offTop: Color
        public var offMid: Color
        public var offBottom: Color
        public var offStroke: Color
        public var thumbTop: Color
        public var thumbUpperMid: Color
        public var thumbBottom: Color
        public var thumbRim: Color
        public var offLabel: Color

        public static let retinaClassic = Toggle(
            onStopTop: .init(hex: "#0071CF"),
            onStopUpperMid: .init(hex: "#007FEA"),
            onStopLowerMid: .init(hex: "#2190EC"),
            onStopBottom: .init(hex: "#6EB5F3"),
            onStroke: .init(hex: "#0B5E9D"),
            offTop: .init(hex: "#EEEEEE"),
            offMid: .init(hex: "#F9F9F9"),
            offBottom: .init(hex: "#FFFFFF"),
            offStroke: .init(hex: "#898989"),
            thumbTop: .init(hex: "#D0D0D0"),
            thumbUpperMid: .init(hex: "#E5E5E5"),
            thumbBottom: .init(hex: "#FFFFFF"),
            thumbRim: .init(hex: "#737373"),
            offLabel: .init(hex: "#777777")
        )

        public init(
            onStopTop: Color, onStopUpperMid: Color, onStopLowerMid: Color, onStopBottom: Color, onStroke: Color,
            offTop: Color, offMid: Color, offBottom: Color, offStroke: Color, thumbTop: Color, thumbUpperMid: Color,
            thumbBottom: Color, thumbRim: Color, offLabel: Color
        ) {
            self.onStopTop = onStopTop
            self.onStopUpperMid = onStopUpperMid
            self.onStopLowerMid = onStopLowerMid
            self.onStopBottom = onStopBottom
            self.onStroke = onStroke
            self.offTop = offTop
            self.offMid = offMid
            self.offBottom = offBottom
            self.offStroke = offStroke
            self.thumbTop = thumbTop
            self.thumbUpperMid = thumbUpperMid
            self.thumbBottom = thumbBottom
            self.thumbRim = thumbRim
            self.offLabel = offLabel
        }
    }

    /// Chrome-metal colors used by controls (slider thumb/track, toggle thumb,
    /// segmented-control track). Mirror `gradient.metalThumb` and the metal
    /// track stops in the starter tokens.
    struct Metal: Sendable, Equatable {
        public var thumbTop: Color
        public var thumbUpperMid: Color
        public var thumbLowerMid: Color
        public var thumbBottom: Color
        public var trackTop: Color
        public var trackBottom: Color
        public var trackStroke: Color
        public var segmentTop: Color
        public var segmentBottom: Color
        public var segmentSelectedTop: Color
        public var segmentSelectedBottom: Color
        public var glossTop: Color
        public var glossBottom: Color
        public var bezel: Color

        public static let retinaClassic = Metal(
            thumbTop: .init(hex: "#FFFFFF"),
            thumbUpperMid: .init(hex: "#E9EBED"),
            thumbLowerMid: .init(hex: "#C5C8CC"),
            thumbBottom: .init(hex: "#F5F6F7"),
            trackTop: .init(hex: "#FAFAFA"),
            trackBottom: .init(hex: "#D7D7D7"),
            trackStroke: .init(hex: "#9A9A9A"),
            segmentTop: .init(hex: "#D3D6DA"),
            segmentBottom: .init(hex: "#C7CBCF"),
            segmentSelectedTop: .init(hex: "#2A3440"),
            segmentSelectedBottom: .init(hex: "#161E26"),
            glossTop: .init(hex: "#FFFFFF"),
            glossBottom: .init(hex: "#D8D8D8"),
            bezel: .init(hex: "#53575B")
        )

        public init(
            thumbTop: Color, thumbUpperMid: Color, thumbLowerMid: Color, thumbBottom: Color, trackTop: Color,
            trackBottom: Color, trackStroke: Color, segmentTop: Color, segmentBottom: Color,
            segmentSelectedTop: Color = .init(hex: "#2A3440"),
            segmentSelectedBottom: Color = .init(hex: "#161E26"),
            glossTop: Color = .init(hex: "#C4C4C4"),
            glossBottom: Color = .init(hex: "#555555"),
            bezel: Color = .init(hex: "#53575B")
        ) {
            self.thumbTop = thumbTop
            self.thumbUpperMid = thumbUpperMid
            self.thumbLowerMid = thumbLowerMid
            self.thumbBottom = thumbBottom
            self.trackTop = trackTop
            self.trackBottom = trackBottom
            self.trackStroke = trackStroke
            self.segmentTop = segmentTop
            self.segmentBottom = segmentBottom
            self.segmentSelectedTop = segmentSelectedTop
            self.segmentSelectedBottom = segmentSelectedBottom
            self.glossTop = glossTop
            self.glossBottom = glossBottom
            self.bezel = bezel
        }
    }

    /// Form-surface colors: text fields, progress fill, and the alert/action
    /// sheet panels. Mirrors the panel palettes in the iOS 6 references.
    struct Form: Sendable, Equatable {
        public var fieldTop: Color
        public var fieldBottom: Color
        public var progressFillTop: Color
        public var progressFillBottom: Color
        public var alertPanelTop: Color
        public var alertPanelBottom: Color
        public var alertButtonTop: Color
        public var alertButtonBottom: Color
        public var sheetPanelTop: Color
        public var sheetPanelBottom: Color
        public var sheetCharcoalTop: Color
        public var sheetCharcoalBottom: Color
        public var badgeFill: Color

        public static let retinaClassic = Form(
            fieldTop: .init(hex: "#FFFFFF"),
            fieldBottom: .init(hex: "#EDEFF2"),
            progressFillTop: .init(hex: "#FFFFFF"),
            progressFillBottom: .init(hex: "#DFE3E7"),
            alertPanelTop: .init(hex: "#1D355E"),
            alertPanelBottom: .init(hex: "#12203F"),
            alertButtonTop: .init(hex: "#AFC3D7"),
            alertButtonBottom: .init(hex: "#5A7896"),
            sheetPanelTop: .init(hex: "#E6E8EA"),
            sheetPanelBottom: .init(hex: "#CFD3D8"),
            sheetCharcoalTop: .init(hex: "#4A525C"),
            sheetCharcoalBottom: .init(hex: "#262C34"),
            badgeFill: .init(hex: "#8B9BB9")
        )

        public init(
            fieldTop: Color, fieldBottom: Color, progressFillTop: Color, progressFillBottom: Color,
            alertPanelTop: Color, alertPanelBottom: Color, alertButtonTop: Color, alertButtonBottom: Color,
            sheetPanelTop: Color, sheetPanelBottom: Color, sheetCharcoalTop: Color, sheetCharcoalBottom: Color,
            badgeFill: Color
        ) {
            self.fieldTop = fieldTop
            self.fieldBottom = fieldBottom
            self.progressFillTop = progressFillTop
            self.progressFillBottom = progressFillBottom
            self.alertPanelTop = alertPanelTop
            self.alertPanelBottom = alertPanelBottom
            self.alertButtonTop = alertButtonTop
            self.alertButtonBottom = alertButtonBottom
            self.sheetPanelTop = sheetPanelTop
            self.sheetPanelBottom = sheetPanelBottom
            self.sheetCharcoalTop = sheetCharcoalTop
            self.sheetCharcoalBottom = sheetCharcoalBottom
            self.badgeFill = badgeFill
        }
    }

    struct TabBar: Sendable, Equatable {
        public var top: Color
        public var mid: Color
        public var bottom: Color
        public var selectedWell: Color
        public var icon: Color
        public var iconSelected: Color
        public var label: Color
        public var labelSelected: Color

        public static let retinaClassic = TabBar(
            top: .init(hex: "#5C6570"),
            mid: .init(hex: "#252B33"),
            bottom: .init(hex: "#101318"),
            selectedWell: .init(hex: "#00000073"),
            icon: .init(hex: "#D7DBE0"),
            iconSelected: .init(hex: "#78B6EA"),
            label: .init(hex: "#E8EBEE"),
            labelSelected: .init(hex: "#FFFFFF")
        )

        public init(
            top: Color, mid: Color, bottom: Color, selectedWell: Color, icon: Color, iconSelected: Color,
            label: Color, labelSelected: Color
        ) {
            self.top = top
            self.mid = mid
            self.bottom = bottom
            self.selectedWell = selectedWell
            self.icon = icon
            self.iconSelected = iconSelected
            self.label = label
            self.labelSelected = labelSelected
        }
    }
}
