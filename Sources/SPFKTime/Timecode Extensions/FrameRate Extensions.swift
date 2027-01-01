// Copyright Ryan Francesconi. All Rights Reserved. Revision History at https://github.com/ryanfrancesconi/spfk-time

import Foundation
import SwiftTimecode

extension TimecodeFrameRate {
    /// Creates a frame rate from a nominal FPS value (e.g. 24.0, 29.97).
    ///
    /// - Parameters:
    ///   - fps: The nominal frames-per-second value.
    ///   - interlaced: Whether the source is interlaced.
    public init?(fps: Float, interlaced: Bool = false) {
        guard let videoFrameRate = VideoFrameRate(
            fps: fps,
            interlaced: interlaced) else {
            return nil
        }

        guard let value = videoFrameRate.timecodeFrameRate(drop: false) else {
            return nil
        }

        self = value
    }
}

extension TimecodeFrameRate {
    /// The nominal video frame rate as a `Float` (e.g. 23.976, 29.97, 24.0).
    public var floatValue: Float {
        Float(rate.numerator) / Float(rate.denominator)
    }

    /// The real-time duration of a single frame in seconds.
    public var frameDurationInSeconds: TimeInterval {
        frameDurationCMTime.seconds
    }
}
