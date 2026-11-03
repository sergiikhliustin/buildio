// swift-tools-version: 6.4
import PackageDescription

let featureNames = [
    "Auth", "Builds", "Apps", "Activities", "Build", "BuildYml", "Accounts",
    "BuildLog", "StartBuild", "AbortBuild", "Settings", "Artifacts", "WebFlow"
]

let featureDependencies: [Target.Dependency] = [
    "Logger", "Models", "Dependencies", "Components", "Assets", "UITypes", "API"
]

let package = Package(
    name: "Modules",
    platforms: [.iOS(.v16), .macCatalyst(.v16)],
    products: [
        .library(name: "Coordinator", targets: ["Coordinator"])
    ],
    dependencies: [
        .package(url: "https://github.com/kishikawakatsumi/KeychainAccess.git", from: "4.2.2"),
        .package(url: "https://github.com/onevcat/Rainbow.git", from: "4.2.2"),
        .package(url: "https://github.com/gonzalezreal/swift-markdown-ui.git", from: "2.4.1"),
        .package(url: "https://github.com/krzysztofzablocki/Inject.git", from: "1.6.0"),
        .package(url: "https://github.com/johnpatrickmorgan/FlowStacks.git", from: "0.10.12"),
        .package(url: "https://github.com/siteline/swiftui-introspect.git", from: "27.1.0"),
        .package(url: "https://github.com/apple/swift-async-algorithms.git", from: "1.1.7"),
        .package(url: "https://github.com/onevcat/Kingfisher.git", from: "8.15.0"),
        .package(url: "https://github.com/firebase/firebase-ios-sdk.git", from: "13.1.1")
    ],
    targets: [
        .target(name: "Logger", path: "Core/Logger"),
        .target(name: "Models", path: "Core/Models"),
        .target(name: "Environment", path: "Core/Environment"),
        .target(
            name: "API",
            dependencies: ["Logger", "Models"],
            path: "Core/API",
            resources: [.copy("DemoData")]
        ),
        .target(
            name: "Dependencies",
            dependencies: ["API", "Environment", "Models"],
            path: "Core/Dependencies"
        ),
        .target(
            name: "DataProviders",
            dependencies: [
                "API", "Models", "Dependencies", "Logger",
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms")
            ],
            path: "Core/DataProviders"
        ),
        .target(
            name: "Analytics",
            dependencies: [
                "Logger", "Dependencies",
                .product(name: "FirebaseAnalytics", package: "firebase-ios-sdk"),
                .product(name: "FirebaseCore", package: "firebase-ios-sdk")
            ],
            path: "Core/Analytics"
        ),
        .target(name: "Assets", dependencies: ["Environment"], path: "UI/Assets"),
        .target(
            name: "Components",
            dependencies: [
                "Assets", "Models",
                .product(name: "Kingfisher", package: "Kingfisher")
            ],
            path: "UI/Components"
        ),
        .target(
            name: "UITypes",
            dependencies: ["Assets", "Dependencies", "Components", "Models", "Analytics", "API"],
            path: "UI/UITypes"
        ),
        .target(
            name: "Coordinator",
            dependencies: featureNames.map { .target(name: $0) } + [
                "Dependencies", "Environment", "DataProviders", "Analytics", "API",
                "Assets", "Components", "Logger", "Models", "UITypes",
                .product(name: "FlowStacks", package: "FlowStacks"),
                .product(name: "Inject", package: "Inject"),
                .product(name: "KeychainAccess", package: "KeychainAccess"),
                .product(name: "SwiftUIIntrospect", package: "swiftui-introspect")
            ],
            path: "Core/Coordinator"
        )
    ] + featureNames.map { name in
        var dependencies = featureDependencies
        if name == "Build" {
            dependencies.append(.product(name: "MarkdownUI", package: "swift-markdown-ui"))
        } else if name == "BuildLog" {
            dependencies.append(.product(name: "Rainbow", package: "Rainbow"))
        }
        return .target(name: name, dependencies: dependencies, path: "Features/\(name)")
    },
    swiftLanguageModes: [.v6]
)
