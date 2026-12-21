// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DTWebArchive",
    platforms: [
        .iOS("18.0"),
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "DTWebArchive",
            targets: ["DTWebArchive"]
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "DTWebArchive",
            path: ".",
            exclude: [
                "LICENSE",
                "Readme.markdown",
                // Everything below is outside the library sources the app compiled through CocoaPods.
                "AppledocSettings.plist",
                "Core/DTWebArchive-Prefix.pch",
                "Core/Test",
                "DTWebArchive.podspec",
                "DTWebArchive.xcodeproj",
                "Default-568h@2x.png",
                "Demo",
                "Package.swift",
                "build.gradle",
            ],
            cSettings: [
                .headerSearchPath("include/DTWebArchive"),
                .define("NS_BLOCK_ASSERTIONS", to: "1", .when(configuration: .release)),
            ],
            swiftSettings: [
                .enableUpcomingFeature("MemberImportVisibility"),
            ]
        ),
    ]
)
