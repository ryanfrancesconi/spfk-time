// Copyright Ryan Francesconi. All Rights Reserved. Revision History at https://github.com/ryanfrancesconi/spfk-time

import Foundation
@testable import SPFKTime
import SwiftTimecode
import Testing

@Suite("FrameRate Extensions")
struct FrameRateExtensionTests {
    // MARK: - floatValue

    @Test("floatValue returns correct fractional rates")
    func floatValueFractionalRates() {
        // These should be close to their nominal values, not truncated
        #expect(abs(TimecodeFrameRate.fps23_976.floatValue - 23.976) < 0.01)
        #expect(abs(TimecodeFrameRate.fps29_97.floatValue - 29.97) < 0.01)
        #expect(abs(TimecodeFrameRate.fps59_94.floatValue - 59.94) < 0.01)
    }

    // MARK: - init(fps:)

    @Test("init from fps float value")
    func initFromFps() {
        #expect(TimecodeFrameRate(fps: 24.0) == .fps24)
        #expect(TimecodeFrameRate(fps: 25.0) == .fps25)
        #expect(TimecodeFrameRate(fps: 30.0) == .fps30)
        #expect(TimecodeFrameRate(fps: 60.0) == .fps60)
    }

    @Test("init from invalid fps returns nil")
    func initFromInvalidFps() {
        #expect(TimecodeFrameRate(fps: 0.0) == nil)
        #expect(TimecodeFrameRate(fps: 999.0) == nil)
    }
}
