// swift-tools-version: 6.2

import PackageDescription

let package = Package(
  name: "FeaturePackage",
  platforms: [
    .macOS(.v15),
    .iOS(.v18),
  ],
  products: [
    .library(
      name: "FeaturePackage",
      targets: ["FeaturePackage"]
    ),
    .library(
      name: "BaseTestSuite",
      targets: ["BaseTestSuite"]
    ),
  ],
  targets: [
    .target(
      name: "FeaturePackage",
      path: "FeaturePackage/Sources"
    ),
    .testTarget(
      name: "FeaturePackageTests",
      dependencies: [
        "FeaturePackage",
        "BaseTestSuite",
      ],
      path: "FeaturePackage/Tests"
    ),
    .target(
      name: "BaseTestSuite",
      path: "BaseTestSuite/Sources"
    ),
  ]
)
