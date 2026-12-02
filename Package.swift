// swift-tools-version: 6.0
import PackageDescription

let dependencies: [Target.Dependency] = [
  .product(name: "Algorithms", package: "swift-algorithms"),
  .product(name: "ArgumentParser", package: "swift-argument-parser"),
  .product(name: "Collections", package: "swift-collections"),
  .product(name: "AoCTools", package: "AoCTools")
]

let package = Package(
  name: "AdventOfCode",
  platforms: [.macOS(.v15), .iOS(.v16)],
  dependencies: [
    // Local checkout, so changes to AoCTools are picked up without pushing.
    .package(path: "../../Libraries/AoCTools"),
    .package(
      url: "https://github.com/apple/swift-algorithms.git",
      from: "1.2.0"
    ),
    .package(
      url: "https://github.com/apple/swift-argument-parser.git",
      from: "1.5.0"
    ),
    .package(
      url: "https://github.com/apple/swift-collections.git",
      from: "1.1.0"
    ),
    .package(path: "NewDayPlugin"),
  ],
  targets: [
    // Layout matches the new-day plugin: Sources/DayNN.swift, Sources/Data/dayNN.txt.
    .executableTarget(
      name: "AdventOfCode",
      dependencies: dependencies,
      path: "Sources",
      resources: [.copy("Data")]
    ),
    // Swift Testing suites written by the new-day plugin: Tests/DayNNTests.swift.
    .testTarget(
      name: "AdventOfCodeTests",
      dependencies: ["AdventOfCode"],
      path: "Tests"
    ),
  ]
)
