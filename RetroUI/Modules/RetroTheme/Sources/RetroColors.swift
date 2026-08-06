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
            navigationTop: .adaptive(light: "#A9BDD2", dark: "#39485B"),
            navigationUpperMid: .adaptive(light: "#819DBB", dark: "#2D3B4E"),
            navigationLowerMid: .adaptive(light: "#58799C", dark: "#243241"),
            navigationBottom: .adaptive(light: "#3F6286", dark: "#1B2634"),
            navigationStroke: .adaptive(light: "#263F5B", dark: "#0D1520"),
            navigationInnerHighlight: .adaptive(light: "#DCE7F1", dark: "#384450"),
            toolbarTop: .adaptive(light: "#78879A", dark: "#394047"),
            toolbarBottom: .adaptive(light: "#2F3946", dark: "#191C21"),
            toolbarStroke: .adaptive(light: "#1A2028", dark: "#0B0D11"),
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
            canvas: .adaptive(light: "#D5D9DF", dark: "#292B2F"),
            linenLight: .adaptive(light: "#E0E3E8", dark: "#30343A"),
            linenDark: .adaptive(light: "#CDD2D9", dark: "#23262B"),
            groupedCard: .adaptive(light: "#FFFFFF", dark: "#2C2E33"),
            groupedCardPressed: .adaptive(light: "#D8E5F2", dark: "#3A3F48"),
            groupedCardSelected: .adaptive(light: "#C8DAEC", dark: "#3E4654"),
            overlay: .adaptive(light: "#00000099", dark: "#000000B3"),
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
            primary: .adaptive(light: "#1C1C1E", dark: "#FFFFFF"),
            secondary: .adaptive(light: "#555B63", dark: "#C7CBD1"),
            tertiary: .adaptive(light: "#737A84", dark: "#A1A6AD"),
            inverse: .adaptive(light: "#FFFFFF", dark: "#FFFFFF"),
            navigationShadow: .adaptive(light: "#243D57", dark: "#00000099"),
            link: .adaptive(light: "#315E91", dark: "#6FB1E8"),
            destructive: .adaptive(light: "#A51F1F", dark: "#FF6B6B"),
            disabled: .adaptive(light: "#7B8189", dark: "#6E737A"),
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
            groupedOuter: .adaptive(light: "#AEB3BA", dark: "#3D434A"),
            groupedInner: .adaptive(light: "#FFFFFFCC", dark: "#FFFFFF22"),
            separator: .adaptive(light: "#C7CBD0", dark: "#3A3E44"),
            controlDark: .adaptive(light: "#3C4652", dark: "#171B20"),
            controlLight: .adaptive(light: "#FFFFFFB3", dark: "#FFFFFF2E"),
            focus: .adaptive(light: "#F4C84B", dark: "#F4C84B"),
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
            blueTop: .adaptive(light: "#8DB5DD", dark: "#7FA6D0"),
            blueMid: .adaptive(light: "#5A86B2", dark: "#5A86B2"),
            blueBottom: .adaptive(light: "#3D6E9E", dark: "#2F5A84"),
            blueHighlight: .adaptive(light: "#B8CFE5", dark: "#A9C6E2"),
            bluePressedTop: .adaptive(light: "#3A648E", dark: "#2C4E72"),
            bluePressedBottom: .adaptive(light: "#6F96BC", dark: "#6287AD"),
            redTop: .adaptive(light: "#D86B69", dark: "#D86B69"),
            redBottom: .adaptive(light: "#9B2929", dark: "#8A2424"),
            redStroke: .adaptive(light: "#702020", dark: "#5F1B1B"),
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
            onStopTop: .adaptive(light: "#0071CF", dark: "#3B9DE8"),
            onStopUpperMid: .adaptive(light: "#007FEA", dark: "#4FA9ED"),
            onStopLowerMid: .adaptive(light: "#2190EC", dark: "#6CB8F2"),
            onStopBottom: .adaptive(light: "#6EB5F3", dark: "#A0D2F8"),
            onStroke: .adaptive(light: "#0B5E9D", dark: "#2E7BB5"),
            offTop: .adaptive(light: "#EEEEEE", dark: "#3A3D42"),
            offMid: .adaptive(light: "#F9F9F9", dark: "#42454A"),
            offBottom: .adaptive(light: "#FFFFFF", dark: "#4A4E54"),
            offStroke: .adaptive(light: "#898989", dark: "#55595F"),
            thumbTop: .adaptive(light: "#D0D0D0", dark: "#B9BCBF"),
            thumbUpperMid: .adaptive(light: "#E5E5E5", dark: "#C7C9CC"),
            thumbBottom: .adaptive(light: "#FFFFFF", dark: "#E8E8EA"),
            thumbRim: .adaptive(light: "#737373", dark: "#55595F"),
            offLabel: .adaptive(light: "#777777", dark: "#A1A6AD"),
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
            thumbTop: .adaptive(light: "#FFFFFF", dark: "#E8E8EA"),
            thumbUpperMid: .adaptive(light: "#E9EBED", dark: "#C7C9CC"),
            thumbLowerMid: .adaptive(light: "#C5C8CC", dark: "#A9ABB0"),
            thumbBottom: .adaptive(light: "#F5F6F7", dark: "#D8D9DB"),
            trackTop: .adaptive(light: "#FAFAFA", dark: "#3A3D42"),
            trackBottom: .adaptive(light: "#D7D7D7", dark: "#2E3135"),
            trackStroke: .adaptive(light: "#9A9A9A", dark: "#55595F"),
            segmentTop: .adaptive(light: "#D3D6DA", dark: "#3A3E44"),
            segmentBottom: .adaptive(light: "#C7CBCF", dark: "#2E3237"),
            segmentSelectedTop: .adaptive(light: "#2A3440", dark: "#4A545E"),
            segmentSelectedBottom: .adaptive(light: "#161E26", dark: "#333B44"),
            glossTop: .adaptive(light: "#FFFFFF", dark: "#FFFFFF"),
            glossBottom: .adaptive(light: "#D8D8D8", dark: "#9A9EA3"),
            bezel: .adaptive(light: "#53575B", dark: "#6B7075"),
        )

        public init(
            thumbTop: Color, thumbUpperMid: Color, thumbLowerMid: Color, thumbBottom: Color, trackTop: Color,
            trackBottom: Color, trackStroke: Color, segmentTop: Color, segmentBottom: Color,
            segmentSelectedTop: Color = .adaptive(light: "#2A3440", dark: "#4A545E"),
            segmentSelectedBottom: Color = .adaptive(light: "#161E26", dark: "#333B44"),
            glossTop: Color = .adaptive(light: "#FFFFFF", dark: "#FFFFFF"),
            glossBottom: Color = .adaptive(light: "#D8D8D8", dark: "#9A9EA3"),
            bezel: Color = .adaptive(light: "#53575B", dark: "#6B7075")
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
            fieldTop: .adaptive(light: "#FFFFFF", dark: "#3A3D42"),
            fieldBottom: .adaptive(light: "#EDEFF2", dark: "#2E3135"),
            progressFillTop: .adaptive(light: "#FFFFFF", dark: "#D0D3D6"),
            progressFillBottom: .adaptive(light: "#DFE3E7", dark: "#9A9EA3"),
            alertPanelTop: .adaptive(light: "#1D355E", dark: "#12213C"),
            alertPanelBottom: .adaptive(light: "#12203F", dark: "#0C162B"),
            alertButtonTop: .adaptive(light: "#AFC3D7", dark: "#8A9FB8"),
            alertButtonBottom: .adaptive(light: "#5A7896", dark: "#435D77"),
            sheetPanelTop: .adaptive(light: "#E6E8EA", dark: "#3A3E44"),
            sheetPanelBottom: .adaptive(light: "#CFD3D8", dark: "#2E3237"),
            sheetCharcoalTop: .adaptive(light: "#4A525C", dark: "#3A414A"),
            sheetCharcoalBottom: .adaptive(light: "#262C34", dark: "#1E232A"),
            badgeFill: .adaptive(light: "#8B9BB9", dark: "#5C6B86"),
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
            top: .adaptive(light: "#5C6570", dark: "#4A515A"),
            mid: .adaptive(light: "#252B33", dark: "#1B1F25"),
            bottom: .adaptive(light: "#101318", dark: "#0B0D10"),
            selectedWell: .adaptive(light: "#00000073", dark: "#00000080"),
            icon: .adaptive(light: "#D7DBE0", dark: "#B9BEC5"),
            iconSelected: .adaptive(light: "#78B6EA", dark: "#78B6EA"),
            label: .adaptive(light: "#E8EBEE", dark: "#C9CED5"),
            labelSelected: .adaptive(light: "#FFFFFF", dark: "#FFFFFF"),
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
