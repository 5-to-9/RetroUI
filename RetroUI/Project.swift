import ProjectDescription

let minimumDeploymentTarget: DeploymentTargets = .iOS("18.0")

let baseSettings: SettingsDictionary = [
    "SWIFT_VERSION": .string("5.0"),
]

let appVersioning: SettingsDictionary = [
    "MARKETING_VERSION": .string("0.1.0"),
    "CURRENT_PROJECT_VERSION": .string("1"),
    "CFBundleShortVersionString": .string("$(MARKETING_VERSION)"),
    "CFBundleVersion": .string("$(CURRENT_PROJECT_VERSION)"),
]

func settings(overrides: SettingsDictionary = [:]) -> Settings {
    .settings(
        base: baseSettings.merging(overrides, uniquingKeysWith: { _, new in new }),
        defaultSettings: .recommended
    )
}

/// A first-party library module: a dynamic framework under `Modules/<name>`.
func libraryTarget(name: String, dependencies: [TargetDependency] = []) -> Target {
    .target(
        name: name,
        destinations: .iOS,
        product: .framework,
        bundleId: "com.fivetonine.retroui.\(name.lowercased())",
        deploymentTargets: minimumDeploymentTarget,
        infoPlist: .default,
        sources: ["Modules/\(name)/Sources/**"],
        dependencies: dependencies,
        settings: settings()
    )
}

func libraryTestTarget(name: String, dependencies: [TargetDependency]) -> Target {
    .target(
        name: "\(name)Tests",
        destinations: .iOS,
        product: .unitTests,
        bundleId: "com.fivetonine.retroui.\(name.lowercased()).tests",
        deploymentTargets: minimumDeploymentTarget,
        infoPlist: .default,
        sources: ["Modules/\(name)/Tests/**"],
        dependencies: dependencies,
        settings: settings()
    )
}

let project = Project(
    name: "RetroUI",
    options: .options(
        developmentRegion: "en",
        textSettings: .textSettings(usesTabs: false, indentWidth: 4, tabWidth: 4)
    ),
    targets: [
        libraryTarget(name: "RetroTheme"),
        libraryTestTarget(name: "RetroTheme", dependencies: [.target(name: "RetroTheme")]),

        libraryTarget(name: "RetroEffects", dependencies: [.target(name: "RetroTheme")]),
        libraryTestTarget(name: "RetroEffects", dependencies: [.target(name: "RetroEffects")]),

        libraryTarget(name: "RetroStyles", dependencies: [
            .target(name: "RetroTheme"),
            .target(name: "RetroEffects"),
        ]),
        libraryTestTarget(name: "RetroStyles", dependencies: [.target(name: "RetroStyles")]),

        libraryTarget(name: "RetroComponents", dependencies: [
            .target(name: "RetroTheme"),
            .target(name: "RetroEffects"),
            .target(name: "RetroStyles"),
        ]),
        libraryTestTarget(name: "RetroComponents", dependencies: [.target(name: "RetroComponents")]),

        libraryTarget(name: "RetroUIKit", dependencies: [
            .target(name: "RetroTheme"),
            .target(name: "RetroEffects"),
        ]),
        libraryTestTarget(name: "RetroUIKit", dependencies: [.target(name: "RetroUIKit")]),

        // Public umbrella: `import RetroUI` re-exports the five modules. Its
        // DocC catalog lives beside RetroUI.swift for the Swift Package build
        // only, so this target globs just the Swift source, not `.docc`.
        .target(
            name: "RetroUI",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.fivetonine.retroui.retroui",
            deploymentTargets: minimumDeploymentTarget,
            infoPlist: .default,
            sources: ["Modules/RetroUI/Sources/RetroUI.swift"],
            dependencies: [
                .target(name: "RetroTheme"),
                .target(name: "RetroEffects"),
                .target(name: "RetroStyles"),
                .target(name: "RetroComponents"),
                .target(name: "RetroUIKit"),
            ],
            settings: settings()
        ),

        // Full-screen example composables that replicate the Martin Nobel
        // reference screenshots. Library-pure: this module only composes
        // RetroTheme/Effects/Styles/Components and holds no new design tokens.
        libraryTarget(name: "RetroReference", dependencies: [
            .target(name: "RetroTheme"),
            .target(name: "RetroEffects"),
            .target(name: "RetroStyles"),
            .target(name: "RetroComponents"),
        ]),

        .target(
            name: "RetroUISnapshotTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.fivetonine.retroui.snapshotstests",
            deploymentTargets: minimumDeploymentTarget,
            infoPlist: .default,
            sources: ["SnapshotTests/**"],
            dependencies: [
                .target(name: "RetroTheme"),
                .target(name: "RetroEffects"),
                .target(name: "RetroStyles"),
                .target(name: "RetroComponents"),
                .target(name: "RetroReference"),
                .external(name: "SnapshotTesting"),
            ],
            settings: settings()
        ),

        .target(
            name: "RetroUIExample",
            destinations: .iOS,
            product: .app,
            bundleId: "com.fivetonine.retroui.example",
            deploymentTargets: minimumDeploymentTarget,
            infoPlist: .extendingDefault(
                with: [
                    "CFBundleShortVersionString": "$(MARKETING_VERSION)",
                    "CFBundleVersion": "$(CURRENT_PROJECT_VERSION)",
                    "CFBundleDisplayName": "RetroUI",
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                    "ITSAppUsesNonExemptEncryption": false,
                    // RetroUI reproduces the pre-iOS 7 aesthetic; iOS 26 Liquid
                    // Glass system chrome must be disabled app-wide. This is a
                    // requirement for every host app adopting the library, not
                    // just the example.
                    "UIDesignRequiresCompatibility": true,
                ]
            ),
            sources: ["Example/Sources/**"],
            resources: ["Example/Resources/**"],
            dependencies: [
                .target(name: "RetroTheme"),
                .target(name: "RetroEffects"),
                .target(name: "RetroStyles"),
                .target(name: "RetroComponents"),
                .target(name: "RetroUIKit"),
                .target(name: "RetroReference"),
            ],
            settings: settings(overrides: appVersioning.merging([
                "ASSETCATALOG_COMPILER_APPICON_NAME": .string("AppIcon"),
                "ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME": .string("AccentColor"),
            ], uniquingKeysWith: { _, new in new }))
        ),
        .target(
            name: "RetroUIExampleUITests",
            destinations: .iOS,
            product: .uiTests,
            bundleId: "com.fivetonine.retroui.example.uitests",
            deploymentTargets: minimumDeploymentTarget,
            infoPlist: .default,
            sources: ["Example/UITests/**"],
            dependencies: [
                .target(name: "RetroUIExample"),
            ],
            settings: settings()
        ),
    ],
    schemes: [
        .scheme(
            name: "RetroUIExample",
            buildAction: .buildAction(targets: ["RetroUIExample"]),
            testAction: .targets(
                [
                    "RetroThemeTests",
                    "RetroEffectsTests",
                    "RetroStylesTests",
                    "RetroComponentsTests",
                    "RetroUIKitTests",
                    "RetroUISnapshotTests",
                    "RetroUIExampleUITests",
                ],
                configuration: .debug
            ),
            runAction: .runAction(
                configuration: .debug,
                executable: "RetroUIExample"
            ),
            archiveAction: .archiveAction(configuration: .release),
            profileAction: .profileAction(
                configuration: .release,
                executable: "RetroUIExample"
            ),
            analyzeAction: .analyzeAction(configuration: .debug)
        ),
    ]
)
