import ProjectDescription

let project = Project(
    name: "TuistRunExample",
    targets: [
        .target(
            name: "TuistRunExample",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.TuistRunExample",
            deploymentTargets: .iOS("18.0"),
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                ]
            ),
            sources: ["TuistRunExample/Sources/**"],
            resources: ["TuistRunExample/Resources/**"],
            dependencies: [.target(name: "Module")]
        ),
        .target(
            name: "TuistRunExampleTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.TuistRunExampleTests",
            infoPlist: .default,
            sources: ["TuistRunExample/Tests/**"],
            resources: [],
            dependencies: [.target(name: "TuistRunExample")]
        ),
        .target(
            name: "Module",
            destinations: .iOS,
            product: .framework,
            bundleId: "dev.tuist.TuistRunExample.Module",
            deploymentTargets: .iOS("18.0"),
            sources: ["Module/Sources/**"],
            dependencies: [.external(name: "Alamofire")]
        ),
        .target(
            name: "ModuleTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.TuistRunExampleTests.Module",
            infoPlist: .default,
            sources: ["Module/Tests/**"],
            resources: [],
            dependencies: [.target(name: "Module")]
        ),
    ],
    schemes: [
        .scheme(
            name: "TuistRunExample-Debug",
            buildAction: .buildAction(targets: [.target("TuistRunExample")]),
            archiveAction: .archiveAction(configuration: .debug)
        ),
        .scheme(
            name: "TuistRunExample",
            buildAction: .buildAction(targets: [.target("TuistRunExample")]),
            runAction: .runAction(configuration: .release),
            archiveAction: .archiveAction(configuration: .release),
            analyzeAction: .analyzeAction(configuration: .release)
        )
    ]
)
