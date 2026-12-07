# SPFKTime

[![Version](https://img.shields.io/github/v/tag/ryanfrancesconi/spfk-time)](https://github.com/ryanfrancesconi/spfk-time/tags)
[![Swift](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fryanfrancesconi%2Fspfk-time%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/ryanfrancesconi/spfk-time)
[![Platforms](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fryanfrancesconi%2Fspfk-time%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/ryanfrancesconi/spfk-time)

Time for media apps: real time, SMPTE timecode, and musical bars and beats, with conversions
between them. Timecode comes from [swift-timecode](https://github.com/orchetect/swift-timecode),
which this package extends.

## Features

- Format a position in real time, timecode or bars and beats
- Loose parsing of typed timecode
- Frame-rate conversion that either keeps the timecode values or keeps the real-time position
- Time-to-pixel mapping for rulers and timelines
- A display-linked transport timer that follows playback rate changes (macOS only)

## Concurrency

Swift 6 language mode with strict concurrency checking. `TransportTimer` is created on the main
actor from a view, window or screen, and its display link delivers events on the main thread. It
is a class that is not `Sendable`, so use it from the main actor. Timeline drawing is `@MainActor`.

## About

Spongefork is the personal software projects of musician and developer [Ryan Francesconi](https://spongefork.com). Dedicated to creative sound manipulation, his first application, Spongefork, was released in 1999 for macOS 8. From 2026, Spongefork returns as his software container for more musical experimentation. In addition to [software releases](https://spongefork.com/shadowtag/), open source components can be found on his [GitHub page](https://github.com/ryanfrancesconi).
