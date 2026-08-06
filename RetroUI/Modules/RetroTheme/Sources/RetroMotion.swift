import SwiftUI

/// Motion calibration for the Retina Classic theme.
///
/// Values mirror `Tokens/retina-classic-starter-tokens.json` under
/// `motion.*`. Durations are in seconds. Reduce Motion is handled by the
/// host environment; these are the default (unreduced) timings.
public struct RetroMotion: Sendable, Equatable {
    public var pressDuration: Double
    public var standardDuration: Double
    public var slowDuration: Double

    public static let retinaClassic = RetroMotion(
        pressDuration: 0.10,
        standardDuration: 0.18,
        slowDuration: 0.28
    )

    public init(pressDuration: Double, standardDuration: Double, slowDuration: Double) {
        self.pressDuration = pressDuration
        self.standardDuration = standardDuration
        self.slowDuration = slowDuration
    }
}
