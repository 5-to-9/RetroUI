// swift-tools-version: 6.0
import PackageDescription

#if TUIST
    import struct ProjectDescription.PackageSettings

    let packageSettings = PackageSettings()
#endif

let package = Package(
    name: "RetroUI",
    dependencies: [
        // No third-party dependency is used without approval.
        // To add one: declare it here, run `mise exec -- tuist install`,
        // then reference it in Project.swift with `.external(name:)`.
    ]
)
