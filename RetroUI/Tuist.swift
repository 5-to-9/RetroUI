import ProjectDescription

let tuist = Tuist(
    fullHandle: "niks/RetroUI",
    project: .tuist(
        generationOptions: .options(
            buildInsightsDisabled: true,
            testInsightsDisabled: true
        )
    )
)
