// swift-tools-version: 6.0
import PackageDescription

#if TUIST
    import struct ProjectDescription.PackageSettings

    let packageSettings = PackageSettings()
#endif

let package = Package(
    name: "RetroUI",
    dependencies: [
        // Approved dependencies only. Reference in Project.swift with `.external(name:)`.
        .package(url: "https://github.com/pointfreeco/swift-snapshot-testing", from: "1.12.0"),
    ]
)
